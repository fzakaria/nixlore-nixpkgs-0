From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fluxcd: 2.9.6 -> 2.10.0
Date: Fri, 30 Oct 2026 18:44:00 +0000
Message-ID: <581077.patch.7260c5339c05@nixpkgs.nixlore.dev>
In-Reply-To: <581077@nixpkgs.nixlore.dev>
References: <581077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581077/commits/7260c5339c05c4a9b77a4a21a815b41ce0760b21
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fluxcd/flux2/compare/v2.9.6..v2.10.0
Release: https://github.com/fluxcd/flux2/releases/tag/v2.10.0
---
 pkgs/by-name/fl/fluxcd/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index d83c5b260abe..74b4058f47b9 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -1,5 +1,6 @@
 {
-  buildGoModule,
+  # Version 1.27 override necessary because it is not yet the default.
+  buildGo127Module,
   fetchFromGitHub,
   fetchzip,
   installShellFiles,
@@ -9,10 +10,10 @@
 }:
 
 let
-  version = "2.9.6";
-  srcHash = "sha256-McTgHU54fp1UDOE+VBJdX87ZaxYXP7uISD/fhz7AhCw=";
-  vendorHash = "sha256-riIU2ZsUgoNKtDQrzns+T9STZbq89GuOvBh0GG7o1KU=";
-  manifestsHash = "sha256-S67U39zCqSokMgsG2yUsQUCrqp9Pmd3kdVeEmRcp0E0=";
+  version = "2.10.0";
+  srcHash = "sha256-BE8uDHDMaOOEFOb6UEIH8L5uzVKn/Eybf2fynLkD2Pc=";
+  vendorHash = "sha256-l/4P92/8tpBuQodAw6aHpGpm1sm/t0a605CUyVRdxKY=";
+  manifestsHash = "sha256-61BEm2D20+Ssczu72Wle80+5ZitHqRBnQshS8Ia+7Bg=";
 
   manifests = fetchzip {
     url = "https://github.com/fluxcd/flux2/releases/download/v${version}/manifests.tar.gz";
@@ -21,7 +22,7 @@ let
   };
 in
 
-buildGoModule rec {
+buildGo127Module rec {
   pname = "fluxcd";
   inherit vendorHash version;
 
@@ -55,6 +56,9 @@ buildGoModule rec {
   #   panic: mkdir /homeless-shelter: permission denied
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
+  # TestPluginSearch and TestPluginSearchErrors start a local HTTP server for the tests.
+  __darwinAllowLocalNetworking = true;
+
   doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/flux --version | grep ${version} > /dev/null
