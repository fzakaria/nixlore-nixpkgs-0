From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo{,-lts}: use `writableTmpDirAsHomeHook`
Date: Fri, 17 Oct 2025 00:50:35 +0000
Message-ID: <452772.patch.c3fb98e87087@nixpkgs.nixlore.dev>
In-Reply-To: <452772@nixpkgs.nixlore.dev>
References: <452772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452772/commits/c3fb98e870878abbab4caf9a0d517f894efa0c7e
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 9893f9cb8bde..f2c0c7f8ddbd 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -26,6 +26,7 @@
   stdenv,
   fetchFromGitea,
   buildNpmPackage,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -77,6 +78,7 @@ buildGoModule rec {
   nativeCheckInputs = [
     git
     openssh
+    writableTmpDirAsHomeHook
   ];
 
   patches = [
@@ -104,9 +106,6 @@ buildGoModule rec {
   '';
 
   preCheck = ''
-    # $HOME is required for ~/.ssh/authorized_keys and such
-    export HOME="$TMPDIR/home"
-
     # expose and use the GO_TEST_PACKAGES var from the Makefile
     # instead of manually copying over the entire list:
     # https://codeberg.org/forgejo/forgejo/src/tag/v7.0.4/Makefile#L124
