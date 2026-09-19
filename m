From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nilaway: 0-unstable-2025-03-07 -> 0-unstable-2026-09-18
Date: Sat, 19 Sep 2026 20:05:47 +0000
Message-ID: <565034.patch.1dc079dba6d5@nixpkgs.nixlore.dev>
In-Reply-To: <565034@nixpkgs.nixlore.dev>
References: <565034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565034/commits/1dc079dba6d54d77ff7577c3e57bffdf42ad290f
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added git unstable updater.
---
 pkgs/by-name/ni/nilaway/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nilaway/package.nix b/pkgs/by-name/ni/nilaway/package.nix
index f4162af1f834..5b9bb688cd5a 100644
--- a/pkgs/by-name/ni/nilaway/package.nix
+++ b/pkgs/by-name/ni/nilaway/package.nix
@@ -2,17 +2,19 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+
+  unstableGitUpdater,
 }:
 
 buildGoModule {
   pname = "nilaway";
-  version = "0-unstable-2025-03-07";
+  version = "0-unstable-2026-09-18";
 
   src = fetchFromGitHub {
     owner = "uber-go";
     repo = "nilaway";
-    rev = "19305c7c699bd0d370acd26d6769df1d7af8fb29";
-    hash = "sha256-99L9dF76vZbh1NdXtKu5Bcnnca94Roybm3q18SDmZAk=";
+    rev = "acb8859b9031bb9496be97e027df5573f9fb5340";
+    hash = "sha256-GvDZ5tlvOrTI93tYcIcLd45ZHdqwFopVtoBffD/kbuM=";
   };
 
   vendorHash = "sha256-pthCLpy5pISKwdmeaJxPq8BxJLUwLwS2/hGMBt6/O4I=";
@@ -30,6 +32,8 @@ buildGoModule {
     unset subPackages
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Static Analysis tool to detect potential Nil panics in Go code";
     homepage = "https://github.com/uber-go/nilaway";
