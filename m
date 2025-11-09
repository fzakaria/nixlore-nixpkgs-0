From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radian: 0.6.13 -> 0.6.15
Date: Sun, 09 Nov 2025 01:55:36 +0000
Message-ID: <459936.patch.67d29bde9136@nixpkgs.nixlore.dev>
In-Reply-To: <459936@nixpkgs.nixlore.dev>
References: <459936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459936/commits/67d29bde9136a28d52eefb195a9622e60e47f286
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/randy3k/radian/blob/v0.6.15/CHANGELOG.md
(cherry picked from commit 4beb01a9cb7f3f5c65d0afa950d7a19d31b47118)
---
 .../python-modules/radian/default.nix         | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index 9c3fdb6b52a0..c58a8c3935ba 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -8,20 +8,21 @@
   ptyprocess,
   pythonOlder,
   jedi,
-  git,
+  gitMinimal,
   lineedit,
   prompt-toolkit,
   pygments,
   rchitect,
   R,
   rPackages,
+  writableTmpDirAsHomeHook,
   setuptools,
   setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "radian";
-  version = "0.6.13";
+  version = "0.6.15";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -30,14 +31,9 @@ buildPythonPackage rec {
     owner = "randy3k";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-gz2VczAgVbvISzvY/v0GvZ/Erv6ipZwPU61r6OJ+3Fo=";
+    hash = "sha256-9dpLQ3QRppvwOw4THASfF8kCkIVZmWLALLRwy1LRPiE=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace '"pytest-runner"' ""
-  '';
-
   build-system = [
     setuptools
     setuptools-scm
@@ -64,24 +60,24 @@ buildPythonPackage rec {
     pexpect
     ptyprocess
     jedi
-    git
+    gitMinimal
+    writableTmpDirAsHomeHook
   ];
 
   makeWrapperArgs = [ "--set R_HOME ${R}/lib/R" ];
 
   preCheck = ''
-    export HOME=$TMPDIR
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${R}/lib/R/lib
   '';
 
   pythonImportsCheck = [ "radian" ];
 
-  meta = with lib; {
+  meta = {
     description = "21 century R console";
     mainProgram = "radian";
     homepage = "https://github.com/randy3k/radian";
     changelog = "https://github.com/randy3k/radian/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ savyajha ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ savyajha ];
   };
 }
