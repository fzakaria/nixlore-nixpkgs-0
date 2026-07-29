From: "Ryan Housand" <rhousand@tryondirect.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yet-another-cloudwatch-exporter: init at 0.67.0
Date: Wed, 29 Jul 2026 18:58:12 +0000
Message-ID: <547172.patch.dde5a19ff85b@nixpkgs.nixlore.dev>
In-Reply-To: <547172@nixpkgs.nixlore.dev>
References: <547172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547172/commits/dde5a19ff85bf16e7e206591d6be4526c7718ae0
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../package.nix                               | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix

diff --git a/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
new file mode 100644
index 000000000000..5866ac923c99
--- /dev/null
+++ b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "yet-another-cloudwatch-exporter";
+  version = "0.67.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "prometheus-community";
+    repo = "yet-another-cloudwatch-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3VMNLkzzwJX4ZhLihppjyBZDD/W+z5xLsMkZLUYHOF0=";
+  };
+
+  vendorHash = "sha256-0wHvXiYQGYU89SSOEBxiSC0CLGwOfN2Dzn8WeEBLYFk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
+    "-X github.com/prometheus/common/version.Branch=master"
+    "-X github.com/prometheus/common/version.BuildUser=nixbld@nixpkgs"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prometheus exporter for AWS CloudWatch metrics";
+    homepage = "https://github.com/prometheus-community/yet-another-cloudwatch-exporter";
+    changelog = "https://github.com/prometheus-community/yet-another-cloudwatch-exporter/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rhousand ];
+    mainProgram = "yace";
+  };
+})
