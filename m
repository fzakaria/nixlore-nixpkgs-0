From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fleet: 4.79.1 -> 4.81.0
Date: Sun, 01 Mar 2026 17:28:52 +0000
Message-ID: <495561.patch.f1a95b2878d5@nixpkgs.nixlore.dev>
In-Reply-To: <495561@nixpkgs.nixlore.dev>
References: <495561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495561/commits/f1a95b2878d51ac7feee5cf3e6fcd4259e4c8d94
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2026-25963 / https://github.com/NixOS/nixpkgs/issues/494623
* CVE-2026-26186 / https://github.com/NixOS/nixpkgs/issues/494622
* CVE-2026-27465 / https://github.com/NixOS/nixpkgs/issues/494621
* CVE-2026-23999 / https://github.com/NixOS/nixpkgs/issues/494620
* CVE-2026-24004 / https://github.com/NixOS/nixpkgs/issues/494619

Changes:
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.81.0
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.80.0
(cherry picked from commit 0b869762da66f1ac4696e3f4b19a2609ac643e84)
---
 pkgs/by-name/fl/fleet/package.nix    | 10 +++++-----
 pkgs/by-name/fl/fleetctl/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index b5629e7a9132..ef7d32f049fd 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo126Module,
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "fleet";
-  version = "4.79.1";
+  version = "4.81.0";
   src = fetchFromGitHub {
     owner = "fleetdm";
     repo = "fleet";
     tag = "fleet-v${finalAttrs.version}";
-    hash = "sha256-o/exnUy5vXi+Ey8smd36588M8B7GQlG5ZqtGyYySkxQ=";
+    hash = "sha256-LPbMcaQ3YIfh5qwIBB7BwJFgMPurCJudrOzUPm5+VcM=";
   };
 
-  vendorHash = "sha256-CYqg8kHGUu+wd9l5UYURqmoR8/13HX9t5xHwjzdgJhU=";
+  vendorHash = "sha256-kudomUa5c0OJA2LgqLQ2Az0mDH/s9go3jHdyeALGgs8=";
 
   subPackages = [
     "cmd/fleet"
diff --git a/pkgs/by-name/fl/fleetctl/package.nix b/pkgs/by-name/fl/fleetctl/package.nix
index e518e12f8047..f4245cf08d26 100644
--- a/pkgs/by-name/fl/fleetctl/package.nix
+++ b/pkgs/by-name/fl/fleetctl/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fleet,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   stdenv,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "fleetctl";
 
   inherit (fleet) version src vendorHash;
