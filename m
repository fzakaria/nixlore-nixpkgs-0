From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] incus: drop patch to loosen go requirement to 1.26.6
Date: Fri, 25 Sep 2026 13:27:13 +0000
Message-ID: <566847.patch.d0337caca8ec@nixpkgs.nixlore.dev>
In-Reply-To: <566847@nixpkgs.nixlore.dev>
References: <566847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566847/commits/d0337caca8ec0ae30bc3c68cf6c609fa71b1d540
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bump of go_1_26 to 1.26.7 has since reached the branch.

Not-cherry-picked-because: The patch was only ever present on 26.05
---
 pkgs/by-name/in/incus/go_1_26_6.patch | 12 ------------
 pkgs/by-name/in/incus/package.nix     |  4 +---
 2 files changed, 1 insertion(+), 15 deletions(-)
 delete mode 100644 pkgs/by-name/in/incus/go_1_26_6.patch

diff --git a/pkgs/by-name/in/incus/go_1_26_6.patch b/pkgs/by-name/in/incus/go_1_26_6.patch
deleted file mode 100644
index 2544f77a1c3c..000000000000
--- a/pkgs/by-name/in/incus/go_1_26_6.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git i/go.mod w/go.mod
-index 0fd8ca7b49..9b7b05b433 100644
---- i/go.mod
-+++ w/go.mod
-@@ -1,6 +1,6 @@
- module github.com/lxc/incus/v7
- 
--go 1.26.7
-+go 1.26.6
- 
- require (
- 	github.com/FuturFusion/vsock v0.0.0-20260219213046-d78a7104f821
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index ed520180bcae..ba73221152a9 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -2,9 +2,7 @@ import ./generic.nix {
   hash = "sha256-9q4YrumeCb8u0O6e0Ftisb33s2dz/DOdUO3JD05W8K0=";
   version = "7.4.0";
   vendorHash = "sha256-zplmn+JH/zEaQgo2xa5wzc6rCIb5tLIVlM1vYJpw9zQ=";
-  patches = fetchpatch2: [
-    ./go_1_26_6.patch
-  ];
+  patches = fetchpatch2: [ ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];
