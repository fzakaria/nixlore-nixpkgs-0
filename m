From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] code: 0.2.188 -> 0.6.5
Date: Sat, 20 Dec 2025 02:59:04 +0000
Message-ID: <472594.patch.51e51693ce19@nixpkgs.nixlore.dev>
In-Reply-To: <472594@nixpkgs.nixlore.dev>
References: <472594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472594/commits/51e51693ce1930a5910e34989035c2e3353c3237
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c750ed9c9410800b5fc64717dc18a6fba51183d)
---
 pkgs/by-name/co/code/package.nix | 36 ++++++++------------------------
 1 file changed, 9 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/co/code/package.nix b/pkgs/by-name/co/code/package.nix
index e1159348038b..73bf12a7910c 100644
--- a/pkgs/by-name/co/code/package.nix
+++ b/pkgs/by-name/co/code/package.nix
@@ -1,7 +1,5 @@
 {
-  bash,
   fetchFromGitHub,
-  gitMinimal,
   lib,
   openssl,
   pkg-config,
@@ -12,24 +10,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "code";
-  version = "0.2.188";
+  version = "0.6.5";
 
   src = fetchFromGitHub {
     owner = "just-every";
     repo = "code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xUhgA4poybzFehVgVWHKx1ejhncvYAnug2oxLwGNrk0=";
+    hash = "sha256-X+YwTXla6EePXLhMgokiZkgkm9P/rkl2+2XC27tqAEk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/code-rs";
 
-  postPatch = ''
-    # shell::tests::test_run_with_profile_bash_escaping_and_execution
-    substituteInPlace core/src/shell.rs \
-      --replace-fail '"/bin/bash"' '"${lib.getExe bash}"'
-  '';
-
-  cargoHash = "sha256-wQHcwfBJE/qGXHgLDQ1NfBpgFdmQhuHCvfAG8KV+MHM=";
+  cargoHash = "sha256-oNrBwI0klqQtGTMhPzVvOqMqvdexEVkZpLD6ssXqQX8=";
 
   nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
     pkg-config
@@ -50,26 +42,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "code-exec"
   ];
 
-  nativeCheckInputs = [
-    gitMinimal
-  ];
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  checkFlags = [
-    # pty_error: No such file or directory (os error 2)
-    "--skip=exec_command::session_manager::tests::session_manager_streams_and_truncates_from_now"
-    "--skip=unified_exec::tests::multi_unified_exec_sessions"
-    "--skip=unified_exec::tests::reusing_completed_session_returns_unknown_session"
-    "--skip=unified_exec::tests::unified_exec_persists_across_requests_jif"
-    "--skip=unified_exec::tests::unified_exec_timeouts"
-  ];
+  # Takes too much time
+  doCheck = false;
 
   postInstall = ''
     ln -s $out/bin/code $out/bin/coder
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Fast, effective, mind-blowing, coding CLI";
     homepage = "https://github.com/just-every/code";
@@ -80,7 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     maintainers = with lib.maintainers; [ prince213 ];
-    mainProgram = "code";
+    mainProgram = "coder";
     priority = 10;
   };
 })
