From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo{,-lts}: use `writableTmpDirAsHomeHook`
Date: Fri, 17 Oct 2025 20:28:56 +0000
Message-ID: <453035.patch.1b1ef1400ed3@nixpkgs.nixlore.dev>
In-Reply-To: <453035@nixpkgs.nixlore.dev>
References: <453035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453035/commits/1b1ef1400ed30d6d04d8096c4bf9661ff3045a9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3fb98e870878abbab4caf9a0d517f894efa0c7e)
---
 pkgs/by-name/fo/forgejo/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 1aacb193be16..8f7d6424f50e 100644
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
