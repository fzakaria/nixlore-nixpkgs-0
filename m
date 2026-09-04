From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.servestatic: init at 4.3.4
Date: Fri, 04 Sep 2026 18:17:25 +0000
Message-ID: <559972.patch.4b0818f1448a@nixpkgs.nixlore.dev>
In-Reply-To: <559972@nixpkgs.nixlore.dev>
References: <559972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559972/commits/4b0818f1448a720511f96c73bccd19fcb37ff12b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 .../python-modules/servestatic/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/servestatic/default.nix

diff --git a/pkgs/development/python-modules/servestatic/default.nix b/pkgs/development/python-modules/servestatic/default.nix
new file mode 100644
index 000000000000..88af4f756bab
--- /dev/null
+++ b/pkgs/development/python-modules/servestatic/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  hatchling,
+  asgiref,
+  brotli,
+  django,
+  httpx,
+  pytestCheckHook,
+  pytest-timeout,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "servestatic";
+  version = "4.3.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Archmonger";
+    repo = "ServeStatic";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-zm6wR+LZkmdooB9lXY8EVAhatd2eRMmBtHpV6Z7+Ey0=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ asgiref ];
+
+  nativeCheckInputs = [
+    brotli
+    django
+    httpx
+    pytestCheckHook
+    pytest-timeout
+  ];
+
+  disabledTests = [
+    # does not work when testing at epoch
+    "test_modified"
+  ];
+
+  meta = {
+    description = "Production-grade Python static file server. Middleware or standalone.";
+    homepage = "https://github.com/Archmonger/ServeStatic";
+    maintainers = with lib.maintainers; [ ma27 ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 957fa2e6a271..4d1cd04b9196 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18762,6 +18762,8 @@ self: super: with self; {
 
   serverlessrepo = callPackage ../development/python-modules/serverlessrepo { };
 
+  servestatic = callPackage ../development/python-modules/servestatic { };
+
   service-identity = callPackage ../development/python-modules/service-identity { };
 
   session-info2 = callPackage ../development/python-modules/session-info2 { };
