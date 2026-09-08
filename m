From: "gquetel" <quetel.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.giskard: init at 3.0.0
Date: Tue, 08 Sep 2026 17:15:29 +0000
Message-ID: <561333.patch.18ac646f1673@nixpkgs.nixlore.dev>
In-Reply-To: <561333@nixpkgs.nixlore.dev>
References: <561333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561333/commits/18ac646f16738a94f9ca085ca1e592b96d904f92
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giskard/default.nix        | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/giskard/default.nix

diff --git a/pkgs/development/python-modules/giskard/default.nix b/pkgs/development/python-modules/giskard/default.nix
new file mode 100644
index 000000000000..53b3eb3e9b56
--- /dev/null
+++ b/pkgs/development/python-modules/giskard/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  giskard-checks,
+
+  # optional-dependencies
+  giskard-agents,
+  giskard-llm,
+  giskard-scan,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "giskard";
+  version = "3.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "Giskard-AI";
+    repo = "giskard-oss";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KzvXI5kBQ4bLr64ZsUhYfqQaPer88Oa59IZxy2kXdkI=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ giskard-checks ];
+
+  # The google, regorus, garak, deepteam and aggregate extras are missing.
+  # They need packages that are not in nixpkgs.
+  optional-dependencies = {
+    openai = [ giskard-llm ] ++ giskard-llm.optional-dependencies.openai;
+    anthropic = [ giskard-llm ] ++ giskard-llm.optional-dependencies.anthropic;
+    azure = [ giskard-llm ] ++ giskard-llm.optional-dependencies.azure;
+    litellm = [ giskard-agents ] ++ giskard-agents.optional-dependencies.litellm;
+    scan = [ giskard-scan ];
+  };
+
+  # This package is placeholder. The code and the tests are in the other
+  # giskard packages.
+  doCheck = false;
+
+  pythonImportsCheck = [ "giskard.checks" ];
+
+  meta = {
+    description = "Evals, red teaming and test generation for agentic systems";
+    homepage = "https://github.com/Giskard-AI/giskard-oss";
+    changelog = "https://github.com/Giskard-AI/giskard-oss/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gquetel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec81275fcca5..e344227f6647 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6839,6 +6839,8 @@ self: super: with self; {
 
   gipc = callPackage ../development/python-modules/gipc { };
 
+  giskard = callPackage ../development/python-modules/giskard { };
+
   giskard-agents = callPackage ../development/python-modules/giskard-agents { };
 
   giskard-checks = callPackage ../development/python-modules/giskard-checks { };
