From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agentaps: skip flaky tests
Date: Thu, 29 Oct 2026 11:45:22 +0000
Message-ID: <580481.patch.f4da57c45942@nixpkgs.nixlore.dev>
In-Reply-To: <580481@nixpkgs.nixlore.dev>
References: <580481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580481/commits/f4da57c459423e41a16d8c0df4d4db98b9f142d5
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarily skip the Claude login test, which intermittently fails to
execute its temporary script with ETXTBSY, and the notification test,
which has timed out waiting for a notification event on CI. Remove the
D-Bus test dependency and configuration patch used only by that test.

Validated the equivalent packaging on the local x86_64-linux checkout:
156 tests passed, one ignored, and three filtered out. The wrapped
binary's --version install check, nixfmt --check, and git diff --check
also passed. The updated PR head still needs CI validation.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ag/agentaps/package.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ag/agentaps/package.nix b/pkgs/by-name/ag/agentaps/package.nix
index 696bcb884a1a..45d37e3337e6 100644
--- a/pkgs/by-name/ag/agentaps/package.nix
+++ b/pkgs/by-name/ag/agentaps/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  dbus,
   git,
   pkg-config,
   makeWrapper,
@@ -35,11 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-E0jX6wQDqwPm25pOXza2L3JJ75PkjXDzgeSFNEInjHg=";
 
-  postPatch = ''
-    substituteInPlace src/system_notifications/tests.rs \
-      --replace-fail '"--session"' '"--config-file=${dbus}/share/dbus-1/session.conf"'
-  '';
-
   nativeBuildInputs = [
     makeWrapper
     pkg-config
@@ -60,13 +54,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland
   ];
 
-  nativeCheckInputs = [
-    dbus
-    git
-  ];
+  nativeCheckInputs = [ git ];
 
-  # The login shell test requires /bin/sh and /usr/bin/env, which are absent in the sandbox.
-  checkFlags = [ "--skip=shell_env::tests::reads_path_from_a_login_shell" ];
+  checkFlags = [
+    # Requires /bin/sh and /usr/bin/env, which are absent in the sandbox.
+    "--skip=shell_env::tests::reads_path_from_a_login_shell"
+    # Flaky: executing the temporary script can fail with ETXTBSY during parallel tests.
+    "--skip=claude_auth::tests::background_login_reports_success_and_failure"
+    # Flaky: times out waiting for a notification event on CI.
+    "--skip=system_notifications::tests::reuses_connection_replaces_notifications_and_releases_resources"
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
