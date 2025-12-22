From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.graphemeu: init at 0.10.0
Date: Mon, 22 Dec 2025 21:13:54 +0000
Message-ID: <473415.patch.785872b38ebd@nixpkgs.nixlore.dev>
In-Reply-To: <473415@nixpkgs.nixlore.dev>
References: <473415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473415/commits/785872b38ebd5b45056d9d9a6995d2c798a84ff0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/timendum/grapheme
---
 .../python-modules/alive-progress/default.nix |  4 +-
 .../python-modules/graphemeu/default.nix      | 38 +++++++++++++++++++
 .../python-modules/mastodon-py/default.nix    |  4 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 43 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/graphemeu/default.nix

diff --git a/pkgs/development/python-modules/alive-progress/default.nix b/pkgs/development/python-modules/alive-progress/default.nix
index be8637bdd46d..4455ad39e5f5 100644
--- a/pkgs/development/python-modules/alive-progress/default.nix
+++ b/pkgs/development/python-modules/alive-progress/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
-  grapheme,
+  graphemeu,
   pytestCheckHook,
   python,
   setuptools,
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     about-time
-    grapheme
+    graphemeu
   ];
 
   pythonRelaxDeps = [ "about_time" ];
diff --git a/pkgs/development/python-modules/graphemeu/default.nix b/pkgs/development/python-modules/graphemeu/default.nix
new file mode 100644
index 000000000000..060aae37b12e
--- /dev/null
+++ b/pkgs/development/python-modules/graphemeu/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "graphemeu";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "timendum";
+    repo = "grapheme";
+    tag = "v${version}";
+    hash = "sha256-qDspbeOmlfQ4VLPdKEuxNPYilKjwUcAJiEOMfx9fFlI=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "grapheme" ];
+
+  meta = {
+    description = "Python package for grapheme aware string handling";
+    homepage = "https://github.com/timendum/grapheme";
+    changelog = "https://github.com/timendum/grapheme/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+}
diff --git a/pkgs/development/python-modules/mastodon-py/default.nix b/pkgs/development/python-modules/mastodon-py/default.nix
index fa7c29b4452c..6444f9e521f3 100644
--- a/pkgs/development/python-modules/mastodon-py/default.nix
+++ b/pkgs/development/python-modules/mastodon-py/default.nix
@@ -5,7 +5,7 @@
   blurhash,
   cryptography,
   decorator,
-  grapheme,
+  graphemeu,
   http-ece,
   python-dateutil,
   python-magic,
@@ -42,7 +42,7 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     blurhash = [ blurhash ];
-    grapheme = [ grapheme ];
+    grapheme = [ graphemeu ];
     webpush = [
       http-ece
       cryptography
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad438a98e6fc..0959537c9935 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6550,7 +6550,7 @@ self: super: with self; {
 
   graph-tool = callPackage ../development/python-modules/graph-tool { inherit (pkgs) cgal graphviz; };
 
-  grapheme = callPackage ../development/python-modules/grapheme { };
+  graphemeu = callPackage ../development/python-modules/graphemeu { };
 
   graphene = callPackage ../development/python-modules/graphene { };
 
