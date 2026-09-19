From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nilaway: use buildGoLatestModule since it does analysis
Date: Sat, 19 Sep 2026 20:05:48 +0000
Message-ID: <565034.patch.8c90898cae4d@nixpkgs.nixlore.dev>
In-Reply-To: <565034@nixpkgs.nixlore.dev>
References: <565034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565034/commits/8c90898cae4d773befec87ce561ece0a43c16dec
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nilaway/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nilaway/package.nix b/pkgs/by-name/ni/nilaway/package.nix
index 5b9bb688cd5a..1997dbb27bed 100644
--- a/pkgs/by-name/ni/nilaway/package.nix
+++ b/pkgs/by-name/ni/nilaway/package.nix
@@ -1,12 +1,13 @@
 {
   lib,
-  buildGoModule,
+  # use latest go since it does code analysis
+  buildGoLatestModule,
   fetchFromGitHub,
 
   unstableGitUpdater,
 }:
 
-buildGoModule {
+buildGoLatestModule {
   pname = "nilaway";
   version = "0-unstable-2026-09-18";
 
@@ -17,7 +18,7 @@ buildGoModule {
     hash = "sha256-GvDZ5tlvOrTI93tYcIcLd45ZHdqwFopVtoBffD/kbuM=";
   };
 
-  vendorHash = "sha256-pthCLpy5pISKwdmeaJxPq8BxJLUwLwS2/hGMBt6/O4I=";
+  vendorHash = "sha256-qVmvDneq6V/q5UHZ/Cjjqd5/XPPNfvVGoxwg9nz4/Ds=";
 
   subPackages = [ "cmd/nilaway" ];
   excludedPackages = [ "tools" ];
