From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossover: init at 26.3.0
Date: Thu, 23 Jul 2026 20:47:28 +0000
Message-ID: <545022.patch.91c2b050a517@nixpkgs.nixlore.dev>
In-Reply-To: <545022@nixpkgs.nixlore.dev>
References: <545022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545022/commits/91c2b050a517a9b0a772d8c0dfc424d191ffc63f
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crossover/package.nix | 73 +++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/cr/crossover/package.nix

diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
new file mode 100644
index 000000000000..59a6fce0fe34
--- /dev/null
+++ b/pkgs/by-name/cr/crossover/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  writeShellScript,
+  curl,
+  gnugrep,
+  gnused,
+  coreutils,
+  common-updater-scripts,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "crossover";
+  version = "26.3.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://media.codeweavers.com/pub/crossover/cxmac/demo/crossover-${finalAttrs.version}.zip";
+    hash = "sha256-hojghIxOX3nxzDUctS0yRH2gDGwAz9O0uy0WTURYmiY=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R CrossOver.app $out/Applications/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = writeShellScript "crossover-update-script" ''
+    set -euo pipefail
+    export PATH="${
+      lib.makeBinPath [
+        curl
+        gnugrep
+        gnused
+        coreutils
+        common-updater-scripts
+      ]
+    }"
+
+    new_version=$(curl -s "https://www.codeweavers.com/xml/versions/cxmac.xml" \
+      | grep -oE 'crossover-[0-9]+\.[0-9]+\.[0-9]+\.zip' \
+      | sed -E 's/crossover-(.*)\.zip/\1/' \
+      | sort -V \
+      | tail -n1)
+
+    if [[ "${finalAttrs.version}" = "$new_version" ]]; then
+      echo "crossover is already at the latest version $new_version."
+      exit 0
+    fi
+
+    update-source-version "crossover" "$new_version" \
+      --ignore-same-version
+  '';
+
+  meta = {
+    description = "Run Windows applications on macOS without a Windows license";
+    homepage = "https://www.codeweavers.com/crossover";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.delafthi ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
