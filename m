From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.typer: don't depend on coverage
Date: Thu, 23 Oct 2025 03:17:04 +0000
Message-ID: <454759.patch.b9359c7eee47@nixpkgs.nixlore.dev>
In-Reply-To: <454759@nixpkgs.nixlore.dev>
References: <454759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454759/commits/b9359c7eee4793ca769ce6f6236b446453893d06
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typer/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index c8ee4e01a9ef..e8f4a22ca4fd 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -16,7 +16,6 @@
   shellingham,
 
   # tests
-  coverage,
   pytest-xdist,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
@@ -38,6 +37,13 @@ buildPythonPackage rec {
     hash = "sha256-mMsOEI4FpLkLkpjxjnUdmKdWD65Zx3Z1+L+XsS79k44=";
   };
 
+  postPatch = ''
+    for f in $(find tests -type f -print); do
+      # replace `sys.executable -m coverage run` with `sys.executable`
+      sed -z -i 's/"-m",\n\?\s*"coverage",\n\?\s*"run",//g' "$f"
+    done
+  '';
+
   env.TIANGOLO_BUILD_PACKAGE = package;
 
   build-system = [ pdm-backend ];
@@ -60,7 +66,6 @@ buildPythonPackage rec {
   doCheck = package == "typer"; # tests expect standard dependencies
 
   nativeCheckInputs = [
-    coverage # execs coverage in tests
     pytest-xdist
     pytestCheckHook
     writableTmpDirAsHomeHook
