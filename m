From: "David Horvath" <nixpkgs.vineyard248@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] valkenhall: init at 0.31.2
Date: Sun, 06 Sep 2026 17:39:48 +0000
Message-ID: <560616.patch.15b2f46b1f32@nixpkgs.nixlore.dev>
In-Reply-To: <560616@nixpkgs.nixlore.dev>
References: <560616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560616/commits/15b2f46b1f3214dac7ad1c44dcc61a65ae7cd9f1
X-GitHub-Login: dave12311
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valkenhall/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/va/valkenhall/package.nix

diff --git a/pkgs/by-name/va/valkenhall/package.nix b/pkgs/by-name/va/valkenhall/package.nix
new file mode 100644
index 000000000000..d0b2b353eef4
--- /dev/null
+++ b/pkgs/by-name/va/valkenhall/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+let
+  pname = "valkenhall";
+  version = "0.31.2";
+
+  src = fetchurl {
+    url = "https://downloads.valkenhall.com/Valkenhall-${version}-x64.AppImage";
+    hash = "sha256-wOf2fwo1R4+LeXCVTOVLmkHCZvUiBLPfNrKtxIfFi9o=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/valkenhall.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/valkenhall.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=valkenhall'
+    install -m 444 -D ${appimageContents}/valkenhall.png -t $out/share/icons/hicolor/512x512/apps
+  '';
+
+  meta = {
+    homepage = "https://valkenhall.com";
+    description = "The ultimate online platform for Sorcery: Contested Realm";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      dave12311
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "valkenhall";
+  };
+}
