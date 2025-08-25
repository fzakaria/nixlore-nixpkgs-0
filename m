From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.greenwavereality: init at 0.5.1
Date: Mon, 25 Aug 2025 02:34:33 +0000
Message-ID: <436647.patch.761cf127e775@nixpkgs.nixlore.dev>
In-Reply-To: <436647@nixpkgs.nixlore.dev>
References: <436647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436647/commits/761cf127e77586dd84936f06222bd78bc9057263
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../greenwavereality/default.nix              | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/greenwavereality/default.nix

diff --git a/pkgs/development/python-modules/greenwavereality/default.nix b/pkgs/development/python-modules/greenwavereality/default.nix
new file mode 100644
index 000000000000..b49b9cd01a94
--- /dev/null
+++ b/pkgs/development/python-modules/greenwavereality/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  requests,
+  xmltodict,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "greenwavereality";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-bNTO9qHoOe3A7TYiUwLBVq4eWyGoIfCoguizM1hKk/Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    xmltodict
+    urllib3
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "greenwavereality" ];
+
+  meta = {
+    description = "Control of Greenwave Reality Lights";
+    homepage = "https://github.com/dfiel/greenwavereality";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e8e93b25913..7fee8baebbdf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6272,6 +6272,8 @@ self: super: with self; {
   # built-in for pypi
   greenlet = if isPyPy then null else callPackage ../development/python-modules/greenlet { };
 
+  greenwavereality = callPackage ../development/python-modules/greenwavereality { };
+
   gremlinpython = callPackage ../development/python-modules/gremlinpython { };
 
   grep-ast = callPackage ../development/python-modules/grep-ast { };
