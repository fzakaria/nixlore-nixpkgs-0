From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] tailscale: enable TestConnMemoryOverhead
Date: Wed, 28 Oct 2026 12:56:29 +0000
Message-ID: <580040.patch.684030b42f12@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/684030b42f12cb9173170cb2bb2a435055b1bfbd
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test now runs inside testing/synctest, which makes it deterministic;
it passed ten runs in a row in the sandbox.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 1763b91cc19f488415d23dbb83df771bad68b27d)
---
 pkgs/by-name/ta/tailscale/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 027342a7f2d9..fab07b11188a 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -98,9 +98,6 @@ buildGo127Module (finalAttrs: {
   checkFlags =
     let
       skippedTests = [
-        # self reported potentially flakey test
-        "TestConnMemoryOverhead" # control/controlbase
-
         # interacts with `/proc/net/route` and need a default route
         "TestDefaultRouteInterface" # net/netmon
         "TestRouteLinuxNetlink" # net/netmon
