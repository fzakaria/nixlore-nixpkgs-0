From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alibuild: 1.17.42 -> 1.17.44, fix build
Date: Thu, 10 Sep 2026 12:13:18 +0000
Message-ID: <561897.patch.d2a867e955b5@nixpkgs.nixlore.dev>
In-Reply-To: <561897@nixpkgs.nixlore.dev>
References: <561897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561897/commits/d2a867e955b510c1fd4bd69b1cc289a1b0bd0b1c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alibuild/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/al/alibuild/package.nix b/pkgs/by-name/al/alibuild/package.nix
index d7e9cd495d4a..7070c316cd11 100644
--- a/pkgs/by-name/al/alibuild/package.nix
+++ b/pkgs/by-name/al/alibuild/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "alibuild";
-  version = "1.17.42";
+  version = "1.17.44";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-QFNyb6lmTGOaAj4qyDo/mTW7J6LHfALnjo+b0WTllDQ=";
+    hash = "sha256-hLFbxJVOWp1j8pV2v3h7UBZ691EONGb5HNIDrizyq6E=";
   };
 
   build-system = with python3Packages; [
@@ -19,8 +19,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools-scm
   ];
 
-  nativeBuildInputs = with python3Packages; [ pip ];
-
   dependencies = with python3Packages; [
     requests
     pyyaml
@@ -29,9 +27,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     distro
   ];
 
-  pythonRelaxDeps = [ "boto3" ];
-
-  doCheck = false;
+  postPatch = ''
+    # strip setuptools_scm upper bound limit
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools_scm[toml]>=6.2,<10" "setuptools_scm[toml]>=6.2"
+    substituteInPlace setup.py \
+      --replace-fail "setuptools_scm>=6.2,<10" "setuptools_scm>=6.2"
+  '';
 
   meta = {
     homepage = "https://alisw.github.io/alibuild/";
