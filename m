From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gen-oath-safe: change 404 src to point to sourcehut
Date: Sun, 21 Dec 2025 04:43:22 +0000
Message-ID: <472882.patch.6bfb89b890a5@nixpkgs.nixlore.dev>
In-Reply-To: <472882@nixpkgs.nixlore.dev>
References: <472882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472882/commits/6bfb89b890a5c21b7fce3d25653c6d66012c4339
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gen-oath-safe/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ge/gen-oath-safe/package.nix b/pkgs/by-name/ge/gen-oath-safe/package.nix
index 170ba1500d37..5daef03f9a56 100644
--- a/pkgs/by-name/ge/gen-oath-safe/package.nix
+++ b/pkgs/by-name/ge/gen-oath-safe/package.nix
@@ -1,6 +1,6 @@
 {
   coreutils,
-  fetchFromGitHub,
+  fetchFromSourcehut,
   file,
   libcaca,
   makeWrapper,
@@ -15,13 +15,13 @@
 stdenv.mkDerivation rec {
   pname = "gen-oath-safe";
   version = "0.11.0";
-  src = fetchFromGitHub {
-    owner = "mcepl";
+
+  src = fetchFromSourcehut {
+    owner = "~mcepl";
     repo = "gen-oath-safe";
-    rev = version;
+    tag = version;
     sha256 = "1914z0jgj7lni0nf3hslkjgkv87mhxdr92cmhmbzhpjgjgr23ydp";
   };
-
   nativeBuildInputs = [ makeWrapper ];
 
   dontBuild = true;
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
         --prefix PATH : ${path}
     '';
   meta = {
-    homepage = "https://github.com/mcepl/gen-oath-safe";
+    homepage = "https://git.sr.ht/~mcepl/gen-oath-safe";
     description = "Script for generating HOTP/TOTP keys (and QR code)";
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
