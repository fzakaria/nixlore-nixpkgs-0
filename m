From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] tailscale: enable SSH session recording tests
Date: Wed, 28 Oct 2026 12:56:26 +0000
Message-ID: <580040.patch.1f2e9dd83898@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/1f2e9dd83898753f5033a040cf653e6edc0bc7ef
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TestMultipleRecorders, TestSSHAuthFlow,
TestSSHRecordingCancelsSessionsOnUploadFailure and
TestSSHRecordingNonInteractive do not need any extra users: "alice" is
mapped to the current user. They only need the commands they run in
the session, such as `sleep`, to be found, so point tailssh's default
session PATH at the build environment's.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit d1deb51cd6f2db2167d458727251b907c4cdd1d4)
---
 pkgs/by-name/ta/tailscale/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index d11d4de86260..96922f3a6a99 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -116,11 +116,6 @@ buildGo127Module (finalAttrs: {
         # also requires executing commands but nixbld user has /noshell
         "TestSSH" # ssh/tailssh
         "TestExitCodePassthrough" # ssh/tailssh
-        # wants users alice & ubuntu
-        "TestMultipleRecorders" # ssh/tailssh
-        "TestSSHAuthFlow" # ssh/tailssh
-        "TestSSHRecordingCancelsSessionsOnUploadFailure" # ssh/tailssh
-        "TestSSHRecordingNonInteractive" # ssh/tailssh
 
         # test for a dev util which helps to fork golang.org/x/crypto/acme
         # not necessary and fails to match
@@ -215,7 +210,13 @@ buildGo127Module (finalAttrs: {
         k8s-operator = { };
         kube = { };
         net = { };
-        ssh = { };
+        ssh = {
+          # SSH sessions otherwise get an FHS-style default PATH, which finds
+          # nothing in the sandbox.
+          preCheck = ''
+            export TAILSCALE_SSH_DEFAULT_PATH="$PATH"
+          '';
+        };
         tsnet = { };
         tstest = { };
         tsweb = { };
