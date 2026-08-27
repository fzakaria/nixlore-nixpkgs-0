From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nest-asyncio2: init at 1.7.2
Date: Thu, 27 Aug 2026 21:28:15 +0000
Message-ID: <557172.patch.845b6f7566b6@nixpkgs.nixlore.dev>
In-Reply-To: <557172@nixpkgs.nixlore.dev>
References: <557172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557172/commits/845b6f7566b6b4d0a2d6570b5419b34aff7dfa77
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch asyncio to allow nested event loops

https://github.com/Chaoses-Ib/nest-asyncio2
---
 .../python-modules/nest-asyncio2/default.nix  | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/nest-asyncio2/default.nix

diff --git a/pkgs/development/python-modules/nest-asyncio2/default.nix b/pkgs/development/python-modules/nest-asyncio2/default.nix
new file mode 100644
index 000000000000..f38f2dc147eb
--- /dev/null
+++ b/pkgs/development/python-modules/nest-asyncio2/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nest-asyncio2";
+  version = "1.7.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Chaoses-Ib";
+    repo = "nest-asyncio2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T7jUa4odhJZ1lpJjVmPrqur8ro2Iqccwf4khEb4ArGs=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "nest_asyncio2" ];
+
+  meta = {
+    description = "Patch asyncio to allow nested event loops";
+    homepage = "https://github.com/Chaoses-Ib/nest-asyncio2";
+    changelog = "https://github.com/Chaoses-Ib/nest-asyncio2/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65be08a898ce..e97f43ae9966 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11888,6 +11888,8 @@ self: super: with self; {
 
   nest-asyncio = callPackage ../development/python-modules/nest-asyncio { };
 
+  nest-asyncio2 = callPackage ../development/python-modules/nest-asyncio2 { };
+
   nested-lookup = callPackage ../development/python-modules/nested-lookup { };
 
   nested-multipart-parser = callPackage ../development/python-modules/nested-multipart-parser { };
