From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uncomment: init at 2.11.0
Date: Sun, 28 Sep 2025 08:18:25 +0000
Message-ID: <446853.patch.4e380ed9196b@nixpkgs.nixlore.dev>
In-Reply-To: <446853@nixpkgs.nixlore.dev>
References: <446853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446853/commits/4e380ed9196bc9ab29923b509eba0c57d0d16257
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uncomment/package.nix | 56 +++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/un/uncomment/package.nix

diff --git a/pkgs/by-name/un/uncomment/package.nix b/pkgs/by-name/un/uncomment/package.nix
new file mode 100644
index 000000000000..d460d6e4d146
--- /dev/null
+++ b/pkgs/by-name/un/uncomment/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uncomment";
+  version = "2.11.0";
+
+  src = fetchFromGitHub {
+    owner = "Goldziher";
+    repo = "uncomment";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HtMH5h/1eZ6dkpjXFswyT52JlQu3cw+gRuv2u5nJvk4=";
+  };
+
+  cargoHash = "sha256-eCwIHrLcWWdRFCndP4aRfgeEF0sC62uhdJCTg+KgUt8=";
+
+  # Do not build `benchmark` and `profile` binaries
+  cargoBuildFlags = [
+    "--bin"
+    "uncomment"
+  ];
+
+  checkFlags = [
+    # Tries to create an access a temp dir
+    "--skip=grammar::loader::tests::test_git_loader_creation"
+    "--skip=grammar::loader::tests::test_is_compiled_cached"
+    "--skip=grammar::loader::tests::test_is_grammar_cached"
+    "--skip=grammar::loader::tests::test_platform_library_extension"
+    "--skip=test_gitignore_with_no_gitignore_flag"
+    "--skip=test_gitignore_from_subdirectory"
+    # Tries to run itself as `./target/debug/uncomment`
+    "--skip=test_comprehensive_config_repositories"
+    "--skip=test_init_command_end_to_end"
+    "--skip=test_init_error_scenarios"
+    "--skip=test_init_help"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI to remove comments from code using tree-sitter grammars";
+    homepage = "https://github.com/Goldziher/uncomment";
+    changelog = "https://github.com/Goldziher/uncomment/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "uncomment";
+  };
+})
