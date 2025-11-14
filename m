From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auburn-sounds-panagement: init at 2.7.1
Date: Fri, 14 Nov 2025 06:02:28 +0000
Message-ID: <461478.patch.62f2397c60f1@nixpkgs.nixlore.dev>
In-Reply-To: <461478@nixpkgs.nixlore.dev>
References: <461478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461478/commits/62f2397c60f1953375ccf5f53933a3179176bb91
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/auburn-sounds-panagement/package.nix   | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/au/auburn-sounds-panagement/package.nix

diff --git a/pkgs/by-name/au/auburn-sounds-panagement/package.nix b/pkgs/by-name/au/auburn-sounds-panagement/package.nix
new file mode 100644
index 000000000000..c2c12df873d2
--- /dev/null
+++ b/pkgs/by-name/au/auburn-sounds-panagement/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+  autoPatchelfHook,
+  libX11,
+  libgcc,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  name = "auburn-sounds-panagement";
+  version = "2.7.1";
+
+  src = fetchzip {
+    url = "https://www.auburnsounds.com/downloads/Panagement-FREE-${finalAttrs.version}.zip";
+    hash = "sha256-dURFiz8Onr3kV2k3+VLyfRxL/Y55LiRSmZW49DONPDE=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    libX11
+    libgcc
+  ];
+
+  installPhase =
+    let
+      mkInstaller = format: ''
+        mkdir -p $out/lib/${format}
+        cp -r "Linux-64b-${lib.toUpper format}-FREE/Auburn Sounds Panagement 2.${format}" $out/lib/${format}
+      '';
+      mkInstallers = formats: lib.concatStringsSep "\n" (map mkInstaller formats);
+    in
+    ''
+      runHook preInstall
+
+      pushd Linux
+        ${mkInstallers [
+          "clap"
+          "lv2"
+          "vst3"
+        ]}
+      popd
+
+      runHook postInstall
+    '';
+
+  meta = {
+    description = "Transdimensional Binaural Reverb Processor";
+    homepage = "https://www.auburnsounds.com/products/Panagement.html";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+})
