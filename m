From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/43] python3Packages.energyid-webhooks: init at 0.0.14
Date: Thu, 27 Nov 2025 00:21:32 +0000
Message-ID: <465435.patch.bf45076b9d33@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/bf45076b9d33b7a28e725d5445281c2fb7ef8b53
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../energyid-webhooks/default.nix             | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/energyid-webhooks/default.nix

diff --git a/pkgs/development/python-modules/energyid-webhooks/default.nix b/pkgs/development/python-modules/energyid-webhooks/default.nix
new file mode 100644
index 000000000000..0f7dc6424104
--- /dev/null
+++ b/pkgs/development/python-modules/energyid-webhooks/default.nix
@@ -0,0 +1,46 @@
+{
+  aiohttp,
+  backoff,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  requests,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "energyid-webhooks";
+  version = "0.0.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "EnergieID";
+    repo = "energyid-webhooks-py";
+    tag = "v${version}";
+    hash = "sha256-43JfRBtRoERHYkhXjslxjohm8ypzgObRBmzbEwuzu7M=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    aiohttp
+    backoff
+    requests
+  ];
+
+  pythonImportsCheck = [ "energyid_webhooks" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Light weight Python package to interface with EnergyID Webhooks";
+    homepage = "https://github.com/EnergieID/energyid-webhooks-py";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4bbc973724f6..e11b0181ed7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4857,6 +4857,8 @@ self: super: with self; {
 
   energyflow = callPackage ../development/python-modules/energyflow { };
 
+  energyid-webhooks = callPackage ../development/python-modules/energyid-webhooks { };
+
   energyzero = callPackage ../development/python-modules/energyzero { };
 
   enlighten = callPackage ../development/python-modules/enlighten { };
