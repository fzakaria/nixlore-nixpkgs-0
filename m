From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pkg-metadata: init at 0.3
Date: Mon, 22 Sep 2025 13:47:53 +0000
Message-ID: <445225.patch.510d4fc29202@nixpkgs.nixlore.dev>
In-Reply-To: <445225@nixpkgs.nixlore.dev>
References: <445225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445225/commits/510d4fc29202b568deadb39f346c7dffcb2bb28d
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pkg-metadata/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pkg-metadata/default.nix

diff --git a/pkgs/development/python-modules/pkg-metadata/default.nix b/pkgs/development/python-modules/pkg-metadata/default.nix
new file mode 100644
index 000000000000..ce8cfeaf3c1b
--- /dev/null
+++ b/pkgs/development/python-modules/pkg-metadata/default.nix
@@ -0,0 +1,38 @@
+{
+  flit-core,
+  lib,
+  buildPythonPackage,
+  pytestCheckHook,
+  git,
+  fetchFromGitHub,
+}:
+
+buildPythonPackage rec {
+  pname = "pkg-metadata";
+  version = "0.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    tag = version;
+    owner = "pfmoore";
+    repo = "pkg_metadata";
+    sha256 = "sha256-F19Xjy1VJnoonyZThXMplsUvuoqKnxl0k5+fm0tQp/k=";
+  };
+
+  buildInputs = [ flit-core ];
+
+  nativeCheckInputs = [
+    git
+    pytestCheckHook
+  ];
+  disabledTestPaths = [
+    "manual_test.py"
+  ];
+
+  meta = {
+    description = "Manage Python package metadata";
+    homepage = "https://github.com/pfmoore/pkg_metadata";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b24be35090c4..f6ec1f587984 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11853,6 +11853,8 @@ self: super: with self; {
 
   pkg-about = callPackage ../development/python-modules/pkg-about { };
 
+  pkg-metadata = callPackage ../development/python-modules/pkg-metadata { };
+
   pkgconfig = callPackage ../development/python-modules/pkgconfig { };
 
   pkginfo = callPackage ../development/python-modules/pkginfo { };
