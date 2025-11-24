From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghalint: init at 1.5.3
Date: Mon, 24 Nov 2025 12:21:00 +0000
Message-ID: <464564.patch.a4ba55ef2ae0@nixpkgs.nixlore.dev>
In-Reply-To: <464564@nixpkgs.nixlore.dev>
References: <464564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464564/commits/a4ba55ef2ae014f37c3594edd2b320d31061f435
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghalint/package.nix | 56 +++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghalint/package.nix

diff --git a/pkgs/by-name/gh/ghalint/package.nix b/pkgs/by-name/gh/ghalint/package.nix
new file mode 100644
index 000000000000..d03de74a3625
--- /dev/null
+++ b/pkgs/by-name/gh/ghalint/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ghalint";
+  version = "1.5.3";
+
+  src = fetchFromGitHub {
+    owner = "suzuki-shunsuke";
+    repo = "ghalint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zll71vSqSKIij/TUi4LnGtVqmLhK9UViFDkpnuEvmz8=";
+  };
+
+  vendorHash = "sha256-pCrVBgS7eLCYlfY6FyAGAeEhpV2dYQowtE/BoRUju0o=";
+
+  subPackages = [ "cmd/ghalint" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd 'ghalint' \
+      --bash <("$out/bin/ghalint" completion bash) \
+      --zsh <("$out/bin/ghalint" completion zsh) \
+      --fish <("$out/bin/ghalint" completion fish)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  meta = {
+    homepage = "https://github.com/suzuki-shunsuke/ghalint";
+    description = "GitHub Actions linter for security best practice";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryota2357 ];
+    mainProgram = "ghalint";
+  };
+})
