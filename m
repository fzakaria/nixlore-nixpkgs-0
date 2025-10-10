From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.swagger-ui-py: init 25.7.1
Date: Fri, 10 Oct 2025 23:38:59 +0000
Message-ID: <450844.patch.a12a0bbab054@nixpkgs.nixlore.dev>
In-Reply-To: <450844@nixpkgs.nixlore.dev>
References: <450844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450844/commits/a12a0bbab054ef8c2f8d11bf8394777202159ec7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swagger-ui-py/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/swagger-ui-py/default.nix

diff --git a/pkgs/development/python-modules/swagger-ui-py/default.nix b/pkgs/development/python-modules/swagger-ui-py/default.nix
new file mode 100644
index 000000000000..248cd4cc08ed
--- /dev/null
+++ b/pkgs/development/python-modules/swagger-ui-py/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  jinja2,
+  packaging,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "swagger-ui-py";
+  version = "25.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PWZER";
+    repo = "swagger-ui-py";
+    tag = "v${version}";
+    hash = "sha256-yPGt7EG8KvGoI7Unz0E7fn7nG9Ei/h8Q3TDKnuVVRkQ=";
+  };
+
+  env.VERSION = version;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    jinja2
+    packaging
+    pyyaml
+  ];
+
+  doCheck = false; # huge dependency closure on all sorts of web frameworks, http clients, etc.
+
+  pythonImportsCheck = [
+    "swagger_ui"
+  ];
+
+  meta = {
+    changelog = "https://github.com/PWZER/swagger-ui-py/releases/tag/${src.tag}";
+    description = "Swagger UI for Python web framework, such Tornado, Flask and Sanic. https://pwzer.github.io/swagger-ui-py";
+    homepage = "https://github.com/PWZER/swagger-ui-py";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4703021f89a8..296e9a6e7b5c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17905,6 +17905,8 @@ self: super: with self; {
 
   swagger-ui-bundle = callPackage ../development/python-modules/swagger-ui-bundle { };
 
+  swagger-ui-py = callPackage ../development/python-modules/swagger-ui-py { };
+
   swcgeom = callPackage ../development/python-modules/swcgeom { };
 
   swh-auth = callPackage ../development/python-modules/swh-auth { };
