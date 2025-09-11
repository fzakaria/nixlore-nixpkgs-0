From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] prek: init at 0.1.6
Date: Thu, 11 Sep 2025 17:07:18 +0000
Message-ID: <442100.patch.30d5bb8a51c3@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/30d5bb8a51c31ae33fcd8d3f82d7f445337cf129
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds prek, a pre-commit drop-in replacement implemented in
Rust.
---
 pkgs/by-name/pr/prek/package.nix | 109 +++++++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/pr/prek/package.nix

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
new file mode 100644
index 000000000000..dbd0b8db832c
--- /dev/null
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  git,
+  uv,
+  python312,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "prek";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "j178";
+    repo = "prek";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MVdd67ssP64aEV6rjNA3fxypqKn0lJe/UN2waCEkLJM=";
+  };
+
+  cargoHash = "sha256-XW8na9kXgn7gKaN7OYlEGTv8cgtzKXggj1uXlvQh4N4=";
+
+  preBuild = ''
+    version312_str=$(${python312}/bin/python -c 'import sys; print(sys.version_info[:3])')
+
+    substituteInPlace ./tests/languages/python.rs \
+      --replace '(3, 12, 11)' "$version312_str"
+  '';
+
+  nativeCheckInputs = [
+    git
+    python312
+    uv
+  ];
+
+  preCheck = ''
+    export TEMP="$(mktemp -d)"
+    export TMP=$TEMP
+    export TMPDIR=$TEMP
+    export PREK_INTERNAL__TEST_DIR=$TEMP
+  '';
+
+  __darwinAllowLocalNetworking = true;
+  useNextest = true;
+
+  # some python tests use uv, which in turn needs python
+  UV_PYTHON = "${python312}/bin/python";
+
+  checkFlags = builtins.map (t: "--skip ${t}") [
+    # these tests require internet access
+    "check_added_large_files_hook"
+    "check_json_hook"
+    "end_of_file_fixer_hook"
+    "mixed_line_ending_hook"
+    "install_hooks_only"
+    "install_with_hooks"
+    "golang"
+    "node"
+    "script"
+    "check_useless_excludes_remote"
+    # "meta_hooks"
+    "reuse_env"
+    "docker::docker"
+    "docker_image::docker_image"
+    "pygrep::basic_case_sensitive"
+    "pygrep::case_insensitive"
+    "pygrep::case_insensitive_multiline"
+    "pygrep::complex_regex_patterns"
+    "pygrep::invalid_args"
+    "pygrep::invalid_regex"
+    "pygrep::multiline_mode"
+    "pygrep::negate_mode"
+    "pygrep::negate_multiline_mode"
+    "pygrep::pattern_not_found"
+    "pygrep::python_regex_quirks"
+    "python::additional_dependencies"
+    "python::can_not_download"
+    "python::hook_stderr"
+    "python::language_version"
+    # can't checkout pre-commit-hooks
+    "cjk_hook_name"
+    "fail_fast"
+    "file_types"
+    "files_and_exclude"
+    "git_commit_a"
+    "log_file"
+    "merge_conflicts"
+    "pass_env_vars"
+    "restore_on_interrupt"
+    "run_basic"
+    "run_last_commit"
+    "same_repo"
+    "skips"
+    "staged_files_only"
+    "subdirectory"
+    "check_yaml_hook"
+    "check_yaml_multiple_document"
+    # does not properly use TMP
+    "hook_impl"
+  ];
+
+  meta = {
+    homepage = "https://github.com/j178/prek";
+    description = "Better `pre-commit`, re-engineered in Rust ";
+    changelog = "https://github.com/j178/prek/releases/tag/${finalAttrs.src.tag}";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.knl ];
+  };
+})
