From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] jx: unbreak on darwin
Date: Wed, 02 Dec 2026 04:03:19 +0000
Message-ID: <596411.patch.e1597acbe496@nixpkgs.nixlore.dev>
In-Reply-To: <596411@nixpkgs.nixlore.dev>
References: <596411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596411/commits/e1597acbe496822f3d262f8dc31f36611ae8d903
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/jx/jx/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/jx/jx/package.nix b/pkgs/by-name/jx/jx/package.nix
index 2176a461e2a7..ff0ec36687a1 100644
--- a/pkgs/by-name/jx/jx/package.nix
+++ b/pkgs/by-name/jx/jx/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   buildGo126Module,
   fetchFromGitHub,
   lib,
@@ -42,7 +41,6 @@ buildGo126Module rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Command line tool for installing and using Jenkins X";
     mainProgram = "jx";
     homepage = "https://jenkins-x.io";
