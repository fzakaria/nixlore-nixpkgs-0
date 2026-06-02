From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffyml: init at 1.6.1
Date: Tue, 02 Jun 2026 12:18:27 +0000
Message-ID: <527113.patch.5e3e20cf909c@nixpkgs.nixlore.dev>
In-Reply-To: <527113@nixpkgs.nixlore.dev>
References: <527113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527113/commits/5e3e20cf909c6c4c42f32fc56aa36b15c70f5a92
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffyml/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/di/diffyml/package.nix

diff --git a/pkgs/by-name/di/diffyml/package.nix b/pkgs/by-name/di/diffyml/package.nix
new file mode 100644
index 000000000000..47d5248ab881
--- /dev/null
+++ b/pkgs/by-name/di/diffyml/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "diffyml";
+  version = "1.6.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "szhekpisov";
+    repo = "diffyml";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kv1+bC4oyjKXfbC6cS9OPyByqp4kELta43JZ0sGMyjM=";
+  };
+
+  vendorHash = "sha256-QE/EwVzMqUO24ZAl0WBibGx6x0kNo1AUTZtfnQvX50k=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.buildDate=1970-01-01T00:00:00Z"
+  ];
+
+  excludedPackages = [
+    "bench"
+    "doc/gen-cli-ref"
+  ];
+
+  checkFlags =
+    let
+      # Skip tests that tries to do module lookup
+      skippedTests = [
+        "TestProperty3_GoModuleValidity"
+        "TestProperty5_DependencyIntegrity_BuildWithVerify"
+        "TestProperty5_DependencyIntegrity"
+        "TestProperty5_DependencyIntegrity_WithGoModCheck"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Structural YAML diff tool with Kubernetes support";
+    homepage = "https://szhekpisov.github.io/diffyml";
+    downloadPage = "https://github.com/szhekpisov/diffyml";
+    changelog = "https://github.com/szhekpisov/diffyml/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "diffyml";
+  };
+})
