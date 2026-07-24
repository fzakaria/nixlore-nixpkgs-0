From: "Johan Larsson" <johan@jolars.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arity: init at 0.13.0
Date: Fri, 24 Jul 2026 21:32:51 +0000
Message-ID: <545402.patch.b0a0caabcfe8@nixpkgs.nixlore.dev>
In-Reply-To: <545402@nixpkgs.nixlore.dev>
References: <545402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545402/commits/b0a0caabcfe86a225c92fc9d70e3b83147bb0a74
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Arity: a language server, formatter, and linter for the R
programming language. The upstream repo is at
<https://github.com/jolars/arity> and the docs are at
<https://arity.cc>.
---
 pkgs/by-name/ar/arity/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ar/arity/package.nix

diff --git a/pkgs/by-name/ar/arity/package.nix b/pkgs/by-name/ar/arity/package.nix
new file mode 100644
index 000000000000..89c88c7d0c5e
--- /dev/null
+++ b/pkgs/by-name/ar/arity/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "arity";
+  version = "0.13.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jolars";
+    repo = "arity";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PveNcJisds0obKzUDzZ409kinWvhFO8qpvwCzhfdla8=";
+  };
+
+  cargoHash = "sha256-7Mvw9reJFmBPs8Ksn/mbSbeizdT8GhwvXT06NMlCXxc=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  postInstall = ''
+    installShellCompletion --cmd arity \
+      --bash target/completions/arity.bash \
+      --fish target/completions/arity.fish \
+      --zsh target/completions/_arity
+
+    installManPage target/man/*
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language server, formatter, and linter for R";
+    homepage = "https://arity.cc";
+    changelog = "https://github.com/jolars/arity/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jolars ];
+    mainProgram = "arity";
+  };
+})
