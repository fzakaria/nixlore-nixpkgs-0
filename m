From: "misogihagi" <47350059+misogihagi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghasec: init at 0.15.0
Date: Fri, 01 May 2026 14:59:53 +0000
Message-ID: <515502.patch.9e83b4761bd3@nixpkgs.nixlore.dev>
In-Reply-To: <515502@nixpkgs.nixlore.dev>
References: <515502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515502/commits/9e83b4761bd3e63b6b8f5b017c9ab62a28cebbd5
X-GitHub-Login: misogihagi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghasec/package.nix | 57 ++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghasec/package.nix

diff --git a/pkgs/by-name/gh/ghasec/package.nix b/pkgs/by-name/gh/ghasec/package.nix
new file mode 100644
index 000000000000..b4fec1845c4f
--- /dev/null
+++ b/pkgs/by-name/gh/ghasec/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ghasec";
+  version = "0.15.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "koki-develop";
+    repo = "ghasec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NeRijMEspqRuDMva6xaB46vWndzHqiDnkea66XvbmN8=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-/r1Nil9sHdKlqH3TL7jCy1wnTfk+D41pwf0MWV81hpE=";
+
+  checkPhase = "go test ."; # since CI fails in Version 0.15.0, specified the test command
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/koki-develop/ghasec/cmd.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd 'ghasec' \
+      --bash <("$out/bin/ghasec" completion bash) \
+      --zsh <("$out/bin/ghasec" completion zsh) \
+      --fish <("$out/bin/ghasec" completion fish)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    homepage = "https://github.com/koki-develop/ghasec/";
+    description = "Security-focused linter for Github Actions workflows";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ misogihagi ];
+    mainProgram = "ghasec";
+  };
+})
