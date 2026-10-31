From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-etherscan-api: rename to etherscan-python
Date: Sat, 31 Oct 2026 23:50:44 +0000
Message-ID: <581590.patch.fcf62f00039a@nixpkgs.nixlore.dev>
In-Reply-To: <581590@nixpkgs.nixlore.dev>
References: <581590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581590/commits/fcf62f00039ac1907aff9ec877cdb8b0d54444d0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../etherscan-python/default.nix              | 37 +++++++++++++++++++
 .../python-etherscan-api/default.nix          | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 40 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/development/python-modules/etherscan-python/default.nix
 delete mode 100644 pkgs/development/python-modules/python-etherscan-api/default.nix

diff --git a/pkgs/development/python-modules/etherscan-python/default.nix b/pkgs/development/python-modules/etherscan-python/default.nix
new file mode 100644
index 000000000000..022bbd773c17
--- /dev/null
+++ b/pkgs/development/python-modules/etherscan-python/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "etherscan-python";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pcko1";
+    repo = "etherscan-python";
+    tag = version;
+    hash = "sha256-HnMhWUKwVQq5RMXwSZo9q20JEnl7YN13ju01L18YAzU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # Tests require an API key
+  doCheck = false;
+
+  pythonImportsCheck = [ "etherscan" ];
+
+  meta = {
+    description = "A minimal, yet complete, python API for etherscan.io";
+    homepage = "https://github.com/pcko1/etherscan-python";
+    changelog = "https://github.com/pcko1/etherscan-python/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/development/python-modules/python-etherscan-api/default.nix b/pkgs/development/python-modules/python-etherscan-api/default.nix
deleted file mode 100644
index d9df87de0a33..000000000000
--- a/pkgs/development/python-modules/python-etherscan-api/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "python-etherscan-api";
-  version = "2.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pcko1";
-    repo = "etherscan-python";
-    tag = version;
-    hash = "sha256-HnMhWUKwVQq5RMXwSZo9q20JEnl7YN13ju01L18YAzU=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  # Tests require an API key
-  doCheck = false;
-
-  pythonImportsCheck = [ "etherscan" ];
-
-  meta = {
-    description = "A minimal, yet complete, python API for etherscan.io";
-    homepage = "https://github.com/pcko1/etherscan-python";
-    changelog = "https://github.com/pcko1/etherscan-python/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jamiemagee ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6724a4add2f..1d0bd0e2ed47 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -636,6 +636,7 @@ mapAliases {
   python-clementine-remote = throw "'python-clementine-remote' was removed because Home Assistant dropped the integration"; # Added 2026-06-04
   python-constraint = python-constraint2; # added 2026-10-20
   python-djvulibre = djvulibre-python; # Added 2026-08-07
+  python-etherscan-api = warnAlias "'python-etherscan-api' has been renamed to 'etherscan-python'" etherscan-python; # Added 2026-10-31
   python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
   python-igraph = throw "'python-igraph' has been renamed to/replaced by 'igraph'"; # Converted to throw 2025-10-29
   python-jsonrpc-server = throw "python-jsonrpc-server has been removed because it was no longer used by anything"; # added 2025-11-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a1b1fc58fa9..d8b19fd40950 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5745,6 +5745,8 @@ self: super: with self; {
 
   eth-utils = callPackage ../development/python-modules/eth-utils { };
 
+  etherscan-python = callPackage ../development/python-modules/etherscan-python { };
+
   ethtool = callPackage ../development/python-modules/ethtool { };
 
   etils = callPackage ../development/python-modules/etils { };
@@ -17057,8 +17059,6 @@ self: super: with self; {
 
   python-etcd = callPackage ../development/python-modules/python-etcd { };
 
-  python-etherscan-api = callPackage ../development/python-modules/python-etherscan-api { };
-
   python-ev3dev2 = callPackage ../development/python-modules/python-ev3dev2 { };
 
   python-family-hub-local = callPackage ../development/python-modules/python-family-hub-local { };
