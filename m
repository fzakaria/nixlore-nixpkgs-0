From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tailscale: run the tailssh tests in the sandbox instead of skipping them
Date: Wed, 04 Nov 2026 00:22:56 +0000
Message-ID: <582917.patch.90d1268844cd@nixpkgs.nixlore.dev>
In-Reply-To: <582917@nixpkgs.nixlore.dev>
References: <582917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582917/commits/90d1268844cd9d00266339e78582d38240b161f3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.104.5 adds more session monitor tests, which fail in the sandbox for
the same reasons as the ones skipped for 1.104.4. Fix those reasons
instead of skipping more tests:

- The incubator does not parse the empty --groups= of a build user
  without supplementary groups. Apply the upstream fix,
  https://github.com/tailscale/tailscale/pull/22160.
- The monitor runs children with an empty environment, so the sandbox
  /bin/sh finds no commands. Point the tests at a wrapper of it that
  sets PATH, and at the sleep and id on PATH.
- Now that `ls` is found, the shell execs it in place, and the fd
  listing tests see the fd that `ls` opens. Keep `ls` from being the
  last command.
- TestShutdownWithLingeringDescendant runs setsid.

Only TestAgentForwardDirCleanup remains skipped.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 8b2a2ef015781b95d238584be511dadf2513e9cd)
---
 pkgs/by-name/ta/tailscale/package.nix | 46 +++++++++++++++------------
 1 file changed, 25 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index b039ef53d065..91693e239a6d 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -4,6 +4,7 @@
 
   buildGo127Module,
   fetchFromGitHub,
+  fetchpatch2,
 
   makeWrapper,
   installShellFiles,
@@ -18,6 +19,7 @@
   # check phase tooling
   gitMinimal,
   openssh,
+  util-linux,
   # check phase tooling - darwin
   unixtools,
 
@@ -41,6 +43,15 @@ buildGo127Module (finalAttrs: {
     hash = "sha256-aq4pBe75wNRFDEa3kSDa/pBLsZws5mOUOjHDUycpmXM=";
   };
 
+  patches = [
+    # ssh/tailssh: accept an empty --groups= in the incubator
+    # https://github.com/tailscale/tailscale/pull/22160
+    (fetchpatch2 {
+      url = "https://github.com/tailscale/tailscale/commit/ebbf2d1980466043b3a9a41cbd6d7e50ab2da02b.patch?full_index=1";
+      hash = "sha256-W5gdLkK+Es5boZ83psjGo4ELUWc/Y+uidVLDnNFvYIs=";
+    })
+  ];
+
   vendorHash = "sha256-RvaouD88naVNOPJBVcqMaAn+ovjXI4g83ShCdRiR5/Q=";
 
   nativeBuildInputs = [
@@ -114,24 +125,8 @@ buildGo127Module (finalAttrs: {
         # Requires `go` to be installed with the `go tool` system which we don't use
         "TestGoVersion"
 
-        # Run children with an environment that lacks PATH, so the commands
-        # they spawn (`cat`, `printenv`, `nohup`) are not found in the sandbox.
-        "TestMonitorExecEnvFD" # ssh/tailssh
-        "TestSpawnRPCChildEnvIsExplicit" # ssh/tailssh
-        "TestSessionMonitorTeardownKillsSamePgidStraggler" # ssh/tailssh
-
         # Agent forwarding dirs are only removed from a root-owned /tmp.
         "TestAgentForwardDirCleanup" # ssh/tailssh
-
-        # The incubator needs the session user's supplementary groups, but the
-        # build user has none: an empty --groups= does not parse, and as
-        # non-root setgroups(2) with any other list fails with EPERM.
-        "TestFwdChildHoldsOnlyDeclaredFds" # ssh/tailssh
-        "TestSessionChildDeclaredFdsIncludeOnlyEnvFD" # ssh/tailssh
-        "TestSessionMonitorExitStatusOrder" # ssh/tailssh
-        "TestSessionMonitorPTY" # ssh/tailssh
-        "TestSessionPTYMasterNotInheritedByLaterSessions" # ssh/tailssh
-        "TestSessionPtyTermWiring" # ssh/tailssh
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
@@ -223,8 +218,10 @@ buildGo127Module (finalAttrs: {
         kube = { };
         net = { };
         ssh = old: {
-          # TestSSH and TestExitCodePassthrough drive the server with an ssh client.
-          nativeCheckInputs = old.nativeCheckInputs ++ [ openssh ];
+          # TestSSH and TestExitCodePassthrough drive the server with an ssh client;
+          # TestShutdownWithLingeringDescendant runs `setsid`.
+          nativeCheckInputs =
+            old.nativeCheckInputs ++ [ openssh ] ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linux ];
           env = old.env // {
             # Skip the TestSSH subtests that upstream skips in its own CI;
             # TestSSH/env expects sessions to start in $HOME, which tailssh
@@ -236,11 +233,18 @@ buildGo127Module (finalAttrs: {
           preCheck = ''
             export TAILSCALE_SSH_DEFAULT_PATH="$PATH"
 
-            # The session monitor tests run children by absolute FHS paths.
-            substituteInPlace ssh/tailssh/monitor_test.go ssh/tailssh/monitor_lifecycle_test.go \
+            # The session monitor tests run children by absolute FHS paths, and
+            # with an empty environment, so give their shell the build's PATH.
+            # Once `ls` is found, the shell execs it in place unless it is not
+            # the last command, and lists the fd `ls` opens on /proc/$$/fd.
+            makeWrapper /bin/sh "$TMPDIR/sh" --set PATH "$PATH"
+            substituteInPlace ssh/tailssh/{fdleak,monitor,monitor_rpc,monitor_teardown_linux,monitor_termination,sessmonitor,tailssh_exitcodes,tailssh_frameorder}_test.go \
+              --replace-fail '"/bin/sh"' "\"$TMPDIR/sh\""
+            substituteInPlace ssh/tailssh/{monitor,monitor_lifecycle,monitor_teardown_linux,session_termination,sessmonitor}_test.go \
               --replace-fail '"/bin/sleep"' "\"$(type -P sleep)\""
             substituteInPlace ssh/tailssh/monitor_test.go \
-              --replace-fail '"/usr/bin/id"' "\"$(type -P id)\""
+              --replace-fail '"/usr/bin/id"' "\"$(type -P id)\"" \
+              --replace-fail 'ls -1 /proc/$$/fd"' 'ls -1 /proc/$$/fd; :"'
           '';
         };
         tsnet = { };
