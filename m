From: "averyv" <avery@averyv.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pihole: Link packages to NixOS tests
Date: Sat, 26 Jul 2025 20:26:28 +0000
Message-ID: <428690.patch.8b2f0577b73e@nixpkgs.nixlore.dev>
In-Reply-To: <428690@nixpkgs.nixlore.dev>
References: <428690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428690/commits/8b2f0577b73e222b8d131f66eb9816b99cfaa9cf
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pihole-ftl/package.nix | 3 ++-
 pkgs/by-name/pi/pihole-web/package.nix | 3 +++
 pkgs/by-name/pi/pihole/package.nix     | 3 +++
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index 6999dc989e1b..3e7d48e7393b 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  nixosTests,
   fetchFromGitHub,
   cmake,
   gmp,
@@ -12,7 +13,6 @@
   readline,
   xxd,
   iproute2,
-  ...
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.settingsTemplate = ./pihole.toml;
+  passthru.tests = nixosTests.pihole-ftl;
 
   meta = {
     description = "Pi-hole FTL engine";
diff --git a/pkgs/by-name/pi/pihole-web/package.nix b/pkgs/by-name/pi/pihole-web/package.nix
index bb578b18c10e..1cbd09116d0e 100644
--- a/pkgs/by-name/pi/pihole-web/package.nix
+++ b/pkgs/by-name/pi/pihole-web/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  nixosTests,
   fetchFromGitHub,
   pihole,
   pihole-ftl,
@@ -36,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = nixosTests.pihole-ftl;
+
   meta = {
     description = "Pi-hole web dashboard displaying stats and more";
     homepage = "https://github.com/pi-hole/web";
diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
index 5a816b3623f9..73362403c25f 100644
--- a/pkgs/by-name/pi/pihole/package.nix
+++ b/pkgs/by-name/pi/pihole/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  nixosTests,
   fetchFromGitHub,
   makeBinaryWrapper,
   installShellFiles,
@@ -238,6 +239,8 @@
     mainProgram = "pihole";
   };
 
+  passthru.tests = nixosTests.pihole-ftl;
+
   passthru = {
     inherit stateDir;
   };
