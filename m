From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] tailscale: enable tsnet tests
Date: Wed, 07 Oct 2026 23:48:04 +0000
Message-ID: <571544.patch.625672c219dc@nixpkgs.nixlore.dev>
In-Reply-To: <571544@nixpkgs.nixlore.dev>
References: <571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571544/commits/625672c219dcbfe4b622c755ce864858b1491cd3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tsnet tests, including TestPacketFilterFromNetmap, now pass in the
sandbox (the package takes about 30 seconds), so stop skipping them.

This also re-enables net/memnet's TestConn, which shared a name with a
skipped tsnet test.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ta/tailscale/package.nix | 32 ---------------------------
 1 file changed, 32 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index f7b334eb3d72..34acf9eac71d 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -139,38 +139,6 @@ buildGo127Module (finalAttrs: {
         "TestTaildropIntegration"
         "TestTaildropIntegration_Fresh"
 
-        # context deadline exceeded
-        "TestPacketFilterFromNetmap" # tsnet
-
-        # tsnet tests that need a full tailscale server and hang in the sandbox
-        "TestListener_Server" # tsnet
-        "TestDialBlocks" # tsnet
-        "TestConn" # tsnet
-        "TestLoopbackLocalAPI" # tsnet
-        "TestLoopbackSOCKS5" # tsnet
-        "TestTailscaleIPs" # tsnet
-        "TestListenerCleanup" # tsnet
-        "TestStartStopStartGetsSameIP" # tsnet
-        "TestFunnel" # tsnet
-        "TestFunnelClose" # tsnet
-        "TestListenService" # tsnet
-        "TestListenerClose" # tsnet
-        "TestFallbackTCPHandler" # tsnet
-        "TestCapturePcap" # tsnet
-        "TestUDPConn" # tsnet
-        "TestUserMetricsByteCounters" # tsnet
-        "TestUserMetricsRouteGauges" # tsnet
-        "TestTUN" # tsnet
-        "TestTUNDNS" # tsnet
-        "TestListenPacket" # tsnet
-        "TestListenTCP" # tsnet
-        "TestListenTCPDualStack" # tsnet
-        "TestDialTCP" # tsnet
-        "TestDialUDP" # tsnet
-        "TestSelfDial" # tsnet
-        "TestListenUnspecifiedAddr" # tsnet
-        "TestListenMultipleEphemeralPorts" # tsnet
-
         # Requires `go` to be installed with the `go tool` system which we don't use
         "TestGoVersion"
 
