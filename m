From: "Johan Larsson" <johan@jolars.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatou: init at 0.6.0
Date: Fri, 24 Jul 2026 21:38:14 +0000
Message-ID: <545404.patch.f29c2fe3cc05@nixpkgs.nixlore.dev>
In-Reply-To: <545404@nixpkgs.nixlore.dev>
References: <545404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545404/commits/f29c2fe3cc05a5edda1b32921052ebc6430cb8ee
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Fatou: a language server, formatter, and linter for Julia. The
homepage is <https://fatou.dev> and the repo is at
<https://github.com/jolars/fatou>.
---
 pkgs/by-name/fa/fatou/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/fa/fatou/package.nix

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
new file mode 100644
index 000000000000..9e6fd85c7b18
--- /dev/null
+++ b/pkgs/by-name/fa/fatou/package.nix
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
+  pname = "fatou";
+  version = "0.6.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jolars";
+    repo = "fatou";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lbMT9CQV/nEfjxfnnpRDPhWmSbyD1nESp797hkWE1iA=";
+  };
+
+  cargoHash = "sha256-FOID5+PfNFFCCl5zG7NwZRwAg4KjuByjhtXRC5QUBW4=";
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
+    installShellCompletion --cmd fatou \
+      --bash target/completions/fatou.bash \
+      --fish target/completions/fatou.fish \
+      --zsh target/completions/_fatou
+
+    installManPage target/man/*
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language server, formatter, and linter for Julia";
+    homepage = "https://fatou.dev/";
+    changelog = "https://github.com/jolars/fatou/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jolars ];
+    mainProgram = "fatou";
+  };
+})
