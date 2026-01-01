From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/53] python3Packages.pymongo-search-utils: init at 0.1.0
Date: Thu, 01 Jan 2026 17:54:49 +0000
Message-ID: <475972.patch.981e7fba7ab0@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972/commits/981e7fba7ab05a3016870d0624c19068d32d473a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb0a9729845082732ac39d295feae141e8ac09cb)
---
 .../pymongo-search-utils/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymongo-search-utils/default.nix

diff --git a/pkgs/development/python-modules/pymongo-search-utils/default.nix b/pkgs/development/python-modules/pymongo-search-utils/default.nix
new file mode 100644
index 000000000000..5702d09294f0
--- /dev/null
+++ b/pkgs/development/python-modules/pymongo-search-utils/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pymongo,
+}:
+
+buildPythonPackage rec {
+  pname = "pymongo-search-utils";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mongodb-labs";
+    repo = "pymongo-search-utils";
+    tag = version;
+    hash = "sha256-R0GYfVeLc0zfzfEGBil/AHyt20Y0bEo+eQ9wtdNwJL8=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    pymongo
+  ];
+
+  # tests require mongodb running in the background
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pymongo_search_utils"
+  ];
+
+  meta = {
+    description = "Vector Search utilities for PyMongo";
+    homepage = "https://github.com/mongodb-labs/pymongo-search-utils/";
+    changelog = "https://github.com/mongodb-labs/pymongo-search-utils/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40c6446bf375..5b959bdb60d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13774,6 +13774,8 @@ self: super: with self; {
 
   pymongo-inmemory = callPackage ../development/python-modules/pymongo-inmemory { };
 
+  pymongo-search-utils = callPackage ../development/python-modules/pymongo-search-utils { };
+
   pymonoprice = callPackage ../development/python-modules/pymonoprice { };
 
   pymoo = callPackage ../development/python-modules/pymoo { };
