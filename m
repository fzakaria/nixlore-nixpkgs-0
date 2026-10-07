From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] tailscale: drop skips for tests that no longer exist
Date: Wed, 07 Oct 2026 23:48:03 +0000
Message-ID: <571544.patch.eb4609020372@nixpkgs.nixlore.dev>
In-Reply-To: <571544@nixpkgs.nixlore.dev>
References: <571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571544/commits/eb4609020372da69745088d3119f7eff3c492801
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test_generate and TestSafeFuncHappyPath have been removed upstream.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ta/tailscale/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 6d226f86479c..f7b334eb3d72 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -107,9 +107,6 @@ buildGo127Module (finalAttrs: {
         # tries to start tailscaled
         "TestContainerBoot" # cmd/containerboot
 
-        # just part of a tool which generates yaml for k8s CRDs
-        # requires helm
-        "Test_generate" # cmd/k8s-operator/generate
         # self reported potentially flakey test
         "TestConnMemoryOverhead" # control/controlbase
 
@@ -174,9 +171,6 @@ buildGo127Module (finalAttrs: {
         "TestListenUnspecifiedAddr" # tsnet
         "TestListenMultipleEphemeralPorts" # tsnet
 
-        # flaky: https://github.com/tailscale/tailscale/issues/15348
-        "TestSafeFuncHappyPath"
-
         # Requires `go` to be installed with the `go tool` system which we don't use
         "TestGoVersion"
 
