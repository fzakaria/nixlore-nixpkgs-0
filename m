From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.puppetparser: init at 0.2.14
Date: Sun, 15 Nov 2026 10:55:32 +0000
Message-ID: <588547.patch.b346759bf340@nixpkgs.nixlore.dev>
In-Reply-To: <588547@nixpkgs.nixlore.dev>
References: <588547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588547/commits/b346759bf340a2268fbc1272d0628026c3b3301b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parser from Puppet to an object model

https://pypi.org/project/puppetparser
---
 .../python-modules/puppetparser/default.nix   | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/puppetparser/default.nix

diff --git a/pkgs/development/python-modules/puppetparser/default.nix b/pkgs/development/python-modules/puppetparser/default.nix
new file mode 100644
index 000000000000..2f43d6b6ea84
--- /dev/null
+++ b/pkgs/development/python-modules/puppetparser/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+  ply,
+  poetry-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "puppetparser";
+  version = "0.2.14";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-di8R1ysLX6zjml6blh9S6JLA4FqFoLLPLFpDe5HHWdw=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ ply ];
+
+  pythonImportsCheck = [ "puppetparser" ];
+
+  # Tests are not shipped
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Parser from Puppet to an object model";
+    homepage = "https://pypi.org/project/puppetparser";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 377fb169116e..b61632ac36a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14419,6 +14419,8 @@ self: super: with self; {
 
   pulumiverse-talos = callPackage pkgs.pulumiPackages.pulumiverse-talos.sdks.python.override { };
 
+  puppetparser = callPackage ../development/python-modules/puppetparser { };
+
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
 
   pure-eval = callPackage ../development/python-modules/pure-eval { };
