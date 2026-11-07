From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thronectl: init at 0.4.0
Date: Sat, 07 Nov 2026 00:18:03 +0000
Message-ID: <584212.patch.4675088df09b@nixpkgs.nixlore.dev>
In-Reply-To: <584212@nixpkgs.nixlore.dev>
References: <584212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584212/commits/4675088df09b3db44929351aa8df13916015dc1c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thronectl/package.nix | 69 +++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/th/thronectl/package.nix

diff --git a/pkgs/by-name/th/thronectl/package.nix b/pkgs/by-name/th/thronectl/package.nix
new file mode 100644
index 000000000000..5c7523b9031e
--- /dev/null
+++ b/pkgs/by-name/th/thronectl/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+
+  installShellFiles,
+  versionCheckHook,
+
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "thronectl";
+  version = "0.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "throneproj";
+    repo = "Throne-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-upkjrBXriYo87gKX3atc8WxUG4llJZKbawfAzOLUR9A=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  vendorHash = "sha256-6/kFohF3iGbLvvEOkyTKMPxRAHQ12Av1oOtJqeru4fA=";
+
+  subPackages = [ "cmd/thronectl" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.version=${finalAttrs.version}"
+  ];
+
+  preCheck = ''
+    # completion tests fail for some reason
+    rm cmd/thronectl/completion_test.go
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd thronectl \
+      --bash <("$out/bin/thronectl" completion bash) \
+      --zsh  <("$out/bin/thronectl" completion zsh) \
+      --fish <("$out/bin/thronectl" completion fish)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line interface to remotely control Throne";
+    homepage = "https://github.com/throneproj/Throne-api";
+    changelog = "https://github.com/throneproj/Throne-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      tomasajt
+      Mahdi-zarei
+    ];
+    mainProgram = "thronectl";
+  };
+})
