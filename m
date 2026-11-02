From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ddd: 3.4.0 -> 3.4.1
Date: Mon, 02 Nov 2026 02:12:32 +0000
Message-ID: <582049.patch.5c14cbf3722b@nixpkgs.nixlore.dev>
In-Reply-To: <582049@nixpkgs.nixlore.dev>
References: <582049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582049/commits/5c14cbf3722b6c8f931c155775ad4a13ea64fae4
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddd/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dd/ddd/package.nix b/pkgs/by-name/dd/ddd/package.nix
index e870f0d26220..dfd3d43f53aa 100644
--- a/pkgs/by-name/dd/ddd/package.nix
+++ b/pkgs/by-name/dd/ddd/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   fetchurl,
+  fontconfig,
   imagemagick,
+  libxaw,
   desktopToDarwinBundle,
   motif,
   ncurses,
@@ -13,15 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ddd";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchurl {
     url = "mirror://gnu/ddd/ddd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-XUy8iguwRYVDhm1nkwjFOj7wZuQC/loZGOGWmKPTWA8=";
+    hash = "sha256-RYqgWPayh718N0Obu5tu7waN2uxwRvNOE+28F1JFak4=";
   };
 
   postPatch = ''
-    substituteInPlace ddd/Ddd.in \
+    substituteInPlace ddd/x11/Ddd.in \
       --replace-fail 'debuggerCommand:' 'debuggerCommand: ${gdb}/bin/gdb'
   '';
 
@@ -31,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   buildInputs = [
+    fontconfig
+    libxaw
     motif
     ncurses
     libx11
