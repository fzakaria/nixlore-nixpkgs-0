From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nilaway: cleanup
Date: Sat, 19 Sep 2026 20:05:49 +0000
Message-ID: <565034.patch.0078d281c401@nixpkgs.nixlore.dev>
In-Reply-To: <565034@nixpkgs.nixlore.dev>
References: <565034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565034/commits/0078d281c4011a737534a0b90e2cb84d0296ef03
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-s` now implies `-w` for go builds.
Also enable `__structuredAttrs`.
---
 pkgs/by-name/ni/nilaway/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nilaway/package.nix b/pkgs/by-name/ni/nilaway/package.nix
index 1997dbb27bed..2850273096f8 100644
--- a/pkgs/by-name/ni/nilaway/package.nix
+++ b/pkgs/by-name/ni/nilaway/package.nix
@@ -11,6 +11,8 @@ buildGoLatestModule {
   pname = "nilaway";
   version = "0-unstable-2026-09-18";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "uber-go";
     repo = "nilaway";
@@ -25,7 +27,6 @@ buildGoLatestModule {
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
   preCheck = ''
