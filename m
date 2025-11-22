From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] code: init at 0.2.188
Date: Sat, 22 Nov 2025 20:23:09 +0000
Message-ID: <464088.patch.484adace3718@nixpkgs.nixlore.dev>
In-Reply-To: <464088@nixpkgs.nixlore.dev>
References: <464088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464088/commits/484adace3718b39b83af920a419aa21fbb147adb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 173b795a64cd2710a98be5636dc54922e8097ed4)
---
 pkgs/by-name/co/code/package.nix | 86 ++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/co/code/package.nix

diff --git a/pkgs/by-name/co/code/package.nix b/pkgs/by-name/co/code/package.nix
new file mode 100644
index 000000000000..e1159348038b
--- /dev/null
+++ b/pkgs/by-name/co/code/package.nix
@@ -0,0 +1,86 @@
+{
+  bash,
+  fetchFromGitHub,
+  gitMinimal,
+  lib,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenvNoCC,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "code";
+  version = "0.2.188";
+
+  src = fetchFromGitHub {
+    owner = "just-every";
+    repo = "code";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xUhgA4poybzFehVgVWHKx1ejhncvYAnug2oxLwGNrk0=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/code-rs";
+
+  postPatch = ''
+    # shell::tests::test_run_with_profile_bash_escaping_and_execution
+    substituteInPlace core/src/shell.rs \
+      --replace-fail '"/bin/bash"' '"${lib.getExe bash}"'
+  '';
+
+  cargoHash = "sha256-wQHcwfBJE/qGXHgLDQ1NfBpgFdmQhuHCvfAG8KV+MHM=";
+
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    openssl
+  ];
+
+  CODE_VERSION = finalAttrs.version;
+
+  cargoBuildFlags = [
+    "--bin"
+    "code"
+    "--bin"
+    "code-tui"
+    "--bin"
+    "code-exec"
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkFlags = [
+    # pty_error: No such file or directory (os error 2)
+    "--skip=exec_command::session_manager::tests::session_manager_streams_and_truncates_from_now"
+    "--skip=unified_exec::tests::multi_unified_exec_sessions"
+    "--skip=unified_exec::tests::reusing_completed_session_returns_unknown_session"
+    "--skip=unified_exec::tests::unified_exec_persists_across_requests_jif"
+    "--skip=unified_exec::tests::unified_exec_timeouts"
+  ];
+
+  postInstall = ''
+    ln -s $out/bin/code $out/bin/coder
+  '';
+
+  meta = {
+    description = "Fast, effective, mind-blowing, coding CLI";
+    homepage = "https://github.com/just-every/code";
+    downloadPage = "https://github.com/just-every/code/releases";
+    changelog = "https://github.com/just-every/code/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ prince213 ];
+    mainProgram = "code";
+    priority = 10;
+  };
+})
