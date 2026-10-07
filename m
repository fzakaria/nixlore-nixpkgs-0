From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] tailscale: enable TestTaildropIntegration{,_Fresh}
Date: Wed, 07 Oct 2026 23:48:05 +0000
Message-ID: <571544.patch.84f0e44936f2@nixpkgs.nixlore.dev>
In-Reply-To: <571544@nixpkgs.nixlore.dev>
References: <571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571544/commits/84f0e44936f290a4de5bd7086ede15c48918b671
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These no longer time out; both pass in the sandbox in about 6 seconds.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 34acf9eac71d..7fd99e02c70a 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -135,10 +135,6 @@ buildGo127Module (finalAttrs: {
         # flaky: https://github.com/tailscale/tailscale/issues/11762
         "TestTwoDevicePing"
 
-        # timeout 10m
-        "TestTaildropIntegration"
-        "TestTaildropIntegration_Fresh"
-
         # Requires `go` to be installed with the `go tool` system which we don't use
         "TestGoVersion"
 
