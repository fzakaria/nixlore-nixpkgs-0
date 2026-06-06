From: "Fred Drake" <fred.drake@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] traceway-cli: init at 1.8.14
Date: Sat, 06 Jun 2026 22:27:14 +0000
Message-ID: <528966.patch.99e6077e3c39@nixpkgs.nixlore.dev>
In-Reply-To: <528966@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966/commits/99e6077e3c391f8b81bf46e5d99e708bf89c3446
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traceway-cli/package.nix | 73 ++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/tr/traceway-cli/package.nix

diff --git a/pkgs/by-name/tr/traceway-cli/package.nix b/pkgs/by-name/tr/traceway-cli/package.nix
new file mode 100644
index 000000000000..0364990de858
--- /dev/null
+++ b/pkgs/by-name/tr/traceway-cli/package.nix
@@ -0,0 +1,73 @@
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
+  __structuredAttrs = true;
+
+  pname = "traceway-cli";
+  version = "1.8.14";
+
+  src = fetchFromGitHub {
+    owner = "tracewayapp";
+    repo = "traceway";
+    tag = "cli/v${finalAttrs.version}";
+    hash = "sha256-WKcHDDCz89pTeQHIXDdLYieYEwjl/SQKpg//LosVcwk=";
+  };
+
+  # The Go module and main package live in cli/ of a monorepo that also contains
+  # sibling Go directories (backend/, frontend/). Confine the build to cli/ and
+  # disable workspace mode so the toolchain never discovers the siblings.
+  sourceRoot = "${finalAttrs.src.name}/cli";
+  env.GOWORK = "off";
+
+  # Upstream CI builds pure Go with CGO disabled.
+  env.CGO_ENABLED = 0;
+
+  vendorHash = "sha256-T+LtdUo8Cog+lECRVaRS/+ARqU6zHNXfIAc6P7n/OfE=";
+
+  subPackages = [ "cmd/traceway" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd traceway \
+      --bash <($out/bin/traceway completion bash) \
+      --zsh <($out/bin/traceway completion zsh) \
+      --fish <($out/bin/traceway completion fish)
+  '';
+
+  # The checkPhase tests use httptest.NewServer, which binds a loopback socket;
+  # the Darwin sandbox blocks local networking by default, so allow it.
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script {
+    # Repo also publishes backend/v* tags; keep updates on the cli/ train.
+    extraArgs = [ "--version-regex=cli/v([0-9.]+)" ];
+  };
+
+  meta = {
+    description = "Command-line client for the Traceway observability platform";
+    homepage = "https://github.com/tracewayapp/traceway";
+    changelog = "https://github.com/tracewayapp/traceway/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "traceway";
+    maintainers = with lib.maintainers; [ fred-drake ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
