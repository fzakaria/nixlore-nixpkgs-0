From: "Roman" <roman@lerchster.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-vault: init at 1.0.0
Date: Tue, 11 Aug 2026 13:25:51 +0000
Message-ID: <551493.patch.2cbcab07e124@nixpkgs.nixlore.dev>
In-Reply-To: <551493@nixpkgs.nixlore.dev>
References: <551493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551493/commits/2cbcab07e124961480482d28663f951327f357c5
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transparent encryption for git. Secrets stay ordinary files in the worktree,
while the repository holds one opaque file that hides their contents as well
as their names, paths and directory structure. Plain git commands keep
working, and a clone without the key leaves the sealed file untouched.

https://github.com/roman-16/git-vault

Assisted-by: pi 0.84.1, claude-opus-5
---
 pkgs/by-name/gi/git-vault/package.nix | 60 +++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-vault/package.nix

diff --git a/pkgs/by-name/gi/git-vault/package.nix b/pkgs/by-name/gi/git-vault/package.nix
new file mode 100644
index 000000000000..c9b02eed784c
--- /dev/null
+++ b/pkgs/by-name/gi/git-vault/package.nix
@@ -0,0 +1,60 @@
+{
+  buildPackages,
+  fetchFromGitHub,
+  gitMinimal,
+  installShellFiles,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "git-vault";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "roman-16";
+    repo = "git-vault";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PfMiKFLm4yq7Iw4vNlUAblXzBaoz2uMND3hAxxxJZ2U=";
+  };
+
+  cargoHash = "sha256-CmSes391V1/fbSuh2MrESO7J3wzq0pBwMNivog6tKAE=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  postInstall =
+    let
+      gitVault = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/git-vault";
+    in
+    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+      ${gitVault} man "$TMPDIR/man"
+      installManPage "$TMPDIR"/man/*.1
+
+      installShellCompletion --cmd git-vault \
+        --bash <(${gitVault} completions bash) \
+        --fish <(${gitVault} completions fish) \
+        --zsh <(${gitVault} completions zsh)
+    '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Transparent encryption for git that collapses everything it protects into one opaque file";
+    homepage = "https://github.com/roman-16/git-vault";
+    changelog = "https://github.com/roman-16/git-vault/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "git-vault";
+    maintainers = with lib.maintainers; [ roman-16 ];
+    platforms = lib.platforms.unix;
+  };
+})
