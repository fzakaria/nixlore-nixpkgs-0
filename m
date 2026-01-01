From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.hdfury: init at 1.3.0
Date: Thu, 01 Jan 2026 12:42:28 +0000
Message-ID: <475885.patch.d4d902694125@nixpkgs.nixlore.dev>
In-Reply-To: <475885@nixpkgs.nixlore.dev>
References: <475885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475885/commits/d4d902694125e5d3ad7fc6e99a0da02f9da9bbaf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python client for HDFury devices

https://github.com/glenndehaan/python-hdfury
---
 .../python-modules/hdfury/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/hdfury/default.nix

diff --git a/pkgs/development/python-modules/hdfury/default.nix b/pkgs/development/python-modules/hdfury/default.nix
new file mode 100644
index 000000000000..f34d9decb16b
--- /dev/null
+++ b/pkgs/development/python-modules/hdfury/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "hdfury";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "glenndehaan";
+    repo = "python-hdfury";
+    tag = version;
+    hash = "sha256-cV9cqZ0ogxXF2IHtywV5EyC0aIsgzRQOIQHfOT1uq8c=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  pythonImportsCheck = [ "hdfury" ];
+
+  # Module no tests
+  doCheck = false;
+
+  meta = {
+    description = "Python client for HDFury devices";
+    homepage = "https://github.com/glenndehaan/python-hdfury";
+    changelog = "https://github.com/glenndehaan/python-hdfury/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d37154edde5..e896160c9faf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6793,6 +6793,8 @@ self: super: with self; {
 
   hdfs = callPackage ../development/python-modules/hdfs { };
 
+  hdfury = callPackage ../development/python-modules/hdfury { };
+
   hdmedians = callPackage ../development/python-modules/hdmedians { };
 
   headerparser = callPackage ../development/python-modules/headerparser { };
