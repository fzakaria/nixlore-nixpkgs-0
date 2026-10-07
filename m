From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] tailscale: enable TestTwoDevicePing
Date: Wed, 07 Oct 2026 23:48:15 +0000
Message-ID: <571544.patch.9f0b4347033d@nixpkgs.nixlore.dev>
In-Reply-To: <571544@nixpkgs.nixlore.dev>
References: <571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571544/commits/9f0b4347033d00d77c03a2e313cc5cc807e02e1b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flake it was skipped for
(https://github.com/tailscale/tailscale/issues/11762) was fixed upstream;
the test passed ten runs in a row in the sandbox.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ta/tailscale/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index fab07b11188a..1399f435a4fb 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -111,9 +111,6 @@ buildGo127Module (finalAttrs: {
         # not necessary and fails to match
         "TestSyncedToUpstream" # tempfork/acme
 
-        # flaky: https://github.com/tailscale/tailscale/issues/11762
-        "TestTwoDevicePing"
-
         # Requires `go` to be installed with the `go tool` system which we don't use
         "TestGoVersion"
       ]
