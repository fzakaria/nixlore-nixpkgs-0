From: "mcuste" <github@muratcanuste.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flytectl: init at 0.9.8
Date: Fri, 08 Aug 2025 15:33:09 +0000
Message-ID: <432031.patch.6e82548f5255@nixpkgs.nixlore.dev>
In-Reply-To: <432031@nixpkgs.nixlore.dev>
References: <432031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432031/commits/6e82548f5255562ebfa99c98eef0035601fc2559
X-GitHub-Login: mcuste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/fl/flytectl/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fl/flytectl/package.nix

diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
new file mode 100644
index 000000000000..fcd4c6abbf41
--- /dev/null
+++ b/pkgs/by-name/fl/flytectl/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  testers,
+  flytectl,
+}:
+buildGoModule (finalAttrs: {
+  pname = "flytectl";
+  version = "0.9.8";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "flyteorg";
+    repo = "flyte";
+    tag = "flytectl/v${finalAttrs.version}";
+    hash = "sha256-p6fU+BLvhwK+4zDNBy4jwtvIll+s4jXmpYIF1mfeoB4=";
+  };
+
+  vendorHash = "sha256-h4L8BFzRiph4SBffVRH9TU5j7k+CZGshOV160mENAL0=";
+
+  sourceRoot = "${finalAttrs.src.name}/flytectl";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/flyteorg/flyte/flytestdlib/version.Version=v${finalAttrs.version}"
+    "-X github.com/flyteorg/flyte/flytestdlib/version.Build=${finalAttrs.src.tag}"
+    "-X github.com/flyteorg/flyte/flytestdlib/version.BuildTime=1970-01-01"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Tests require network and file system access
+  doCheck = false;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd flytectl \
+      --bash <($out/bin/flytectl completion bash) \
+      --fish <($out/bin/flytectl completion fish) \
+      --zsh <($out/bin/flytectl completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "flytectl version";
+    version = "v${finalAttrs.src.version}";
+  };
+
+  meta = {
+    description = "Command-line interface for Flyte, a cloud-native workflow orchestration platform";
+    downloadPage = "https://github.com/flyteorg/flyte";
+    homepage = "https://flyte.org/";
+    changelog = "https://github.com/flyteorg/flyte/releases/tag/flytectl%2Fv${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.mcuste ];
+    mainProgram = "flytectl";
+    platforms = lib.platforms.unix;
+  };
+})
