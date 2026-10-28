From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] tailscale: enable TestContainerBoot
Date: Wed, 28 Oct 2026 12:56:27 +0000
Message-ID: <580040.patch.8d0170d20b1c@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/8d0170d20b1ca1b33e74073394ed4782ae17c2ba
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test embeds two shell scripts as fake tailscale and tailscaled
binaries; they failed to start because their `#!/usr/bin/env bash`
shebang does not resolve in the sandbox. Patch the shebangs before the
tests are compiled.

Upstream marks this test as flaky
(https://github.com/tailscale/tailscale/issues/19380), but it passed five
runs in a row in the sandbox.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 95010823cd27bdf891b5aafee910f254894b6702)
---
 pkgs/by-name/ta/tailscale/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 96922f3a6a99..18ad46f026cf 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -97,9 +97,6 @@ buildGo127Module (finalAttrs: {
   checkFlags =
     let
       skippedTests = [
-        # tries to start tailscaled
-        "TestContainerBoot" # cmd/containerboot
-
         # self reported potentially flakey test
         "TestConnMemoryOverhead" # control/controlbase
 
@@ -195,7 +192,13 @@ buildGo127Module (finalAttrs: {
       # group. Packages in every other directory are tested by `go-other`.
       goTestGroups = {
         client = { };
-        cmd = { };
+        cmd = {
+          # TestContainerBoot embeds these as fake tailscale{,d} binaries.
+          preCheck = ''
+            chmod +x cmd/containerboot/test_tailscale{,d}.sh
+            patchShebangs cmd/containerboot/test_tailscale{,d}.sh
+          '';
+        };
         # TestRace* run `go test -race`, which needs cgo.
         "cmd/testwrapper" = old: {
           env = old.env // {
