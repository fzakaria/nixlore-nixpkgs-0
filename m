From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.super-collections: init at 0.5.4
Date: Tue, 02 Sep 2025 21:33:52 +0000
Message-ID: <439723.patch.c8757324a48e@nixpkgs.nixlore.dev>
In-Reply-To: <439723@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723/commits/c8757324a48e9eb776faf2b55686a3f5a8c8a2e1
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../super-collections/default.nix             | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/super-collections/default.nix

diff --git a/pkgs/development/python-modules/super-collections/default.nix b/pkgs/development/python-modules/super-collections/default.nix
new file mode 100644
index 000000000000..edd693d512ad
--- /dev/null
+++ b/pkgs/development/python-modules/super-collections/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  hjson,
+  pytestCheckHook,
+  rich,
+}:
+
+buildPythonPackage rec {
+  pname = "super-collections";
+  version = "0.5.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fralau";
+    repo = "super-collections";
+    tag = "v${version}";
+    hash = "sha256-gp5BREoa1oHGm1ymDlIdlLTqyIvB0RmkNLYDJssI3VE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    hjson
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    rich
+  ];
+
+  pythonImportsCheck = [
+    "super_collections"
+  ];
+
+  meta = {
+    description = "Python SuperDictionaries (with attributes) and SuperLists";
+    homepage = "https://github.com/fralau/super-collections";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marcel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0224baca7efe..8ddf6629f267 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17774,6 +17774,8 @@ self: super: with self; {
 
   supafunc = callPackage ../development/python-modules/supafunc { };
 
+  super-collections = callPackage ../development/python-modules/super-collections { };
+
   superqt = callPackage ../development/python-modules/superqt { };
 
   supervise-api = callPackage ../development/python-modules/supervise-api { };
