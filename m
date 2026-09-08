From: "gquetel" <quetel.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.giskard-scan: init at 1.0.0
Date: Tue, 08 Sep 2026 17:15:28 +0000
Message-ID: <561333.patch.f3fa35a6e1b2@nixpkgs.nixlore.dev>
In-Reply-To: <561333@nixpkgs.nixlore.dev>
References: <561333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561333/commits/f3fa35a6e1b2c2b5f07295eaf430a57612c066b9
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giskard-scan/default.nix   | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/giskard-scan/default.nix

diff --git a/pkgs/development/python-modules/giskard-scan/default.nix b/pkgs/development/python-modules/giskard-scan/default.nix
new file mode 100644
index 000000000000..f91ddab088c9
--- /dev/null
+++ b/pkgs/development/python-modules/giskard-scan/default.nix
@@ -0,0 +1,70 @@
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
+  giskard-agents,
+  giskard-checks,
+  huggingface-hub,
+  numpy,
+
+  # tests
+  httpx,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "giskard-scan";
+  version = "1.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "Giskard-AI";
+    repo = "giskard-oss";
+    tag = "giskard-scan/v${finalAttrs.version}";
+    hash = "sha256-FEMoYUX6boLHpZifHEynHF7QqL/x+PC8BVQYaVYErkc=";
+  };
+
+  # All the giskard libraries are in one repository.
+  sourceRoot = "${finalAttrs.src.name}/libs/giskard-scan";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    giskard-agents
+    giskard-checks
+    huggingface-hub
+    numpy
+  ];
+
+  # This package has no extras. The garak and deepteam extras need packages
+  # that are not in nixpkgs.
+
+  nativeCheckInputs = [
+    httpx
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # Don't attempt connections during build.
+  env.DO_NOT_TRACK = "1";
+
+  pythonImportsCheck = [ "giskard.scan" ];
+
+  meta = {
+    description = "Vulnerability scanner for agents with red teaming and prompt injection";
+    homepage = "https://github.com/Giskard-AI/giskard-oss";
+    changelog = "https://github.com/Giskard-AI/giskard-oss/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gquetel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7920f372203d..ec81275fcca5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6847,6 +6847,8 @@ self: super: with self; {
 
   giskard-llm = callPackage ../development/python-modules/giskard-llm { };
 
+  giskard-scan = callPackage ../development/python-modules/giskard-scan { };
+
   git-annex-adapter = callPackage ../development/python-modules/git-annex-adapter { };
 
   git-dummy = callPackage ../development/python-modules/git-dummy { };
