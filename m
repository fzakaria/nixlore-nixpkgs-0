From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ua-generator: init at 2.1.1
Date: Thu, 04 Jun 2026 12:28:20 +0000
Message-ID: <527953.patch.f9b5a11a33a9@nixpkgs.nixlore.dev>
In-Reply-To: <527953@nixpkgs.nixlore.dev>
References: <527953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527953/commits/f9b5a11a33a916493a9fe8a469385c7c102bd2fa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random user-agent generator

https://github.com/iamdual/ua-generator
---
 .../python-modules/ua-generator/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/ua-generator/default.nix

diff --git a/pkgs/development/python-modules/ua-generator/default.nix b/pkgs/development/python-modules/ua-generator/default.nix
new file mode 100644
index 000000000000..7584a46f49a9
--- /dev/null
+++ b/pkgs/development/python-modules/ua-generator/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  certifi,
+  charset-normalizer,
+  fetchFromGitHub,
+  idna,
+  nix-update-script,
+  pytestCheckHook,
+  setuptools,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ua-generator";
+  version = "2.1.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "iamdual";
+    repo = "ua-generator";
+    tag = finalAttrs.version;
+    hash = "sha256-3NWVJciaaCx+YtZ+oFCMFLXfEE9A2CoErFfSi5Hf0hM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    certifi
+    charset-normalizer
+    idna
+    urllib3
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ua_generator" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Random user-agent generator";
+    homepage = "https://github.com/iamdual/ua-generator";
+    changelog = "https://github.com/iamdual/ua-generator/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de85c00a51d7..0d1e6d97a265 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20768,6 +20768,8 @@ self: super: with self; {
 
   u-msgpack-python = callPackage ../development/python-modules/u-msgpack-python { };
 
+  ua-generator = callPackage ../development/python-modules/ua-generator { };
+
   ua-parser = callPackage ../development/python-modules/ua-parser { };
 
   ua-parser-builtins = callPackage ../development/python-modules/ua-parser-builtins { };
