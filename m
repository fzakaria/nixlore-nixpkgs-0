From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-bin: init at 10.0.6
Date: Thu, 23 Jul 2026 21:01:35 +0000
Message-ID: <545027.patch.7166977dcfdf@nixpkgs.nixlore.dev>
In-Reply-To: <545027@nixpkgs.nixlore.dev>
References: <545027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545027/commits/7166977dcfdf57249b87b510b05a376bdd51c915
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Analogous to `ghostty` and `ghostty-bin`, provide a packaged binary
alternative for darwin users.
---
 pkgs/by-name/ki/kicad-bin/package.nix | 91 +++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/ki/kicad-bin/package.nix

diff --git a/pkgs/by-name/ki/kicad-bin/package.nix b/pkgs/by-name/ki/kicad-bin/package.nix
new file mode 100644
index 000000000000..57e3a7319184
--- /dev/null
+++ b/pkgs/by-name/ki/kicad-bin/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+  makeBinaryWrapper,
+  writeShellScript,
+  curl,
+  gnugrep,
+  gnused,
+  coreutils,
+  common-updater-scripts,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kicad-bin";
+  version = "10.0.6";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://s3.cern.ch/kicad-downloads/osx/stable/kicad-unified-universal-${finalAttrs.version}.dmg";
+    hash = "sha256-703NQnjEbT780oyNsnPVlX1o79oCj2v3m0gR/FMC3Gg=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    _7zz
+    makeBinaryWrapper
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    7zz -snld x $src
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv KiCad/KiCad/KiCad.app $out/Applications/
+    makeBinaryWrapper "$out/Applications/KiCad.app/Contents/MacOS/kicad" "$out/bin/kicad"
+    makeBinaryWrapper "$out/Applications/KiCad.app/Contents/MacOS/kicad-cli" "$out/bin/kicad-cli"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = writeShellScript "kicad-bin-update-script" ''
+      set -euo pipefail
+      export PATH="${
+        lib.makeBinPath [
+          curl
+          gnugrep
+          gnused
+          coreutils
+          common-updater-scripts
+        ]
+      }"
+
+      new_version=$(curl -s "https://s3.cern.ch/kicad-downloads/?list-type=2&prefix=osx/stable/kicad-unified-universal-" \
+        | grep -oE 'kicad-unified-universal-[0-9]+\.[0-9]+\.[0-9]+\.dmg' \
+        | sed -E 's/kicad-unified-universal-(.*)\.dmg/\1/' \
+        | sort -V \
+        | tail -n1)
+
+      if [[ "${finalAttrs.version}" = "$new_version" ]]; then
+        echo "kicad-bin is already at the latest version $new_version."
+        exit 0
+      fi
+
+      update-source-version "kicad-bin" "$new_version" \
+        --ignore-same-version
+    '';
+  };
+
+  meta = {
+    description = "EDA suite for schematic and PCB design";
+    homepage = "https://www.kicad.org/";
+    changelog = "https://www.kicad.org/blog/categories/Release-Notes/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.delafthi ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "kicad";
+  };
+})
