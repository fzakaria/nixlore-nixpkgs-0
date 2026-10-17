From: "Gabriel Santos de Souza" <gabriel.santosdesouza@dcomp.ufs.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] any2nix-cli: init at 0.1.4
Date: Sat, 17 Oct 2026 17:00:43 +0000
Message-ID: <575331.patch.b8a2895e4e8d@nixpkgs.nixlore.dev>
In-Reply-To: <575331@nixpkgs.nixlore.dev>
References: <575331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575331/commits/b8a2895e4e8de6ea7719481c6602f91ead2029ad
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/any2nix-cli/package.nix | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/an/any2nix-cli/package.nix

diff --git a/pkgs/by-name/an/any2nix-cli/package.nix b/pkgs/by-name/an/any2nix-cli/package.nix
new file mode 100644
index 000000000000..c57926693bbd
--- /dev/null
+++ b/pkgs/by-name/an/any2nix-cli/package.nix
@@ -0,0 +1,49 @@
+{
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "any2nix-cli";
+  version = "0.1.4";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "gbr-ufs";
+    repo = "any2nix";
+    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
+    hash = "sha256-nL07U3D3TS6gz1/yRVrk7Zb7hHdDEB4vVBuRHLlA2xo=";
+  };
+  cargoHash = "sha256-hkk5gnRl+H/RxrbTAouqDqZhv8yttbWXwFD/F01JdIg=";
+  buildAndTestSubdir = "any2nix-cli";
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  postInstall = ''
+    $out/bin/any2nix --man > any2nix.1
+    installManPage any2nix.1
+    installShellCompletion --cmd any2nix \
+      --bash <($out/bin/any2nix --completions bash) \
+      --zsh <($out/bin/any2nix --completions zsh) \
+      --fish <($out/bin/any2nix --completions fish)
+  '';
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Command-line interface for translating from various formats to Nix.";
+    homepage = "https://github.com/gbr-ufs/any2nix";
+    changelog = "https://github.com/gbr-ufs/any2nix/raw/${finalAttrs.pname}-v${finalAttrs.version}/${finalAttrs.pname}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl3Plus
+    ];
+    mainProgram = "any2nix";
+    maintainers = with lib.maintainers; [
+      gbr-ufs
+    ];
+  };
+})
