From: "Marco De Luca" <marcodl404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] topf: init at 0.6.2
Date: Wed, 02 Sep 2026 20:50:41 +0000
Message-ID: <559285.patch.951fbd8ab85f@nixpkgs.nixlore.dev>
In-Reply-To: <559285@nixpkgs.nixlore.dev>
References: <559285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559285/commits/951fbd8ab85f62c2b219f42f3beb5e260f94fab5
X-GitHub-Login: mdnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topf/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/to/topf/package.nix

diff --git a/pkgs/by-name/to/topf/package.nix b/pkgs/by-name/to/topf/package.nix
new file mode 100644
index 000000000000..29ecf4d3f95f
--- /dev/null
+++ b/pkgs/by-name/to/topf/package.nix
@@ -0,0 +1,49 @@
+{
+  buildGo127Module,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "topf";
+  version = "0.6.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "postfinance";
+    repo = "topf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-frUyZtpA0iyFwHxlN5SqZ0WFfU4sMalmdkHtulg+B3I=";
+  };
+
+  vendorHash = "sha256-VLZLPM1/a1Lf5ggk4pwB/AL+Drrdfmm3f9DYjvpBKcA=";
+
+  subPackages = [ "cmd/topf" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "CLI for managing Talos based Kubernetes clusters";
+    longDescription = ''
+      TOPF (Talos Orchestrator by PostFinance) manages Talos based
+      Kubernetes clusters. It provides functionality for bootstrapping
+      new clusters, resetting existing ones, and applying configuration
+      changes.
+    '';
+    homepage = "https://github.com/postfinance/topf";
+    changelog = "https://github.com/postfinance/topf/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "topf";
+    maintainers = with lib.maintainers; [ mdnix ];
+  };
+})
