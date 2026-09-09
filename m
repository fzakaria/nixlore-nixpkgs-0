From: "Bjarki B. Harksen" <bjarki@harksen.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bscpylgtv: init at 0.5.2
Date: Wed, 09 Sep 2026 16:18:40 +0000
Message-ID: <561651.patch.c3aec5b4ba16@nixpkgs.nixlore.dev>
In-Reply-To: <561651@nixpkgs.nixlore.dev>
References: <561651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561651/commits/c3aec5b4ba1619ea96fcf9059086ebdfaa7cfd66
X-GitHub-Login: mrbjarksen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bscpylgtv/default.nix      | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/bscpylgtv/default.nix

diff --git a/pkgs/development/python-modules/bscpylgtv/default.nix b/pkgs/development/python-modules/bscpylgtv/default.nix
new file mode 100644
index 000000000000..7cb361868d90
--- /dev/null
+++ b/pkgs/development/python-modules/bscpylgtv/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  sqlitedict,
+  websockets,
+
+  # optional-dependencies
+  numpy,
+
+  # tests
+  pytest,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bscpylgtv";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "chros73";
+    repo = "bscpylgtv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8h7H5MA07i5A4JmKVToL6YNi2YeQaj9Gh+0mudA0e8o=";
+  };
+
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    sqlitedict
+    websockets
+  ];
+
+  optional-dependencies = {
+    with_calibration = [ numpy ];
+  };
+
+  nativeCheckInputs = [
+    pytest
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [ "bscpylgtv" ];
+
+  meta = {
+    description = "Library to control webOS based LG TV units";
+    mainProgram = "bscpylgtvcommand";
+    homepage = "https://github.com/chros73/bscpylgtv";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mrbjarksen ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ffcc48a24dd..ef47d714a92d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2698,6 +2698,8 @@ self: super: with self; {
 
   brunt = callPackage ../development/python-modules/brunt { };
 
+  bscpylgtv = callPackage ../development/python-modules/bscpylgtv { };
+
   bsdiff4 = callPackage ../development/python-modules/bsdiff4 { };
 
   bson = callPackage ../development/python-modules/bson { };
