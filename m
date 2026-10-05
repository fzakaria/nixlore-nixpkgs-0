From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtree: unpin buildGoModule
Date: Mon, 05 Oct 2026 04:59:07 +0000
Message-ID: <570378.patch.24a00bdb2622@nixpkgs.nixlore.dev>
In-Reply-To: <570378@nixpkgs.nixlore.dev>
References: <570378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570378/commits/24a00bdb262281e222c113d4d4dca7b50b006aac
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtree/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gt/gtree/package.nix b/pkgs/by-name/gt/gtree/package.nix
index c3f2e283819e..f2a9ba572ad6 100644
--- a/pkgs/by-name/gt/gtree/package.nix
+++ b/pkgs/by-name/gt/gtree/package.nix
@@ -1,15 +1,12 @@
 {
   lib,
-  buildGo126Module,
+  buildGoModule,
   fetchFromGitHub,
   gtree,
   nix-update-script,
   testers,
 }:
-# buildGoModule currently builds with go 1.25.0. This package requires
-# version 1.26.0 theirfor needing to be pinned to buildGo126Module until
-# it's updated.
-buildGo126Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "gtree";
   version = "1.14.9";
 
