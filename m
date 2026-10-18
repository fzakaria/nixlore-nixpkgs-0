From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libglvnd: add x11Support option
Date: Sun, 18 Oct 2026 12:23:58 +0000
Message-ID: <575591.patch.384366a3b5d5@nixpkgs.nixlore.dev>
In-Reply-To: <575591@nixpkgs.nixlore.dev>
References: <575591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575591/commits/384366a3b5d5ed2c6f0ede31d6c3b871db06ea35
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libglvnd/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libglvnd/package.nix b/pkgs/by-name/li/libglvnd/package.nix
index 063a5a7fbfe5..4f38031d4ae7 100644
--- a/pkgs/by-name/li/libglvnd/package.nix
+++ b/pkgs/by-name/li/libglvnd/package.nix
@@ -10,8 +10,8 @@
   libx11,
   libxext,
   xorgproto,
+  x11Support ? true,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "libglvnd";
   version = "1.7.0";
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     addDriverRunpath
   ];
-  buildInputs = [
+  buildInputs = lib.optionals x11Support [
     libx11
     libxext
     xorgproto
@@ -71,6 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags =
     [ ]
+    ++ lib.optionals (!x11Support) [
+      "--disable-x11"
+      "--disable-glx"
+    ]
     # Indirectly: https://bugs.freedesktop.org/show_bug.cgi?id=35268
     ++ lib.optional stdenv.hostPlatform.isMusl "--disable-tls"
     # Remove when aarch64-darwin asm support is upstream: https://gitlab.freedesktop.org/glvnd/libglvnd/-/issues/216
@@ -84,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Set RUNPATH so that libGLX can find driver libraries in /run/opengl-driver(-32)/lib.
   # Note that libEGL does not need it because it uses driver config files which should
   # contain absolute paths to libraries.
-  postFixup = ''
+  postFixup = lib.optionalString x11Support ''
     addDriverRunpath $out/lib/libGLX.so
   '';
 
