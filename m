From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.spotipyfree: init at 1.5.0
Date: Mon, 18 May 2026 05:51:21 +0000
Message-ID: <521452.patch.530df7f631da@nixpkgs.nixlore.dev>
In-Reply-To: <521452@nixpkgs.nixlore.dev>
References: <521452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521452/commits/530df7f631da6b539e6da656ab38cc9df108bae0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spotipyfree/default.nix    | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/spotipyfree/default.nix

diff --git a/pkgs/development/python-modules/spotipyfree/default.nix b/pkgs/development/python-modules/spotipyfree/default.nix
new file mode 100644
index 000000000000..11a0aec1df39
--- /dev/null
+++ b/pkgs/development/python-modules/spotipyfree/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  pymongo,
+  setuptools,
+  spotapi,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "spotipyfree";
+  version = "1.5.0";
+  pyproject = true;
+
+  # no tags on GitHub
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-MwqdvhpMWjGlH8mB2yGUWPghNLllUcbZ6jZjpftpYRk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pymongo
+    spotapi
+  ];
+
+  pythonImportsCheck = [ "SpotipyFree" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Spotipy-compatible wrapper using SpotAPI";
+    homepage = "https://github.com/TzurSoffer/spotipyFree";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 512b3b292241..4b92cf472b74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18569,6 +18569,8 @@ self: super: with self; {
 
   spotipy = callPackage ../development/python-modules/spotipy { };
 
+  spotipyfree = callPackage ../development/python-modules/spotipyfree { };
+
   spsdk = callPackage ../development/python-modules/spsdk { };
 
   spsdk-mcu-link = callPackage ../development/python-modules/spsdk-mcu-link { };
