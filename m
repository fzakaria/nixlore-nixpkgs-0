From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgadmin4: pin yarn-berry_4 to 4.9.2
Date: Sun, 26 Apr 2026 15:17:21 +0000
Message-ID: <513717.patch.761c28722163@nixpkgs.nixlore.dev>
In-Reply-To: <513717@nixpkgs.nixlore.dev>
References: <513717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513717/commits/761c2872216363fb436fbaaf0fa27db6e2834c7a
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgadmin4/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index f54e0664e8ca..cc09c716bd65 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -17,6 +17,17 @@ let
   version = "9.14";
   yarnHash = "sha256-j/5qoCrhC7xBPaS6NhZFFQtJ7ThL/wkFXoCtyreLHco=";
 
+  yarnVersion = "4.9.2";
+  yarn-berry = yarn-berry_4.overrideAttrs (old: {
+    version = yarnVersion;
+    src = fetchFromGitHub {
+      owner = "yarnpkg";
+      repo = "berry";
+      tag = "@yarnpkg/cli/${yarnVersion}";
+      hash = "sha256-MZB70hgPiQuHHLibhrGZ11vcvtZsCDkqR1NxSq8bXps=";
+    };
+  });
+
   src = fetchFromGitHub {
     owner = "pgadmin-org";
     repo = "pgadmin4";
@@ -45,7 +56,7 @@ pythonPackages.buildPythonApplication rec {
   inherit pname version src;
   missingHashes = ./missing-hashes.json;
 
-  offlineCache = yarn-berry_4.fetchYarnBerryDeps {
+  offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit missingHashes;
     src = src + "/web";
     hash = yarnHash;
@@ -85,6 +96,7 @@ pythonPackages.buildPythonApplication rec {
   '';
 
   dontYarnBerryInstallDeps = true;
+  yarnBerryCheckVersionHookPackageJson = "web/package.json";
   preBuild = ''
     # Adapted from pkg/pip/build.sh
     echo Creating required directories...
@@ -137,8 +149,9 @@ pythonPackages.buildPythonApplication rec {
     cython
     pip
     sphinx
-    yarn-berry_4
-    yarn-berry_4.yarnBerryConfigHook
+    yarn-berry
+    yarn-berry.yarnBerryConfigHook
+    yarn-berry.yarnBerryCheckVersionHook
     nodejs
   ];
 
