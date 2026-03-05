From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.monarchmoneycommunity: init at 1.3.0
Date: Thu, 05 Mar 2026 05:38:41 +0000
Message-ID: <496789.patch.9daf8a312b84@nixpkgs.nixlore.dev>
In-Reply-To: <496789@nixpkgs.nixlore.dev>
References: <496789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496789/commits/9daf8a312b8451515ff3b175b48e8dabed356689
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Community fork of monarchmoney. The upstream monarchmoney package is no
longer maintained. This fork fixes issues including the Monarch Money
domain change to api.monarch.com, auth persistence, and GraphQL queries.

https://github.com/bradleyseanf/monarchmoneycommunity/releases/tag/v1.3.0
---
 .../monarchmoneycommunity/default.nix         | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/monarchmoneycommunity/default.nix

diff --git a/pkgs/development/python-modules/monarchmoneycommunity/default.nix b/pkgs/development/python-modules/monarchmoneycommunity/default.nix
new file mode 100644
index 000000000000..a24baf51897f
--- /dev/null
+++ b/pkgs/development/python-modules/monarchmoneycommunity/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  gql,
+  oathtool,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "monarchmoneycommunity";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bradleyseanf";
+    repo = "monarchmoneycommunity";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xJKsA6YCcwWeqGiNYuMUjrPnj1kYtR6odB/JU1vZ/3c=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    gql
+    oathtool
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "monarchmoney" ];
+
+  meta = {
+    description = "Monarch Money API for Python";
+    homepage = "https://github.com/bradleyseanf/monarchmoneycommunity";
+    changelog = "https://github.com/bradleyseanf/monarchmoneycommunity/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c607fec6cde6..56f15afcf949 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10092,6 +10092,8 @@ self: super: with self; {
 
   monarchmoney = callPackage ../development/python-modules/monarchmoney { };
 
+  monarchmoneycommunity = callPackage ../development/python-modules/monarchmoneycommunity { };
+
   monero = callPackage ../development/python-modules/monero { };
 
   mongodict = callPackage ../development/python-modules/mongodict { };
