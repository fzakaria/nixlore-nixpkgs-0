From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mythic: init at 0.2.11
Date: Tue, 08 Dec 2026 18:12:56 +0000
Message-ID: <599517.patch.9849513bc670@nixpkgs.nixlore.dev>
In-Reply-To: <599517@nixpkgs.nixlore.dev>
References: <599517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599517/commits/9849513bc67013af53e6a62d752c157c76dbb2fd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interact with Mythic C2 Framework Instances

https://pypi.org/project/mythic
---
 .../python-modules/mythic/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/mythic/default.nix

diff --git a/pkgs/development/python-modules/mythic/default.nix b/pkgs/development/python-modules/mythic/default.nix
new file mode 100644
index 000000000000..d920cd7f7853
--- /dev/null
+++ b/pkgs/development/python-modules/mythic/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  gql,
+  nix-update-script,
+  pycryptodome,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mythic";
+  version = "0.2.11";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Zd+h3R/udLRasktf4b9gSkzFV73dbCuygCTB7ruKP8I=";
+  };
+
+  pythonRelaxDeps = [ "gql" ];
+
+  pythonRemoveDeps = [ "asyncio" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    gql
+    pycryptodome
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "mythic" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interact with Mythic C2 Framework Instances";
+    homepage = "https://pypi.org/project/mythic";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cae058dcad4b..57f97a7a00d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12082,6 +12082,8 @@ self: super: with self; {
 
   myst-parser = callPackage ../development/python-modules/myst-parser { };
 
+  mythic = callPackage ../development/python-modules/mythic { };
+
   myuplink = callPackage ../development/python-modules/myuplink { };
 
   nab = callPackage ../development/python-modules/nab { };
