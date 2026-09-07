From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-c8y-cli: init at 2.55.0
Date: Mon, 07 Sep 2026 13:04:16 +0000
Message-ID: <560884.patch.b80f3229fb88@nixpkgs.nixlore.dev>
In-Reply-To: <560884@nixpkgs.nixlore.dev>
References: <560884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560884/commits/b80f3229fb88803031a68c3b301a5d2ee44cd4ee
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-c8y-cli/package.nix | 81 ++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/go/go-c8y-cli/package.nix

diff --git a/pkgs/by-name/go/go-c8y-cli/package.nix b/pkgs/by-name/go/go-c8y-cli/package.nix
new file mode 100644
index 000000000000..69987ba63289
--- /dev/null
+++ b/pkgs/by-name/go/go-c8y-cli/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-c8y-cli";
+  version = "2.55.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "reubenmiller";
+    repo = "go-c8y-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-swD2mFVn/N38HhdU8SCbmqcefyzWl4k/ARHkktYo2mQ=";
+  };
+
+  vendorHash = "sha256-1h4kdtdYUPqyCIhEDFRP2guduc2aXvvbolDIIFqrES0=";
+
+  # subPackage cmd/gen-docs is only built here to generate man pages in
+  # postInstall and is removed again in postInstall.
+  subPackages = [
+    "cmd/c8y"
+  ]
+  # only build gen-docs if postInstall is going to be run.
+  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "cmd/gen-docs"
+  ];
+
+  ldflags = [
+    "-s"
+    "-X=github.com/reubenmiller/go-c8y-cli/v2/pkg/cmd.buildVersion=${finalAttrs.version}"
+    "-X=github.com/reubenmiller/go-c8y-cli/v2/pkg/cmd.buildBranch=v2"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    # c8y reads config from $HOME and might look for user-installed extensions
+    writableTmpDirAsHomeHook
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export C8Y_SETTINGS_CI=true
+    export C8Y_SETTINGS_EXTENSIONS_DATADIR=$HOME/extensions
+
+    $out/bin/gen-docs --man-page --doc-path ./man
+    installManPage ./man/c8y*.1
+    rm $out/bin/gen-docs
+
+    installShellCompletion --cmd c8y \
+      --bash <(SHELL=bash $out/bin/c8y completion bash) \
+      --zsh <(SHELL=zsh $out/bin/c8y completion zsh) \
+      --fish <(SHELL=fish $out/bin/c8y completion fish)
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cumulocity IoT command line tool";
+    homepage = "https://goc8ycli.netlify.app/";
+    changelog = "https://github.com/reubenmiller/go-c8y-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ skowalak ];
+    mainProgram = "c8y";
+  };
+})
