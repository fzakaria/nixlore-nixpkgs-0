From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] draft: init at 0.17.15
Date: Wed, 22 Jul 2026 06:57:15 +0000
Message-ID: <544452.patch.283c8a0e50c3@nixpkgs.nixlore.dev>
In-Reply-To: <544452@nixpkgs.nixlore.dev>
References: <544452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544452/commits/283c8a0e50c339d5038503239e1ee1377fcd88ee
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Azure/draft

Assisted-by: nix-init
---
 pkgs/by-name/dr/draft/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/dr/draft/package.nix

diff --git a/pkgs/by-name/dr/draft/package.nix b/pkgs/by-name/dr/draft/package.nix
new file mode 100644
index 000000000000..810ae40006cc
--- /dev/null
+++ b/pkgs/by-name/dr/draft/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "draft";
+  version = "0.17.15";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "draft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n5VZjQBSmVC06drEW9x+OhRSgxWacEwlXH8jg48iEoE=";
+  };
+
+  vendorHash = "sha256-rtLwvo0vTQZ1ukZYiv/kXOa/m87y49sSPc8c1C6cdTI=";
+
+  ldflags = [ "-s" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Tries to HTTP GET https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/master-standalone-strict/pod-v1.json
+        "TestCreateK8sFileMatchesValidFile"
+        "TestCreateK8sFileMatchesInvalidFile"
+        "TestCreateK8sFileMatchesNestedValidFile"
+        "TestCreateK8sFileMatchesNestedInvalidFile"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd draft \
+      --bash <($out/bin/draft completion bash) \
+      --fish <($out/bin/draft completion fish) \
+      --zsh <($out/bin/draft completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A day 0 tool for getting your app on k8s fast";
+    homepage = "https://github.com/Azure/draft";
+    changelog = "https://github.com/Azure/draft/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "draft";
+  };
+})
