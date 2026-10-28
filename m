From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] tailscale: enable TestTwoDevicePing
Date: Wed, 28 Oct 2026 12:56:30 +0000
Message-ID: <580040.patch.b22d13206b5a@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/b22d13206b5a3727afed3b57ca91f7a13c24c42e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flake it was skipped for
(https://github.com/tailscale/tailscale/issues/11762) was fixed upstream;
the test passed ten runs in a row in the sandbox.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 9f0b4347033d00d77c03a2e313cc5cc807e02e1b)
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
