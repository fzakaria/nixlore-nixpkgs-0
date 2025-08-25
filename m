From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.webio-api: init at 0.1.11
Date: Mon, 25 Aug 2025 03:13:37 +0000
Message-ID: <436658.patch.a14a2d5e2967@nixpkgs.nixlore.dev>
In-Reply-To: <436658@nixpkgs.nixlore.dev>
References: <436658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436658/commits/a14a2d5e2967880fe012fcd4703c8489a20d42ee
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/webio-api/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/webio-api/default.nix

diff --git a/pkgs/development/python-modules/webio-api/default.nix b/pkgs/development/python-modules/webio-api/default.nix
new file mode 100644
index 000000000000..b77a2460b0b0
--- /dev/null
+++ b/pkgs/development/python-modules/webio-api/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  aiohttp,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "webio-api";
+  version = "0.1.11";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "webio_api";
+    inherit version;
+    hash = "sha256-fPlAWu/P9gOjlQ62qAesLcLkNznAiMAAqxAlQi9oxZk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "webio_api" ];
+
+  meta = {
+    description = "Simple API to use for communication with WebIO device meant for Home Assistant integration";
+    homepage = "https://github.com/nasWebio/webio_api";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e8e93b25913..093fdd12001a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19769,6 +19769,8 @@ self: super: with self; {
 
   webidl = callPackage ../development/python-modules/webidl { };
 
+  webio-api = callPackage ../development/python-modules/webio-api { };
+
   weblate-language-data = callPackage ../development/python-modules/weblate-language-data { };
 
   weblate-schemas = callPackage ../development/python-modules/weblate-schemas { };
