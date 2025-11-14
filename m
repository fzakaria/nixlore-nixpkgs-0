From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auburn-sounds-graillon: init at 3.1.1
Date: Fri, 14 Nov 2025 09:52:50 +0000
Message-ID: <461524.patch.65c2f2e0d880@nixpkgs.nixlore.dev>
In-Reply-To: <461524@nixpkgs.nixlore.dev>
References: <461524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461524/commits/65c2f2e0d8809b26b73feae87ed198b76adb053e
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/auburn-sounds-graillon/package.nix     | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/au/auburn-sounds-graillon/package.nix

diff --git a/pkgs/by-name/au/auburn-sounds-graillon/package.nix b/pkgs/by-name/au/auburn-sounds-graillon/package.nix
new file mode 100644
index 000000000000..4a0961b028d0
--- /dev/null
+++ b/pkgs/by-name/au/auburn-sounds-graillon/package.nix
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
+  name = "auburn-sounds-graillon";
+  version = "3.1.1";
+
+  src = fetchzip {
+    url = "https://www.auburnsounds.com/downloads/Graillon-FREE-${finalAttrs.version}.zip";
+    hash = "sha256-xIy89I9hXO1Dllwb8uv2/A2a63iSRc9pc/IHxNVjjFM=";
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
+        cp -r "Linux-64b-${lib.toUpper format}-FREE/Auburn Sounds Graillon 3.${format}" $out/lib/${format}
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
+    description = "Enhanced pitch correction tool";
+    homepage = "https://www.auburnsounds.com/products/Graillon.html";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+})
