From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beanhub-inbox: init at 3.0.1
Date: Sun, 24 Aug 2025 18:29:33 +0000
Message-ID: <436541.patch.349477fe5171@nixpkgs.nixlore.dev>
In-Reply-To: <436541@nixpkgs.nixlore.dev>
References: <436541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436541/commits/349477fe5171331a74a4393fb2ed6b5fc27006a7
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanhub-inbox/default.nix  | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/beanhub-inbox/default.nix

diff --git a/pkgs/development/python-modules/beanhub-inbox/default.nix b/pkgs/development/python-modules/beanhub-inbox/default.nix
new file mode 100644
index 000000000000..b66eb5f34ec9
--- /dev/null
+++ b/pkgs/development/python-modules/beanhub-inbox/default.nix
@@ -0,0 +1,58 @@
+{
+  buildPythonPackage,
+  email-validator,
+  fetchFromGitHub,
+  hatchling,
+  jinja2,
+  lib,
+  lxml,
+  ollama,
+  pydantic,
+  pytest-factoryboy,
+  pytest-mock,
+  pytestCheckHook,
+  pythonOlder,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "beanhub-inbox";
+  version = "0.2.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "LaunchPlatform";
+    repo = "beanhub-inbox";
+    tag = version;
+    hash = "sha256-WWfZsJRm2rJI85vmFt/AtV++5vpSTJZpRrk3PdHMhAA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    jinja2
+    pydantic
+    pyyaml
+    ollama
+    lxml
+    email-validator
+  ];
+
+  nativeCheckInputs = [
+    pytest-factoryboy
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "beanhub_inbox" ];
+
+  meta = {
+    description = "Email processing engine for archiving and extracting financial data with LLM";
+    homepage = "https://github.com/LaunchPlatform/beanhub-inbox/";
+    changelog = "https://github.com/LaunchPlatform/beanhub-inbox/releases/tag/${version}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ polyfloyd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3429aee40ea..26d175981b92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1783,6 +1783,8 @@ self: super: with self; {
 
   beanhub-import = callPackage ../development/python-modules/beanhub-import { };
 
+  beanhub-inbox = callPackage ../development/python-modules/beanhub-inbox { };
+
   beanquery = callPackage ../development/python-modules/beanquery { };
 
   beanstalkc = callPackage ../development/python-modules/beanstalkc { };
