From: "airRnot1106" <62370527+airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghqr: init at 0.4.2
Date: Mon, 27 Apr 2026 02:41:51 +0000
Message-ID: <513850.patch.4ebc5fef4dff@nixpkgs.nixlore.dev>
In-Reply-To: <513850@nixpkgs.nixlore.dev>
References: <513850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513850/commits/4ebc5fef4dffd498565220c9c52aa63063ed79c9
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghqr/package.nix | 55 ++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghqr/package.nix

diff --git a/pkgs/by-name/gh/ghqr/package.nix b/pkgs/by-name/gh/ghqr/package.nix
new file mode 100644
index 000000000000..cc7878fec125
--- /dev/null
+++ b/pkgs/by-name/gh/ghqr/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ghqr";
+  version = "0.4.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "ghqr";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-goxKU48fWdCQo0Vng0O3gvRFXsDbuWA/03UH1qUbqrw=";
+  };
+
+  vendorHash = "sha256-la/yXEZzAIt9l0q0P7+N8yCW0BQie9sLmAhLFK1qyGE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/microsoft/ghqr/cmd/ghqr/commands.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd 'ghqr' \
+      --bash <("$out/bin/ghqr" completion bash) \
+      --zsh <("$out/bin/ghqr" completion zsh) \
+      --fish <("$out/bin/ghqr" completion fish)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Evaluate your enterprise and organizations with GitHub best practices";
+    homepage = "https://github.com/microsoft/ghqr";
+    changelog = "https://github.com/microsoft/ghqr/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ airrnot ];
+    mainProgram = "ghqr";
+  };
+})
