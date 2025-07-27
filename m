From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.python-join-api: init at 0.0.9
Date: Sun, 27 Jul 2025 04:06:09 +0000
Message-ID: <428760.patch.d1c6d00c2ab1@nixpkgs.nixlore.dev>
In-Reply-To: <428760@nixpkgs.nixlore.dev>
References: <428760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428760/commits/d1c6d00c2ab1f34744ed86aa83e23a242b8ddd52
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-join-api/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-join-api/default.nix

diff --git a/pkgs/development/python-modules/python-join-api/default.nix b/pkgs/development/python-modules/python-join-api/default.nix
new file mode 100644
index 000000000000..7d40949ba733
--- /dev/null
+++ b/pkgs/development/python-modules/python-join-api/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  flask,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "python-join-api";
+  version = "0.0.9";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-FGqOqOd9VVH9hxMqYH7M10W+g5tpImxs+K4AHJJZRaE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    flask
+    requests
+  ];
+
+  pythonImportsCheck = [ "pyjoin" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Python API for interacting with Join by joaoapps";
+    homepage = "https://github.com/nkgilley/python-join-api";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29db1042e5a6..a9503f80d74f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14568,6 +14568,8 @@ self: super: with self; {
 
   python-jenkins = callPackage ../development/python-modules/python-jenkins { };
 
+  python-join-api = callPackage ../development/python-modules/python-join-api { };
+
   python-jose = callPackage ../development/python-modules/python-jose { };
 
   python-json-logger = callPackage ../development/python-modules/python-json-logger { };
