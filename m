From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitstatus: passthru custom libgit2
Date: Tue, 16 Dec 2025 23:29:49 +0000
Message-ID: <471488.patch.c14439133897@nixpkgs.nixlore.dev>
In-Reply-To: <471488@nixpkgs.nixlore.dev>
References: <471488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471488/commits/c14439133897a8ea0b89c979b57f8cc26547a09b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitstatus/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
index 461af2cd7063..bf9acf118c9e 100644
--- a/pkgs/by-name/gi/gitstatus/package.nix
+++ b/pkgs/by-name/gi/gitstatus/package.nix
@@ -8,6 +8,9 @@
   zlib,
   runtimeShell,
 }:
+let
+  romkatv_libgit2 = callPackage ./romkatv_libgit2.nix { };
+in
 stdenv.mkDerivation rec {
   pname = "gitstatus";
   version = "1.5.5";
@@ -28,8 +31,8 @@ stdenv.mkDerivation rec {
   );
 
   buildInputs = [
+    romkatv_libgit2
     zlib
-    (callPackage ./romkatv_libgit2.nix { })
   ];
 
   postPatch = ''
@@ -115,6 +118,10 @@ stdenv.mkDerivation rec {
     wait $!
   '';
 
+  passthru = {
+    inherit romkatv_libgit2;
+  };
+
   meta = {
     description = "10x faster implementation of `git status` command";
     longDescription = ''
