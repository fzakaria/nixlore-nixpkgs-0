From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitstatus.romkatv_libgit2: format, change pname
Date: Wed, 17 Dec 2025 20:32:41 +0000
Message-ID: <471796.patch.c78827cc3a04@nixpkgs.nixlore.dev>
In-Reply-To: <471796@nixpkgs.nixlore.dev>
References: <471796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471796/commits/c78827cc3a04a2bc0c3c694f4e788c89b76834b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79940a481b0c2ca7eac51dc08796d8adc0776757)
---
 pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
index e1feb240c7b1..095e39d6b413 100644
--- a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
+++ b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
@@ -1,6 +1,17 @@
 { fetchFromGitHub, libgit2, ... }:
 
 libgit2.overrideAttrs (oldAttrs: {
+  pname = "romkatv_libgit2";
+
+  src = fetchFromGitHub {
+    owner = "romkatv";
+    repo = "libgit2";
+    rev = "tag-2ecf33948a4df9ef45a66c68b8ef24a5e60eaac6";
+    hash = "sha256-Bm3Gj9+AhNQMvkIqdrTkK5D9vrZ1qq6CS8Wrn9kfKiw=";
+  };
+
+  patches = [ ];
+
   cmakeFlags = oldAttrs.cmakeFlags ++ [
     "-DBUILD_CLAR=OFF"
     "-DBUILD_SHARED_LIBS=OFF"
@@ -13,16 +24,7 @@ libgit2.overrideAttrs (oldAttrs: {
     "-DZERO_NSEC=ON"
   ];
 
-  src = fetchFromGitHub {
-    owner = "romkatv";
-    repo = "libgit2";
-    rev = "tag-2ecf33948a4df9ef45a66c68b8ef24a5e60eaac6";
-    hash = "sha256-Bm3Gj9+AhNQMvkIqdrTkK5D9vrZ1qq6CS8Wrn9kfKiw=";
-  };
-
   # this is a heavy fork of the original libgit2
   # the original checkPhase does not work for this fork
   doCheck = false;
-
-  patches = [ ];
 })
