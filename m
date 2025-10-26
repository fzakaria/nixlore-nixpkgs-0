From: "Sebastian Loschert" <sebastian.loschert@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.grimp: init at 3.12
Date: Sun, 26 Oct 2025 18:13:02 +0000
Message-ID: <455958.patch.b698c0a64f38@nixpkgs.nixlore.dev>
In-Reply-To: <455958@nixpkgs.nixlore.dev>
References: <455958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455958/commits/b698c0a64f38a9b47a9544e3293523ead2e2e874
X-GitHub-Login: sloschert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grimp/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/grimp/default.nix

diff --git a/pkgs/development/python-modules/grimp/default.nix b/pkgs/development/python-modules/grimp/default.nix
new file mode 100644
index 000000000000..e057f2e88603
--- /dev/null
+++ b/pkgs/development/python-modules/grimp/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "grimp";
+  version = "3.12";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-GnM7HXGcQr0vraWCQJdfp9CZNrVxIMNLZM+zHkJwEBA=";
+  };
+
+  cargoRoot = "rust";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    sourceRoot = "grimp-${version}/${cargoRoot}";
+    hash = "sha256-85MKqQ77mjUdjDZP6pvAN7HQvzaEIukDl7Pl+YS1HSM=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  propagatedBuildInputs = [
+    typing-extensions
+  ];
+
+  meta = {
+    description = "Builds a queryable graph of the imports within one or more Python packages";
+    homepage = "https://github.com/python-grimp/grimp";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ sloschert ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71da13207798..f478d934baff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6356,6 +6356,8 @@ self: super: with self; {
 
   griffe = callPackage ../development/python-modules/griffe { };
 
+  grimp = callPackage ../development/python-modules/grimp { };
+
   grip = callPackage ../development/python-modules/grip { };
 
   groestlcoin-hash = callPackage ../development/python-modules/groestlcoin-hash { };
