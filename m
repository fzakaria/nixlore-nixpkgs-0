From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet: 4.81.0 -> 4.82.2
Date: Sat, 28 Mar 2026 20:28:46 +0000
Message-ID: <504484.patch.9558d0908463@nixpkgs.nixlore.dev>
In-Reply-To: <504484@nixpkgs.nixlore.dev>
References: <504484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504484/commits/9558d0908463fdc277d1301172b6602e50d3d2af
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-34389, CVE-2026-29180, CVE-2026-26060,
CVE-2026-34386, CVE-2026-34391, CVE-2026-26061, CVE-2026-34387
and CVE-2026-34388.

Fixes https://github.com/NixOS/nixpkgs/issues/504467
Fixes https://github.com/NixOS/nixpkgs/issues/504468
Fixes https://github.com/NixOS/nixpkgs/issues/504469
Fixes https://github.com/NixOS/nixpkgs/issues/504462
Fixes https://github.com/NixOS/nixpkgs/issues/504463
Fixes https://github.com/NixOS/nixpkgs/issues/504464
Fixes https://github.com/NixOS/nixpkgs/issues/504465
Fixes https://github.com/NixOS/nixpkgs/issues/504466

Changes:
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.82.2
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.82.1
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.82.0
---
 pkgs/by-name/fl/fleet/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 51ebfcc107c8..2f9690c51367 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -12,12 +12,12 @@
 }:
 let
   pname = "fleet";
-  version = "4.81.0";
+  version = "4.82.2";
   src = fetchFromGitHub {
     owner = "fleetdm";
     repo = "fleet";
     tag = "fleet-v${version}";
-    hash = "sha256-LPbMcaQ3YIfh5qwIBB7BwJFgMPurCJudrOzUPm5+VcM=";
+    hash = "sha256-Cbn7phhaDcpYm3nV8nLb/2QVQl9mhsRfHa6GG59MNcA=";
   };
 
   frontend = stdenvNoCC.mkDerivation {
@@ -32,7 +32,7 @@ let
 
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = src + "/yarn.lock";
-      hash = "sha256-9FuGmL9/hkPZo0ecneL4i9Hg6gkRbwhKGfIvn3/YpVo=";
+      hash = "sha256-2gTV42OVgeH35rOrOgXiop+DGWtq2PpHqKY4mFblbAs=";
     };
 
     NODE_ENV = "production";
@@ -54,7 +54,7 @@ in
 buildGoModule (finalAttrs: {
   inherit pname version src;
 
-  vendorHash = "sha256-kudomUa5c0OJA2LgqLQ2Az0mDH/s9go3jHdyeALGgs8=";
+  vendorHash = "sha256-hgo+j2+gE0ArGRRvxC/0jcpv0Bp3hvBRO7Wl+9xl8io=";
 
   subPackages = [
     "cmd/fleet"
