From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.typer-slim: expose from typer package
Date: Sat, 30 Aug 2025 15:08:53 +0000
Message-ID: <438642.patch.2a3c9d5f5394@nixpkgs.nixlore.dev>
In-Reply-To: <438642@nixpkgs.nixlore.dev>
References: <438642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438642/commits/2a3c9d5f53949482c1e0975cfc85d39f48a23487
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the slim variant, that is more lightweight, because it does not
depend on rich and shellingham.
---
 pkgs/development/python-modules/typer/default.nix | 15 +++++++++++----
 pkgs/top-level/python-packages.nix                |  2 ++
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 337369c869df..d4b5380459de 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -21,10 +21,13 @@
   pytestCheckHook,
   writableTmpDirAsHomeHook,
   procps,
+
+  # typer or typer-slim
+  package ? "typer",
 }:
 
 buildPythonPackage rec {
-  pname = "typer";
+  pname = package;
   version = "0.16.0";
   pyproject = true;
 
@@ -35,15 +38,17 @@ buildPythonPackage rec {
     hash = "sha256-WB9PIxagTHutfk3J+mNTVK8bC7TMDJquu3GLBQgaras=";
   };
 
+  env.TIANGOLO_BUILD_PACKAGE = package;
+
   build-system = [ pdm-backend ];
 
   dependencies = [
     click
     typing-extensions
-    # Build includes the standard optional by default
-    # https://github.com/tiangolo/typer/blob/0.12.3/pyproject.toml#L71-L72
   ]
-  ++ optional-dependencies.standard;
+  # typer includes the standard optional by default
+  # https://github.com/tiangolo/typer/blob/0.12.3/pyproject.toml#L71-L72
+  ++ lib.optionals (package == "typer") optional-dependencies.standard;
 
   optional-dependencies = {
     standard = [
@@ -52,6 +57,8 @@ buildPythonPackage rec {
     ];
   };
 
+  doCheck = package == "typer"; # tests expect standard dependencies
+
   nativeCheckInputs = [
     coverage # execs coverage in tests
     pytest-xdist
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1933dcc869dc..7af56d420bbb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18683,6 +18683,8 @@ self: super: with self; {
 
   typer-shell = callPackage ../development/python-modules/typer-shell { };
 
+  typer-slim = self.typer.override { package = "typer-slim"; };
+
   types-aiobotocore = callPackage ../development/python-modules/types-aiobotocore { };
 
   inherit (callPackage ../development/python-modules/types-aiobotocore-packages { })
