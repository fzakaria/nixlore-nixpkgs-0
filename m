From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet: 4.79.1 -> 4.81.0
Date: Fri, 27 Feb 2026 10:33:39 +0000
Message-ID: <494674.patch.0b869762da66@nixpkgs.nixlore.dev>
In-Reply-To: <494674@nixpkgs.nixlore.dev>
References: <494674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494674/commits/0b869762da66f1ac4696e3f4b19a2609ac643e84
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
---
 pkgs/by-name/fl/fleet/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 10f5fd899183..51ebfcc107c8 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -12,12 +12,12 @@
 }:
 let
   pname = "fleet";
-  version = "4.79.1";
+  version = "4.81.0";
   src = fetchFromGitHub {
     owner = "fleetdm";
     repo = "fleet";
     tag = "fleet-v${version}";
-    hash = "sha256-o/exnUy5vXi+Ey8smd36588M8B7GQlG5ZqtGyYySkxQ=";
+    hash = "sha256-LPbMcaQ3YIfh5qwIBB7BwJFgMPurCJudrOzUPm5+VcM=";
   };
 
   frontend = stdenvNoCC.mkDerivation {
@@ -32,7 +32,7 @@ let
 
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = src + "/yarn.lock";
-      hash = "sha256-cCf0Q6g+VJaTCOZ12/7z8gcDf3+YT2LBTCJb39InJVw=";
+      hash = "sha256-9FuGmL9/hkPZo0ecneL4i9Hg6gkRbwhKGfIvn3/YpVo=";
     };
 
     NODE_ENV = "production";
@@ -54,7 +54,7 @@ in
 buildGoModule (finalAttrs: {
   inherit pname version src;
 
-  vendorHash = "sha256-CYqg8kHGUu+wd9l5UYURqmoR8/13HX9t5xHwjzdgJhU=";
+  vendorHash = "sha256-kudomUa5c0OJA2LgqLQ2Az0mDH/s9go3jHdyeALGgs8=";
 
   subPackages = [
     "cmd/fleet"
