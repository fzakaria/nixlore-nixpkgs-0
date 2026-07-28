From: "Ryota Ikezawa" <pavegy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aqua: init at 2.62.2
Date: Tue, 28 Jul 2026 04:24:15 +0000
Message-ID: <546548.patch.d2c21920b1a6@nixpkgs.nixlore.dev>
In-Reply-To: <546548@nixpkgs.nixlore.dev>
References: <546548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546548/commits/d2c21920b1a68b451369c64e098e46054915d2bc
X-GitHub-Login: paveg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aqua/package.nix | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/aq/aqua/package.nix

diff --git a/pkgs/by-name/aq/aqua/package.nix b/pkgs/by-name/aq/aqua/package.nix
new file mode 100644
index 000000000000..5df411d006e6
--- /dev/null
+++ b/pkgs/by-name/aq/aqua/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+let
+  mainProgram = "aqua";
+in
+buildGoModule (finalAttrs: {
+  pname = "aqua";
+  version = "2.62.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "aquaproj";
+    repo = "aqua";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kwa7u4UvJ4yq0MKQUz/hF+I4GLZhX+Kzx3PMivfdOpI=";
+  };
+
+  vendorHash = "sha256-4m0v1zLgtHq2kMg6Y/a0EytY+jE17A2qbbR1gZ4qTBs=";
+
+  subPackages = [ "cmd/aqua" ];
+
+  env.CGO_ENABLED = 0;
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
+    installShellCompletion --cmd ${mainProgram} \
+      --bash <("$out/bin/${mainProgram}" completion bash) \
+      --zsh <("$out/bin/${mainProgram}" completion zsh) \
+      --fish <("$out/bin/${mainProgram}" completion fish)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^v([\\d\\.]+)$" ];
+  };
+
+  meta = {
+    inherit mainProgram;
+    description = "Declarative CLI version manager";
+    homepage = "https://github.com/aquaproj/aqua";
+    changelog = "https://github.com/aquaproj/aqua/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ paveg ];
+    platforms = lib.platforms.unix;
+  };
+})
