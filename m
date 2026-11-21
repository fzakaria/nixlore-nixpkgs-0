From: "haennetz" <me@haennetz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudprober: fix test
Date: Sat, 21 Nov 2026 12:20:39 +0000
Message-ID: <591262.patch.8b506be2b386@nixpkgs.nixlore.dev>
In-Reply-To: <591262@nixpkgs.nixlore.dev>
References: <591262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591262/commits/8b506be2b386b3119afdc576c6aa7de2b73dc719
X-GitHub-Login: Haennetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with go 1.27 the compression change which causes the TestCompressBytes
to fail we now use go 1.26 to build that package
---
 pkgs/by-name/cl/cloudprober/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudprober/package.nix b/pkgs/by-name/cl/cloudprober/package.nix
index 7c23aaf4bf3a..01a286bae6d3 100644
--- a/pkgs/by-name/cl/cloudprober/package.nix
+++ b/pkgs/by-name/cl/cloudprober/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
 }:
 
-buildGoModule (finalAttrs: {
+# go 1.27 speeded up the compression so the
+# test TestCompressBytes fail because the output changed
+buildGo126Module (finalAttrs: {
   pname = "cloudprober";
   version = "0.14.3";
 
