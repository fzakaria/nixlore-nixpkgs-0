From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headplane: 0.7.1 -> 0.8.1
Date: Fri, 16 Oct 2026 00:42:44 +0000
Message-ID: <574656.patch.27126ee5d746@nixpkgs.nixlore.dev>
In-Reply-To: <574656@nixpkgs.nixlore.dev>
References: <574656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574656/commits/27126ee5d746ef9250b99a2face6af30416ff003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tale/headplane/releases/tag/v0.8.1
Diff: https://github.com/tale/headplane/compare/v0.7.1...v0.8.1
---
 pkgs/by-name/he/headplane-agent/package.nix |  6 +++---
 pkgs/by-name/he/headplane/package.nix       | 12 ++++++------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/he/headplane-agent/package.nix b/pkgs/by-name/he/headplane-agent/package.nix
index 583c4941847d..50d5b5b527ea 100644
--- a/pkgs/by-name/he/headplane-agent/package.nix
+++ b/pkgs/by-name/he/headplane-agent/package.nix
@@ -1,9 +1,9 @@
 {
-  buildGoModule,
+  buildGo127Module,
   headplane,
   lib,
 }:
-buildGoModule (finalAttrs: {
+buildGo127Module {
   pname = "headplane-agent";
   __structuredAttrs = true;
   inherit (headplane) version src;
@@ -29,4 +29,4 @@ buildGoModule (finalAttrs: {
     mainProgram = "hp_agent";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-})
+}
diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
index 004e2362a78c..c4b29774fdad 100644
--- a/pkgs/by-name/he/headplane/package.nix
+++ b/pkgs/by-name/he/headplane/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   fetchPnpmDeps,
   git,
@@ -13,17 +13,17 @@
 }:
 let
   pname = "headplane";
-  version = "0.7.1";
-  goVendorHash = "sha256-Q5lRDbx7bg3WsrF+ukVPl7rTSJcqKFhYM9lWtqfiIw4=";
-  pnpmDepsHash = "sha256-2W/BTqarSlTMKIByB106xsyitRtK2bIeWeVKe2P96j8=";
+  version = "0.8.1";
+  goVendorHash = "sha256-Unjq1QCckuY+xO4HLaNfMJbsjSSv9WYAYeb5OqOR/P0=";
+  pnpmDepsHash = "sha256-dVhVzjhNdMmI0myNmZzjxexgvQftSyezOozps1s5c98=";
   src = fetchFromGitHub {
     owner = "tale";
     repo = "headplane";
     tag = "v${version}";
-    hash = "sha256-hRM+TTAKUxonJF3YHHvz9fpZeRo1kUpe7gHVyZy6sDc=";
+    hash = "sha256-xs1oFlrDTSCjhEHYj3XfSNg+3qQEtDCaR526tesOtk4=";
   };
 
-  headplaneSshWasm = buildGoModule {
+  headplaneSshWasm = buildGo127Module {
     pname = "headplane-ssh-wasm";
     inherit version src;
     subPackages = [ "cmd/hp_ssh" ];
