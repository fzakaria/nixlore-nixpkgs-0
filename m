From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] tailscale: fix tailssh tests in the sandbox
Date: Wed, 28 Oct 2026 12:56:33 +0000
Message-ID: <580040.patch.33f911ea9772@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/33f911ea9772eec09d589fd341ab7255b26e7499
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.104.4 runs SSH sessions through a new privileged monitor process,
with tests that assume an FHS system. Point the ones that exec
/bin/sleep and /usr/bin/id at the tools on PATH, and skip the ones
that cannot work in the sandbox: children spawned without PATH, an
agent dir root that is not root-owned, and a build user without
supplementary groups for the incubator to set.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit c766862f70d4a909bfc78b09ff970ebf19906f0b)
---
 pkgs/by-name/ta/tailscale/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 80c72e305bd6..7cdbaaf8a69d 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -113,6 +113,25 @@ buildGo127Module (finalAttrs: {
 
         # Requires `go` to be installed with the `go tool` system which we don't use
         "TestGoVersion"
+
+        # Run children with an environment that lacks PATH, so the commands
+        # they spawn (`cat`, `printenv`, `nohup`) are not found in the sandbox.
+        "TestMonitorExecEnvFD" # ssh/tailssh
+        "TestSpawnRPCChildEnvIsExplicit" # ssh/tailssh
+        "TestSessionMonitorTeardownKillsSamePgidStraggler" # ssh/tailssh
+
+        # Agent forwarding dirs are only removed from a root-owned /tmp.
+        "TestAgentForwardDirCleanup" # ssh/tailssh
+
+        # The incubator needs the session user's supplementary groups, but the
+        # build user has none: an empty --groups= does not parse, and as
+        # non-root setgroups(2) with any other list fails with EPERM.
+        "TestFwdChildHoldsOnlyDeclaredFds" # ssh/tailssh
+        "TestSessionChildDeclaredFdsIncludeOnlyEnvFD" # ssh/tailssh
+        "TestSessionMonitorExitStatusOrder" # ssh/tailssh
+        "TestSessionMonitorPTY" # ssh/tailssh
+        "TestSessionPTYMasterNotInheritedByLaterSessions" # ssh/tailssh
+        "TestSessionPtyTermWiring" # ssh/tailssh
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
@@ -216,6 +235,12 @@ buildGo127Module (finalAttrs: {
           # nothing in the sandbox.
           preCheck = ''
             export TAILSCALE_SSH_DEFAULT_PATH="$PATH"
+
+            # The session monitor tests run children by absolute FHS paths.
+            substituteInPlace ssh/tailssh/monitor_test.go ssh/tailssh/monitor_lifecycle_test.go \
+              --replace-fail '"/bin/sleep"' "\"$(type -P sleep)\""
+            substituteInPlace ssh/tailssh/monitor_test.go \
+              --replace-fail '"/usr/bin/id"' "\"$(type -P id)\""
           '';
         };
         tsnet = { };
