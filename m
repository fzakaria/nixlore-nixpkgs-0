From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nidaqmx: clean-up
Date: Sat, 27 Sep 2025 19:23:13 +0000
Message-ID: <446745.patch.e3e62d997855@nixpkgs.nixlore.dev>
In-Reply-To: <446745@nixpkgs.nixlore.dev>
References: <446745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446745/commits/e3e62d997855b24477a25695519bdcf0ca45db3f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nidaqmx/default.nix        | 37 +++++++------------
 1 file changed, 13 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/nidaqmx/default.nix b/pkgs/development/python-modules/nidaqmx/default.nix
index 8beeb417972f..864a3b98381e 100644
--- a/pkgs/development/python-modules/nidaqmx/default.nix
+++ b/pkgs/development/python-modules/nidaqmx/default.nix
@@ -2,22 +2,21 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  pythonOlder,
-  numpy,
+  click,
   deprecation,
+  distro,
+  fetchFromGitHub,
+  grpcio,
   hightime,
-  tzlocal,
+  numpy,
+  poetry-core,
+  protobuf,
   python-decouple,
-  click,
-  distro,
   requests,
-  sphinx,
   sphinx-rtd-theme,
-  grpcio,
-  protobuf,
+  sphinx,
   toml,
+  tzlocal,
 }:
 
 buildPythonPackage rec {
@@ -32,32 +31,22 @@ buildPythonPackage rec {
     hash = "sha256-uxf+1nmJ+YFS3zGu+0YP4zOdBlSCHPYC8euqZIGwb00=";
   };
 
-  disabled = pythonOlder "3.8";
-
   build-system = [ poetry-core ];
 
-  prePatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
-
-    substituteInPlace pyproject.toml \
-      --replace-fail '["poetry>=1.2"]' '["poetry-core>=1.0.0"]'
-  '';
-
   dependencies = [
-    numpy
+    click
     deprecation
     hightime
-    tzlocal
+    numpy
     python-decouple
-    click
     requests
+    tzlocal
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     distro
   ];
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     docs = [
       sphinx
       sphinx-rtd-theme
