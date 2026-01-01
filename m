From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgrc: init at 0.6.5
Date: Thu, 01 Jan 2026 09:34:31 +0000
Message-ID: <475839.patch.a458376fcc5d@nixpkgs.nixlore.dev>
In-Reply-To: <475839@nixpkgs.nixlore.dev>
References: <475839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475839/commits/a458376fcc5d74a97e37670b92ba3467b78d1a51
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgrc/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/rg/rgrc/package.nix

diff --git a/pkgs/by-name/rg/rgrc/package.nix b/pkgs/by-name/rg/rgrc/package.nix
new file mode 100644
index 000000000000..66fe5fd6dbbe
--- /dev/null
+++ b/pkgs/by-name/rg/rgrc/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rgrc";
+  version = "0.6.5";
+
+  src = fetchFromGitHub {
+    owner = "lazywalker";
+    repo = "rgrc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OuNVX1whhJOMj2rX2yANyHie8dn9i5JAI29btOgNH38=";
+  };
+
+  cargoHash = "sha256-wQht/DJgTvnOIQ3u2Nz5jyUNhotDgA2/iXhb9ZElGI4=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  checkFlags = [ "--skip=test_command_exists" ];
+
+  postInstall = ''
+    installManPage doc/rgrc.1
+    install -Dm644 share/conf.* -t $out/share/rgrc/
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd rgrc \
+      --bash <($out/bin/rgrc --completions bash) \
+      --fish <($out/bin/rgrc --completions fish) \
+      --zsh <($out/bin/rgrc --completions zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/lazywalker/rgrc/releases/tag/v${finalAttrs.version}";
+    description = "Rusty Generic Colouriser - just like grc but fast";
+    homepage = "https://lazywalker.github.io/rgrc/";
+    license = lib.licenses.mit;
+    mainProgram = "rgrc";
+    maintainers = with lib.maintainers; [ sedlund ];
+  };
+})
