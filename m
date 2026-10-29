From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anubis: 1.28.1 -> 1.28.2
Date: Thu, 29 Oct 2026 12:00:23 +0000
Message-ID: <580485.patch.83d5b0214273@nixpkgs.nixlore.dev>
In-Reply-To: <580485@nixpkgs.nixlore.dev>
References: <580485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580485/commits/83d5b0214273225645cda686b44e60b1708d3220
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TecharoHQ/anubis/releases/tag/v1.28.2
Diff: https://github.com/TecharoHQ/anubis/compare/v1.28.1...v1.28.2
---
 pkgs/by-name/an/anubis/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index b6f02b3449ec..4ba25b51980b 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   fetchNpmDeps,
   nixosTests,
@@ -17,23 +17,23 @@
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "anubis";
-  version = "1.28.1";
+  version = "1.28.2";
 
   src = fetchFromGitHub {
     owner = "TecharoHQ";
     repo = "anubis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iB0DRagqPZfjmAYkmyf8HpRSz2oVUsJB5DXc9gBdHUM=";
+    hash = "sha256-gDbAbOsOPEaMhYFUnMmfKn1ZbiCzVfcUxTJhwd4le6k=";
   };
 
-  vendorHash = "sha256-7TYCWky6ybc5iyNsLpY3XorwACs/9qMRq+oP5v9sW1I=";
+  vendorHash = "sha256-Jr+VUUU7FF0IksS8xPYzLgpFSj4BW0TVYEFiY5Fr1WI=";
 
   npmDeps = fetchNpmDeps {
     name = "anubis-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-HELLfMRf8JniTGqTLWz5WreRx3uWOQ7Jak2Sy99JQjM=";
+    hash = "sha256-3PV9tbqbOJCCOUa5YC74Dv418ViUvigAKPa6NkBhKZc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
