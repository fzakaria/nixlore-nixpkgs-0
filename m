From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] tailscale: enable tstest/integration tests
Date: Wed, 07 Oct 2026 23:48:07 +0000
Message-ID: <571544.patch.8a5a3b5400e7@nixpkgs.nixlore.dev>
In-Reply-To: <571544@nixpkgs.nixlore.dev>
References: <571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571544/commits/8a5a3b5400e732237ca6edb5cac7f400257044f6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The integration tests now pass in the sandbox (about 20 seconds), so stop
excluding the package. Only vms.TestDeriveBindhost needs skipping, since
it requires a default route.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ta/tailscale/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index e18285a4ddf0..f654dbd875a3 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -64,11 +64,6 @@ buildGo127Module (finalAttrs: {
     "cmd/get-authkey"
   ];
 
-  excludedPackages = [
-    # Exclude integration tests which fail to work and require additional tooling
-    "tstest/integration"
-  ];
-
   ldflags = [
     "-w"
     "-s"
@@ -114,6 +109,7 @@ buildGo127Module (finalAttrs: {
         "TestDefaultRouteInterface" # net/netmon
         "TestRouteLinuxNetlink" # net/netmon
         "TestGetRouteTable" # net/routetable
+        "TestDeriveBindhost" # tstest/integration/vms
 
         # remote udp call to 8.8.8.8
         "TestDefaultInterfacePortable" # net/netutil
@@ -233,9 +229,7 @@ buildGo127Module (finalAttrs: {
         name: pattern: excludedDirs:
         let
           excludeRegex = "^tailscale\\.com/(${
-            lib.concatMapStringsSep "|" lib.escapeRegex (
-              [ "tool" ] ++ finalAttrs.excludedPackages ++ excludedDirs
-            )
+            lib.concatMapStringsSep "|" lib.escapeRegex ([ "tool" ] ++ excludedDirs)
           })(/|$)";
         in
         finalAttrs.finalPackage.overrideAttrs (old: {
