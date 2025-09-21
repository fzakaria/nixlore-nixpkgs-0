From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container-canary: init at 0.5.0
Date: Sun, 21 Sep 2025 08:49:02 +0000
Message-ID: <444907.patch.0e54d0837281@nixpkgs.nixlore.dev>
In-Reply-To: <444907@nixpkgs.nixlore.dev>
References: <444907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444907/commits/0e54d0837281bb199bb94c0e53a429744c24cf47
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/container-canary/package.nix | 71 ++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/co/container-canary/package.nix

diff --git a/pkgs/by-name/co/container-canary/package.nix b/pkgs/by-name/co/container-canary/package.nix
new file mode 100644
index 000000000000..4cc446d9703a
--- /dev/null
+++ b/pkgs/by-name/co/container-canary/package.nix
@@ -0,0 +1,71 @@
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
+buildGoModule (finalAttrs: {
+  pname = "container-canary";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "container-canary";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AipqNkHcC8N6PfSDvSvb9O8L/GuQvA/d4y+NZPZipI4=";
+  };
+
+  vendorHash = "sha256-HqSt/LJP9K6LwG9Uf3qqui9LXaOqbCEOL6WzXX5N/VI=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/nvidia/container-canary/internal.Version=${finalAttrs.version}"
+    "-X=github.com/nvidia/container-canary/internal.Buildtime=1970-01-01T00:00:00Z"
+    "-X=github.com/nvidia/container-canary/internal.Commit=${finalAttrs.src.tag}"
+  ];
+
+  checkFlags =
+    let
+      # Skip tests that require access to container runtime like Docker
+      skippedTests = [
+        "TestDockerContainer"
+        "TestDockerContainerRemoves"
+        "TestValidate"
+        "TestValidateFails"
+        "TestFileDoesNotExist"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  postInstall = ''
+    mv $out/bin/container-canary $out/bin/canary
+  ''
+  + (lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd canary \
+      --bash <($out/bin/canary completion bash) \
+      --zsh <($out/bin/canary completion zsh) \
+      --fish <($out/bin/canary completion fish)
+  '');
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for testing and validating container requirements against versioned manifests";
+    homepage = "https://github.com/NVIDIA/container-canary";
+    changelog = "https://github.com/NVIDIA/container-canary/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "canary";
+  };
+})
