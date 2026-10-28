From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] tailscale: enable synctest-based tests
Date: Wed, 28 Oct 2026 12:56:21 +0000
Message-ID: <580040.patch.3f890e6541de@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/3f890e6541de5d5fd17011adfd4297f5b92e6753
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TestDNSTrampleRecovery and TestOnPolicyChangeSkipsPreAuthConns no longer
trip over testing/synctest's bubble and pass in the sandbox.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 1e7abbdde57272b8d4d268794cae62661c2f8a9b)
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
