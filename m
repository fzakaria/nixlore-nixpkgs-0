From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radian: 0.6.13 -> 0.6.15
Date: Sat, 18 Oct 2025 05:39:06 +0000
Message-ID: <453126.patch.4beb01a9cb7f@nixpkgs.nixlore.dev>
In-Reply-To: <453126@nixpkgs.nixlore.dev>
References: <453126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453126/commits/4beb01a9cb7f3f5c65d0afa950d7a19d31b47118
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/randy3k/radian/blob/v0.6.15/CHANGELOG.md
---
 pkgs/by-name/ra/radian/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ra/radian/package.nix b/pkgs/by-name/ra/radian/package.nix
index 07b1bc68d156..ede83464621c 100644
--- a/pkgs/by-name/ra/radian/package.nix
+++ b/pkgs/by-name/ra/radian/package.nix
@@ -2,28 +2,24 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  git,
+  gitMinimal,
   R,
   rPackages,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "radian";
-  version = "0.6.13";
+  version = "0.6.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = "radian";
     tag = "v${version}";
-    hash = "sha256-gz2VczAgVbvISzvY/v0GvZ/Erv6ipZwPU61r6OJ+3Fo=";
+    hash = "sha256-9dpLQ3QRppvwOw4THASfF8kCkIVZmWLALLRwy1LRPiE=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace '"pytest-runner"' ""
-  '';
-
   build-system = with python3Packages; [
     setuptools
     setuptools-scm
@@ -53,23 +49,25 @@ python3Packages.buildPythonApplication rec {
       ptyprocess
       jedi
     ])
-    ++ [ git ];
+    ++ [
+      gitMinimal
+      writableTmpDirAsHomeHook
+    ];
 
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
