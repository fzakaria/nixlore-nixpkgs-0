From: "Klemen Tusar" <techouse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] envq: init at 0.1.3
Date: Sat, 18 Apr 2026 14:47:41 +0000
Message-ID: <511164.patch.c4d6a884b12d@nixpkgs.nixlore.dev>
In-Reply-To: <511164@nixpkgs.nixlore.dev>
References: <511164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511164/commits/c4d6a884b12dcd724c674a2e260268abc3a8f7fc
X-GitHub-Login: techouse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envq/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/en/envq/package.nix

diff --git a/pkgs/by-name/en/envq/package.nix b/pkgs/by-name/en/envq/package.nix
new file mode 100644
index 000000000000..4d7df9d1a842
--- /dev/null
+++ b/pkgs/by-name/en/envq/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "envq";
+  version = "0.1.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "techouse";
+    repo = "envq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yVzyzJDlrQ/X2vWrItYnJ+4s/oFpFPWdIDPG4JBdfD0=";
+  };
+
+  cargoHash = "sha256-6mwR05TKP7wVwHk8XULbcOSneUgE0lPrA6+xRR8tIaE=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd envq \
+      --bash <($out/bin/envq completion bash) \
+      --zsh <($out/bin/envq completion zsh) \
+      --fish <($out/bin/envq completion fish)
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Byte-preserving .env query and editing tool";
+    homepage = "https://techouse.github.io/envq/";
+    changelog = "https://github.com/techouse/envq/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ techouse ];
+    mainProgram = "envq";
+    platforms = lib.platforms.unix;
+  };
+})
