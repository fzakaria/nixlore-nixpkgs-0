From: "Leonard Pfeiffer" <link@l-pf.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] digilent-waveforms: init at 3.25.1
Date: Sat, 29 Aug 2026 18:35:02 +0000
Message-ID: <557780.patch.79dc4ce5d359@nixpkgs.nixlore.dev>
In-Reply-To: <557780@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780/commits/79dc4ce5d359d0d523fc3b9e2277d705320ccd2d
X-GitHub-Login: iJustLeyxo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/di/digilent-waveforms/package.nix | 111 ++++++++++++++++++
 1 file changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/di/digilent-waveforms/package.nix

diff --git a/pkgs/by-name/di/digilent-waveforms/package.nix b/pkgs/by-name/di/digilent-waveforms/package.nix
new file mode 100644
index 000000000000..2e6951ffedec
--- /dev/null
+++ b/pkgs/by-name/di/digilent-waveforms/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+
+  autoPatchelfHook,
+  buildFHSEnv,
+  requireFile,
+  zstd,
+
+  digilent-adept,
+  pipewire,
+  qt6,
+}:
+let
+  version = "3.25.1";
+  url-base = "https://files.digilent.com/Software/Waveforms";
+
+  srcs = {
+    x86_64-linux = requireFile rec {
+      name = "digilent.waveforms_${version}_amd64.deb";
+      url = "${url-base}/${version}/${name}";
+      hash = "sha256-0peaq3JskgKkihxdKzFFMVExccC2L6Lyou3NKSAnJ9M=";
+    };
+
+    aarch64-linux = requireFile rec {
+      name = "digilent.waveforms_${version}_arm64.deb";
+      url = "${url-base}/${version}/${name}";
+      hash = "sha256-FP/EUD9znoepV+82P5lPVE5Jt33sxOPvS7ysODLIA0U=";
+    };
+  };
+
+  package = stdenv.mkDerivation (finalAttrs: {
+    pname = "digilent-waveforms";
+    inherit version;
+
+    src =
+      srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      qt6.wrapQtAppsHook
+      zstd
+    ];
+
+    buildInputs = [
+      digilent-adept
+      qt6.qtbase
+      qt6.qtconnectivity
+      qt6.qtdeclarative
+      qt6.qtmultimedia
+      qt6.qtserialport
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      ar x $src
+      tar -xf data.tar.*
+
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"/{bin,lib,share}
+
+      cp -r usr/bin/. "$out/bin/"
+      cp -r usr/lib/. "$out/lib/"
+      cp -r usr/share/. "$out/share/"
+
+      substituteInPlace "$out/share/applications/digilent.waveforms.desktop" \
+        --replace-fail "Exec=/usr/bin/waveforms %u" "Exec=digilent-waveforms %u"
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Virtual instrument suite for Digilent Test and Measurement devices";
+      downloadPage = "https://cloud.digilent.com/myproducts/waveforms";
+      homepage = "https://digilent.com/reference/software/waveforms/waveforms-3/start";
+      license = lib.licenses.unfree;
+      maintainers = with lib.maintainers; [ iJustLeyxo ];
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+      ];
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  });
+in
+buildFHSEnv {
+  inherit (package) pname version meta;
+
+  targetPkgs = pkgs: [
+    digilent-adept
+    pipewire
+
+    package
+  ];
+
+  runScript = "${package.outPath}/bin/waveforms";
+
+  extraInstallCommands = ''
+    mkdir -p "$out/share"/{applications,icons}
+    ln -sf "${package.outPath}/share/applications/"* "$out/share/applications/"
+    ln -sf "${package.outPath}/share/digilent/waveforms/pixmaps/256.png" "$out/share/icons/waveforms.png"
+  '';
+}
