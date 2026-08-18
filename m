From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.nest-asyncio2: init at 1.7.2
Date: Tue, 18 Aug 2026 13:36:57 +0000
Message-ID: <553922.patch.11dca7aed096@nixpkgs.nixlore.dev>
In-Reply-To: <553922@nixpkgs.nixlore.dev>
References: <553922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553922/commits/11dca7aed096437ab6186a3f12c49544d8abdeba
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nest-asyncio2/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/nest-asyncio2/default.nix

diff --git a/pkgs/development/python-modules/nest-asyncio2/default.nix b/pkgs/development/python-modules/nest-asyncio2/default.nix
new file mode 100644
index 000000000000..f71ceef035da
--- /dev/null
+++ b/pkgs/development/python-modules/nest-asyncio2/default.nix
@@ -0,0 +1,39 @@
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
+  __structuredAttrs = true;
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
+    teams = [ lib.teams.jupyter ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f64756574ea..66a07e5eb319 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11847,6 +11847,8 @@ self: super: with self; {
 
   nest-asyncio = callPackage ../development/python-modules/nest-asyncio { };
 
+  nest-asyncio2 = callPackage ../development/python-modules/nest-asyncio2 { };
+
   nested-lookup = callPackage ../development/python-modules/nested-lookup { };
 
   nested-multipart-parser = callPackage ../development/python-modules/nested-multipart-parser { };
