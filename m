From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers: add optional mypy support to makePythonWriter
Date: Tue, 16 Dec 2025 21:35:55 +0000
Message-ID: <471464.patch.eb5ee1401892@nixpkgs.nixlore.dev>
In-Reply-To: <471464@nixpkgs.nixlore.dev>
References: <471464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471464/commits/eb5ee1401892121e9250f5f373423fcfd89def14
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 5b6a2b2640fc..612fef936bb4 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1180,7 +1180,10 @@ rec {
     {
       libraries ? [ ],
       flakeIgnore ? [ ],
+      mypyStrict ? false,
       doCheck ? true,
+      doCheckFlake8 ? doCheck && true,
+      doCheckMypy ? doCheck && true,
       ...
     }@args:
     let
@@ -1192,7 +1195,10 @@ rec {
       (removeAttrs args [
         "libraries"
         "flakeIgnore"
+        "mypyIgnore"
         "doCheck"
+        "doCheckFlake8"
+        "doCheckMypy"
       ])
       // {
         interpreter =
@@ -1203,9 +1209,17 @@ rec {
           else
             (python.withPackages (ps: libraries)).interpreter;
         check = optionalString (python.isPy3k && doCheck) (
-          writeDash "pythoncheck.sh" ''
-            exec ${buildPythonPackages.flake8}/bin/flake8 --show-source ${ignoreAttribute} "$1"
-          ''
+          writeDash "pythoncheck.sh" (
+            optionalString doCheckFlake8 ''
+              ${lib.getExe buildPythonPackages.flake8} --show-source ${ignoreAttribute} "$1"
+            ''
+            + optionalString doCheckMypy ''
+              ${lib.getExe buildPythonPackages.mypy}      \
+                --show-error-context --no-error-summary   \
+                ${optionalString mypyStrict "--strict"} \
+                "$1"
+            ''
+          )
         );
       }
     ) name;
