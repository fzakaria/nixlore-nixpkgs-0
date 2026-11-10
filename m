From: "Vidhan Bhatt" <me@vidhan.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supabase-cli: 2.111.0 -> 3.1.0
Date: Tue, 10 Nov 2026 21:38:33 +0000
Message-ID: <586419.patch.ade6d6f1ab1b@nixpkgs.nixlore.dev>
In-Reply-To: <586419@nixpkgs.nixlore.dev>
References: <586419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586419/commits/ade6d6f1ab1b1130d0c01424f0c8a4c94d3f926e
X-GitHub-Login: vidhanio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/supabase/cli/releases/tag/v3.0.0
https://github.com/supabase/cli/releases/tag/v3.1.0

Replace the removed Go implementation with the upstream Bun build and
fixed-output pnpm dependencies filtered to the CLI workspace dependency
closure. Preserve shell completions and version checking. Disable
stripping because it makes the executable run plain Bun instead of the
embedded CLI.

Assisted-by: omp (openai-codex/gpt-6.1-sol)
---
 doc/release-notes/rl-2611.section.md     |  4 ++
 pkgs/by-name/su/supabase-cli/package.nix | 59 ++++++++++++++++++------
 2 files changed, 48 insertions(+), 15 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 859346c6c9c2..91eab278d118 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -32,6 +32,10 @@
 - `ccl` has been updated from 1.13 to [1.14](https://github.com/Clozure/ccl/releases/tag/v1.14), adding native support for `aarch64-linux` and `aarch64-darwin`.
   The heap image and FASL formats have changed on all platforms; existing FASL files must be recompiled.
 
+- `supabase-cli` has been updated to 3.1.0, introducing breaking changes.
+  Commands supporting local and hosted targets now default to the local stack; use `--remote` for hosted projects and `--yes` to confirm hosted changes in CI.
+  See the [v3 migration guide](https://supabase.com/docs/guides/local-development/cli/migrating-to-v3) before upgrading.
+
 - `pmd` has been updated from 6 to 7. Its command-line interface now uses subcommands: use `pmd check`, `pmd cpd`, `pmd cpd-gui`, `pmd designer`, and `pmd ast-dump` in place of the former standalone commands. The `bgastviewer` and `designerold` tools have been removed. See the [PMD 7 migration guide](https://docs.pmd-code.org/latest/pmd_userdocs_migrating_to_pmd7.html) for other breaking changes.
 
 - `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
diff --git a/pkgs/by-name/su/supabase-cli/package.nix b/pkgs/by-name/su/supabase-cli/package.nix
index 9cf8e6b76ef4..94510ffd843e 100644
--- a/pkgs/by-name/su/supabase-cli/package.nix
+++ b/pkgs/by-name/su/supabase-cli/package.nix
@@ -1,51 +1,79 @@
 {
   lib,
-  buildGoModule,
+  stdenvNoCC,
+  bun,
   fetchFromGitHub,
+  fetchPnpmDeps,
   installShellFiles,
+  pnpm,
+  pnpmConfigHook,
   versionCheckHook,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "supabase-cli";
-  version = "2.111.0";
+  version = "3.1.0";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uZXSlrzNtX7pdT4ppWKQ8rddiD6TPMTi9nBUWtUH5mM=";
+    hash = "sha256-i8pqD32rfGnlCNRrnvaQlbqoKHCzfQpq3S1zB+ln8Q8=";
   };
 
-  # Supabase is in the process of porting the CLI to TS, for now we continue with the Go cli.
-  sourceRoot = "${finalAttrs.src.name}/apps/cli-go";
+  pnpmWorkspaces = [ "supabase..." ];
 
-  vendorHash = "sha256-CkDH+8SsReL8+XtCPW0M2Ohd2HJJgOLzCU0TdZhTqmI=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-y9rkFHns3k+/fWBf93cGZMNztn2tibgH0HOIDQNNFkE=";
+  };
 
-  ldflags = [
-    "-s"
-    "-X=github.com/supabase/cli/internal/utils.Version=${finalAttrs.version}"
+  nativeBuildInputs = [
+    bun
+    installShellFiles
+    pnpm
+    pnpmConfigHook
   ];
 
-  subPackages = [ "." ];
+  postPatch = ''
+    substituteInPlace apps/cli/package.json \
+      --replace-fail '"version": "0.0.0-automated"' '"version": "${finalAttrs.version}"'
+  '';
 
-  nativeBuildInputs = [ installShellFiles ];
+  buildPhase = ''
+    runHook preBuild
+    cd apps/cli
+    bun scripts/build-binary.ts
+    runHook postBuild
+  '';
 
-  doCheck = false; # Root Go package does not have any tests.
+  # Stripping makes the executable run plain Bun instead of the embedded CLI.
+  dontStrip = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
+  versionCheckKeepEnvironment = [ "HOME" ];
 
-  postInstall = ''
-    mv $out/bin/{cli,supabase}
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 dist/supabase $out/bin/supabase
 
     installShellCompletion --cmd supabase \
       --bash <($out/bin/supabase completion bash) \
       --fish <($out/bin/supabase completion fish) \
       --zsh <($out/bin/supabase completion zsh)
+    runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script {
@@ -64,5 +92,6 @@ buildGoModule (finalAttrs: {
       yuannan
     ];
     mainProgram = "supabase";
+    inherit (bun.meta) platforms;
   };
 })
