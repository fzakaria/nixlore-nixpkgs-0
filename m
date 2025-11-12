From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mock: init at 1.4.14
Date: Wed, 12 Nov 2025 21:43:08 +0000
Message-ID: <461055.patch.20f0f2c0dabb@nixpkgs.nixlore.dev>
In-Reply-To: <461055@nixpkgs.nixlore.dev>
References: <461055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461055/commits/20f0f2c0dabbb286873645887b956cfb8abced31
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mock/package.nix | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/mo/mock/package.nix

diff --git a/pkgs/by-name/mo/mock/package.nix b/pkgs/by-name/mo/mock/package.nix
new file mode 100644
index 000000000000..f679adbd5334
--- /dev/null
+++ b/pkgs/by-name/mo/mock/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  pkgsBuildBuild,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mock";
+  version = "1.4.14";
+
+  src = fetchFromGitHub {
+    owner = "dhuan";
+    repo = "mock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BkIDvN1161BzL/DIbp8X2FfkQr6RcXBxq5472PLOXuc=";
+  };
+
+  vendorHash = "sha256-9L7wTSBgM8MBMBxEJvwZrfqzWM9KeCOj8TZ+lGRwbNU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # https://github.com/dhuan/mock/blob/master/scripts/create_assets.sh
+  postPatch = ''
+    substituteInPlace internal/cmd/version.go \
+      --replace-fail '__VERSION__' '${finalAttrs.version}' \
+      --replace-fail '__GOOS__' "${pkgsBuildBuild.go.GOOS}" \
+      --replace-fail '__GOARCH__' "${pkgsBuildBuild.go.GOARCH}"
+
+    substituteInPlace internal/mock/response.go \
+      --replace-fail '__MOCK_VERSION__' '${finalAttrs.version}'
+
+    # substituteInPlace tests/e2e/utils/utils.go \
+    #   --replace-fail 'BinaryPath: fmt.Sprintf("%s/bin/mock", pwd())' 'BinaryPath: "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}"'
+  '';
+
+  checkFlags = [
+    # tries to exec /build/source/tests/e2e/../../bin/mock
+    "-skip=^Test_(E2E|Middlewares).+"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+      --bash <($out/bin/${finalAttrs.meta.mainProgram} completion bash) \
+      --fish <($out/bin/${finalAttrs.meta.mainProgram} completion fish) \
+      --zsh <($out/bin/${finalAttrs.meta.mainProgram} completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool to do API mocking with scriptable responses";
+    homepage = "https://github.com/dhuan/mock";
+    changelog = "https://github.com/dhuan/mock/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "mock";
+  };
+})
