From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auburn-sounds-inner-pitch: init at 2.0.1
Date: Fri, 14 Nov 2025 05:47:03 +0000
Message-ID: <461472.patch.3abbcd06c059@nixpkgs.nixlore.dev>
In-Reply-To: <461472@nixpkgs.nixlore.dev>
References: <461472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461472/commits/3abbcd06c059d429a3017d6ffef4e035fb740eae
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/auburn-sounds-inner-pitch/package.nix  | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/au/auburn-sounds-inner-pitch/package.nix

diff --git a/pkgs/by-name/au/auburn-sounds-inner-pitch/package.nix b/pkgs/by-name/au/auburn-sounds-inner-pitch/package.nix
new file mode 100644
index 000000000000..fd4a7f366ac1
--- /dev/null
+++ b/pkgs/by-name/au/auburn-sounds-inner-pitch/package.nix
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
+  name = "auburn-sounds-inner-pitch";
+  version = "2.0.1";
+
+  src = fetchzip {
+    url = "https://www.auburnsounds.com/downloads/Inner-Pitch-FREE-${finalAttrs.version}.zip";
+    hash = "sha256-1FRDksENFCKZSv1AwjbIMPqEX4BEZ9WSi0hocULYxZI=";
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
+        cp -r "Linux-64b-${lib.toUpper format}-FREE/Auburn Sounds Inner Pitch 2.${format}" $out/lib/${format}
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
+    description = "Fun pitch-shifting plug-in with a very high-quality natural sound";
+    homepage = "https://www.auburnsounds.com/products/InnerPitch.html";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+})
