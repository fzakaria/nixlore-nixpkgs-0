From: "nitinbhat972" <nitinbhat972@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cwal: 0.7.0 -> 0.8.1, add XDG wrapper and enable unix platforms
Date: Fri, 27 Mar 2026 13:19:48 +0000
Message-ID: <504099.patch.799731d22881@nixpkgs.nixlore.dev>
In-Reply-To: <504099@nixpkgs.nixlore.dev>
References: <504099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504099/commits/799731d22881b4bfc50ac1296be3e9018e772198
X-GitHub-Login: nitinbhat972
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwal/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cw/cwal/package.nix b/pkgs/by-name/cw/cwal/package.nix
index 38201bede418..12a134217268 100644
--- a/pkgs/by-name/cw/cwal/package.nix
+++ b/pkgs/by-name/cw/cwal/package.nix
@@ -7,17 +7,18 @@
   imagemagick,
   libimagequant,
   lua,
+  makeWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cwal";
-  version = "0.7.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "nitinbhat972";
     repo = "cwal";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2COw5YBa16XzB4h5dfTLDF6LYjb10UC3+hCgTavnnVo=";
+    hash = "sha256-QPPGM22OoPpQfMQ4ZvA0AZc12FjP/p0GmaOTwaFlum8=";
   };
 
   strictDeps = true;
@@ -25,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    makeWrapper
   ];
 
   buildInputs = [
@@ -33,12 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
     lua
   ];
 
+  postFixup = ''
+    wrapProgram $out/bin/cwal \
+      --prefix XDG_DATA_DIRS : $out/share
+  '';
+
   meta = {
     description = "Blazing-fast pywal-like color palette generator written in C";
     homepage = "https://github.com/nitinbhat972/cwal";
     license = lib.licenses.gpl3Only;
     mainProgram = "cwal";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ gustlik501 ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ gustlik501 nitinbhat972];
   };
 })
