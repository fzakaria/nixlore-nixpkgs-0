From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uutils-procps: init at 0.0.1-unstable-2025-12-31
Date: Fri, 02 Jan 2026 09:07:55 +0000
Message-ID: <476177.patch.1985195d4ff0@nixpkgs.nixlore.dev>
In-Reply-To: <476177@nixpkgs.nixlore.dev>
References: <476177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476177/commits/1985195d4ff06b3e0768787875745a9d277726ea
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-procps/package.nix | 61 +++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-procps/package.nix

diff --git a/pkgs/by-name/uu/uutils-procps/package.nix b/pkgs/by-name/uu/uutils-procps/package.nix
new file mode 100644
index 000000000000..12c3a05b1a33
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-procps/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  writableTmpDirAsHomeHook,
+  systemdLibs,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-procps";
+  version = "0.0.1-unstable-2025-12-31";
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "procps";
+    rev = "644666759ec3e8f038a0d376b594e67a8780dc29";
+    hash = "sha256-U/5thGk/1h4CkI63DllLUc3scrHbV4+djcxLiTC+3lM=";
+  };
+
+  cargoHash = "sha256-kWT5PYE68TUcYnz82zxhiMIZFAn8Rf00Oj7oLsmzsG8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [ systemdLibs ];
+
+  checkFlags = [
+    # can't run on sandbox
+    "--skip=test_pgrep::test_count_with_matching_pattern"
+    "--skip=test_pgrep::test_list_full_process_with_empty_cmdline"
+    "--skip=test_pgrep::test_terminal_multiple_terminals"
+    "--skip=test_pgrep::test_unknown_terminal"
+    "--skip=test_pidof"
+    "--skip=test_pmap::test_device_permission_denied"
+    "--skip=test_pmap::test_extended_permission_denied"
+    "--skip=test_pmap::test_permission_denied"
+    "--skip=test_ps::test_deselect"
+    "--skip=test_ps::test_effective_group_selection"
+    "--skip=test_ps::test_effective_user_selection"
+    "--skip=test_ps::test_real_group_selection"
+    "--skip=test_ps::test_real_user_selection"
+    "--skip=test_pkill::test_inverse"
+    "--skip=test_pgrep::test_pidfile"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Rust reimplementation of the procps project";
+    homepage = "https://github.com/uutils/procps";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kyehn ];
+    platforms = lib.platforms.unix;
+  };
+})
