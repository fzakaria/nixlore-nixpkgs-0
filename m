From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auburn-sounds-renegate: init at 1.5.1
Date: Fri, 14 Nov 2025 05:57:32 +0000
Message-ID: <461475.patch.341c32770859@nixpkgs.nixlore.dev>
In-Reply-To: <461475@nixpkgs.nixlore.dev>
References: <461475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461475/commits/341c32770859528784b2d8fc82472e4028997d90
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/auburn-sounds-renegate/package.nix     | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/au/auburn-sounds-renegate/package.nix

diff --git a/pkgs/by-name/au/auburn-sounds-renegate/package.nix b/pkgs/by-name/au/auburn-sounds-renegate/package.nix
new file mode 100644
index 000000000000..fe53b3ef7208
--- /dev/null
+++ b/pkgs/by-name/au/auburn-sounds-renegate/package.nix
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
+  name = "auburn-sounds-renegate";
+  version = "1.5.1";
+
+  src = fetchzip {
+    url = "https://www.auburnsounds.com/downloads/Renegate-FREE-${finalAttrs.version}.zip";
+    hash = "sha256-QRpaOkqw2n1jgOqgv8fg7//Wy3fbxI6jFbe1P3WPzq8=";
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
+        cp -r "Linux-64b-${lib.toUpper format}-FREE/Auburn Sounds Renegate.${format}" $out/lib/${format}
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
+    description = "Full-band Gate plug-in";
+    homepage = "https://www.auburnsounds.com/products/Renegate.html";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+})
