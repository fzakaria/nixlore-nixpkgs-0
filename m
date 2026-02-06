From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/68] elvish: refactor
Date: Fri, 06 Feb 2026 21:29:49 +0000
Message-ID: <487760.patch.0431b23169b3@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/0431b23169b3cac3d2a1464e87da3440a01bdd0a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/el/elvish/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/el/elvish/package.nix b/pkgs/by-name/el/elvish/package.nix
index b11d5e429c57..7b6afc81e4e1 100644
--- a/pkgs/by-name/el/elvish/package.nix
+++ b/pkgs/by-name/el/elvish/package.nix
@@ -5,17 +5,14 @@
   callPackage,
 }:
 
-let
+buildGoModule (finalAttrs: {
   pname = "elvish";
   version = "0.21.0";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "elves";
     repo = "elvish";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-+qkr0ziHWs3MVhBoqAxrwwbsQVvmGHRKrlqiujqBKvs=";
   };
 
@@ -26,7 +23,7 @@ buildGoModule {
   ldflags = [
     "-s"
     "-w"
-    "-X src.elv.sh/pkg/buildinfo.Version==${version}"
+    "-X src.elv.sh/pkg/buildinfo.Version==${finalAttrs.version}"
   ];
 
   strictDeps = true;
@@ -52,4 +49,4 @@ buildGoModule {
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
-}
+})
