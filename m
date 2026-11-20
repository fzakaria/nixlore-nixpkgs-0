From: "Dzung Nguyen" <dzung@ambierhq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skigard: init at 0.1.1
Date: Fri, 20 Nov 2026 09:53:17 +0000
Message-ID: <590787.patch.efce45c1b464@nixpkgs.nixlore.dev>
In-Reply-To: <590787@nixpkgs.nixlore.dev>
References: <590787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590787/commits/efce45c1b464672e962b8625a693abd7a36acb6a
X-GitHub-Login: pexea12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (Anthropic claude-sonnet-5-5)
---
 pkgs/by-name/sk/skigard/package.nix | 64 +++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/sk/skigard/package.nix

diff --git a/pkgs/by-name/sk/skigard/package.nix b/pkgs/by-name/sk/skigard/package.nix
new file mode 100644
index 000000000000..91a76c7c900e
--- /dev/null
+++ b/pkgs/by-name/sk/skigard/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  stdenv,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "skigard";
+  version = "0.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ambierhq";
+    repo = "skigard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pfan8utVwoFkuC7JWzyALHbJmfdZaOEV1spixMrEiYk=";
+  };
+
+  # go.mod asks for go 1.27.4, nixpkgs has 1.27.3 (GOTOOLCHAIN=local). skigard builds with 1.27.3; drop this when nixpkgs' Go catches up.
+  postPatch = ''
+    substituteInPlace go.mod --replace-fail "go 1.27.4" "go 1.27.3"
+  '';
+
+  vendorHash = "sha256-pbA/AlBz3cQYRTMnQ/qBPcinYOKokrBLNhkbRTq54gE=";
+
+  subPackages = [ "cmd/skigard" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ambierhq/skigard/internal/cli.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd skigard \
+      --bash <($out/bin/skigard completion bash) \
+      --zsh <($out/bin/skigard completion zsh) \
+      --fish <($out/bin/skigard completion fish)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lockfile and review gate for agent skills";
+    homepage = "https://github.com/ambierhq/skigard";
+    changelog = "https://github.com/ambierhq/skigard/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "skigard";
+    maintainers = with lib.maintainers; [ pexea12 ];
+  };
+})
