From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] tailscale: enable synctest-based tests
Date: Wed, 07 Oct 2026 23:48:06 +0000
Message-ID: <571544.patch.1e7abbdde572@nixpkgs.nixlore.dev>
In-Reply-To: <571544@nixpkgs.nixlore.dev>
References: <571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571544/commits/1e7abbdde57272b8d4d268794cae62661c2f8a9b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TestDNSTrampleRecovery and TestOnPolicyChangeSkipsPreAuthConns no longer
trip over testing/synctest's bubble and pass in the sandbox.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ta/tailscale/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 7fd99e02c70a..e18285a4ddf0 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -144,11 +144,6 @@ buildGo127Module (finalAttrs: {
         # Runs `go test -race`, which requires cgo, but we build with CGO_ENABLED=0
         "TestRaceAttributedToPassingTest" # cmd/testwrapper
         "TestRaceSuppressesFlakyRetry" # cmd/testwrapper
-
-        # Uses testing/synctest which spawns goroutines that block on syscalls
-        # incompatible with synctest's bubble mechanism
-        "TestDNSTrampleRecovery"
-        "TestOnPolicyChangeSkipsPreAuthConns" # ssh/tailssh
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
