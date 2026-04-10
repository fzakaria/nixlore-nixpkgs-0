From: "haoxian" <haoxianhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cc-switch: init at 5.3.0
Date: Fri, 10 Apr 2026 07:48:19 +0000
Message-ID: <508555.patch.02f259e9abee@nixpkgs.nixlore.dev>
In-Reply-To: <508555@nixpkgs.nixlore.dev>
References: <508555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508555/commits/02f259e9abeefa16c4d03e61afbfe5aad99056c3
X-GitHub-Login: haoxianhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-switch/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/cc/cc-switch/package.nix

diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
new file mode 100644
index 000000000000..e31c1c3c94f3
--- /dev/null
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cc-switch";
+  version = "5.3.0";
+
+  src = fetchFromGitHub {
+    owner = "saladday";
+    repo = "cc-switch-cli";
+    tag = "v${version}";
+    hash = "sha256-bOvPM/eAhDlqa+ib26aKbYpGxm96bpfa3hQYTcRz6pg=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
+  cargoLock = {
+    lockFile = "${src}/src-tauri/Cargo.lock";
+  };
+
+  preCheck = ''
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+    export CC_SWITCH_TEST_HOME="$HOME"
+    export HOSTNAME="cc-switch-nix"
+  '';
+  # install_script tests spawn runtime-generated helper scripts with a hard-coded
+  # /usr/bin/env shebang, which is unavailable in pure Nix sandboxes.
+  checkFlags = [
+    "--skip=install_script_requires_force_for_non_tty_overwrite"
+    "--skip=install_script_force_overwrites_and_warns_about_shadowed_path"
+    "--skip=install_script_supports_linux_glibc_override"
+    "--skip=install_script_falls_back_to_glibc_when_musl_download_fails"
+  ];
+
+  meta = {
+    description = "CLI manager for Claude Code, Codex, Gemini, OpenCode, and OpenClaw";
+    homepage = "https://github.com/saladday/cc-switch-cli";
+    license = lib.licenses.mit;
+    mainProgram = "cc-switch";
+    maintainers = with lib.maintainers; [ haoxian ];
+    platforms = lib.platforms.unix;
+  };
+}
