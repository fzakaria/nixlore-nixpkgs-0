From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] tailscale: enable TestSSH and TestExitCodePassthrough
Date: Wed, 28 Oct 2026 12:56:28 +0000
Message-ID: <580040.patch.50c97170fd76@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/50c97170fd7694283933ac30741d96e910798d5a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both talk to an in-process tailssh server through the system ssh
client, so provide openssh for the ssh test group. Sessions use the
login shell from $SHELL when getent is unavailable, so the build user's
/noshell is not a problem.

Set CI=true for the group, which makes TestSSH skip the same subtests
upstream skips in its own CI. TestSSH/env cannot pass in the sandbox:
it expects the session to start in $HOME, which tailssh only does after
running /usr/bin/true or /bin/true successfully there.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit d703a15cb08f1f15d0c7657f73a079df495008f5)
---
 pkgs/by-name/ta/tailscale/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 18ad46f026cf..027342a7f2d9 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -17,6 +17,7 @@
   lsof,
   # check phase tooling
   gitMinimal,
+  openssh,
   # check phase tooling - darwin
   unixtools,
 
@@ -109,11 +110,6 @@ buildGo127Module (finalAttrs: {
         # remote udp call to 8.8.8.8
         "TestDefaultInterfacePortable" # net/netutil
 
-        # launches an ssh server which works when provided openssh
-        # also requires executing commands but nixbld user has /noshell
-        "TestSSH" # ssh/tailssh
-        "TestExitCodePassthrough" # ssh/tailssh
-
         # test for a dev util which helps to fork golang.org/x/crypto/acme
         # not necessary and fails to match
         "TestSyncedToUpstream" # tempfork/acme
@@ -213,7 +209,15 @@ buildGo127Module (finalAttrs: {
         k8s-operator = { };
         kube = { };
         net = { };
-        ssh = {
+        ssh = old: {
+          # TestSSH and TestExitCodePassthrough drive the server with an ssh client.
+          nativeCheckInputs = old.nativeCheckInputs ++ [ openssh ];
+          env = old.env // {
+            # Skip the TestSSH subtests that upstream skips in its own CI;
+            # TestSSH/env expects sessions to start in $HOME, which tailssh
+            # only does if /usr/bin/true or /bin/true exists.
+            CI = "true";
+          };
           # SSH sessions otherwise get an FHS-style default PATH, which finds
           # nothing in the sandbox.
           preCheck = ''
