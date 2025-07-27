From: "henrik" <henrik@laxhuber.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codex: 0.4.0 -> 0.10.0
Date: Sun, 27 Jul 2025 19:35:39 +0000
Message-ID: <428916.patch.633094a0ac95@nixpkgs.nixlore.dev>
In-Reply-To: <428916@nixpkgs.nixlore.dev>
References: <428916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428916/commits/633094a0ac954a64e212cbe9f54fa857640e31fe
X-GitHub-Login: he-la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 42 ++++++++++++++++++++++++++++---
 1 file changed, 39 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 29c9d8b011fc..966cb1212a2e 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -6,37 +6,73 @@
   pkg-config,
   openssl,
   versionCheckHook,
+  stdenv,
+  installShellFiles,
+  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  git,
+  makeWrapper,
+  python3,
+  xdg-utils,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.4.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     tag = "rust-v${finalAttrs.version}";
-    hash = "sha256-rRe0JFEO5ixxrZYDL8kxXDOH0n7lqabkXNNaSlNnQDg=";
+    hash = "sha256-ukQG6Ugc4lvJEdPmorNEdVh8XrgjuOO8x/8F+9jcw3U=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-QIZ3V4NUo1VxJN3cwdQf3S0zwePnwdKKfch0jlIJacU=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-YZHmMRwJgZTPHyoB4GXlt6H2Igw1wh/4vMYt7+3Nz1Y=";
 
   nativeBuildInputs = [
+    installShellFiles
     pkg-config
+    makeWrapper
   ];
   buildInputs = [
     openssl
   ];
 
+  nativeCheckInputs = [
+    git
+  ];
   checkFlags = [
     "--skip=keeps_previous_response_id_between_tasks" # Requires network access
     "--skip=retries_on_early_close" # Requires network access
+
+    # Failing tests (broken upstream in v0.10.0 as tests hardcode version 0.0.0, remove these skips when fixed)
+    "--skip=test_patch_approval_triggers_elicitation"
+    "--skip=test_codex_tool_passes_base_instructions"
+    "--skip=test_shell_command_approval_triggers_elicitation"
+    "--skip=test_shell_command_interruption"
   ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  postInstall = lib.optionalString installShellCompletions ''
+    installShellCompletion --cmd codex \
+      --bash <($out/bin/codex completion bash) \
+      --fish <($out/bin/codex completion fish) \
+      --zsh <($out/bin/codex completion zsh)
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/codex \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          python3
+          xdg-utils
+        ]
+      }
+  '';
+
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [
