From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fetchPypi: stop inheriting format from the main package
Date: Tue, 06 Jan 2026 23:44:00 +0000
Message-ID: <477595.patch.c184bc4561f0@nixpkgs.nixlore.dev>
In-Reply-To: <477595@nixpkgs.nixlore.dev>
References: <477595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477595/commits/c184bc4561f0587d64569d8c2b20407aabd17623
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `format` of `buildPythonPackage` has differed from `fetchPypi`.

Decouple to facilitate `finalAttrs` migration.
---
 pkgs/by-name/cm/cmake-format/package.nix                       | 3 ++-
 pkgs/by-name/hp/hpp2plantuml/package.nix                       | 3 ++-
 pkgs/by-name/so/sourcery/package.nix                           | 3 ++-
 pkgs/development/python-modules/array-record/default.nix       | 3 ++-
 pkgs/development/python-modules/fontawesomefree/default.nix    | 3 ++-
 pkgs/development/python-modules/gviz-api/default.nix           | 3 ++-
 pkgs/development/python-modules/ipympl/default.nix             | 3 ++-
 pkgs/development/python-modules/paddle2onnx/default.nix        | 3 ++-
 pkgs/development/python-modules/panel/default.nix              | 3 ++-
 .../development/python-modules/pydata-sphinx-theme/default.nix | 3 ++-
 pkgs/development/python-modules/pyttsx3/default.nix            | 3 ++-
 pkgs/development/python-modules/ray/default.nix                | 3 ++-
 pkgs/development/python-modules/requests-download/default.nix  | 3 ++-
 pkgs/development/python-modules/sphinx-book-theme/default.nix  | 3 ++-
 .../python-modules/tensorboard-data-server/default.nix         | 3 ++-
 pkgs/development/python-modules/tensorboard/default.nix        | 3 ++-
 pkgs/development/python-modules/tensorflow-estimator/bin.nix   | 3 ++-
 pkgs/servers/home-assistant/frontend.nix                       | 3 ++-
 18 files changed, 36 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cm/cmake-format/package.nix b/pkgs/by-name/cm/cmake-format/package.nix
index 3070e55bc021..62fca21a1617 100644
--- a/pkgs/by-name/cm/cmake-format/package.nix
+++ b/pkgs/by-name/cm/cmake-format/package.nix
@@ -11,7 +11,8 @@ python3Packages.buildPythonApplication rec {
   format = "wheel";
 
   src = fetchPypi {
-    inherit version format;
+    inherit version;
+    format = "wheel";
     pname = "cmakelang";
     sha256 = "0kmggnfbv6bba75l3zfzqwk0swi90brjka307m2kcz2w35kr8jvn";
   };
diff --git a/pkgs/by-name/hp/hpp2plantuml/package.nix b/pkgs/by-name/hp/hpp2plantuml/package.nix
index 853d938ac68c..cfa75e3ee4e7 100644
--- a/pkgs/by-name/hp/hpp2plantuml/package.nix
+++ b/pkgs/by-name/hp/hpp2plantuml/package.nix
@@ -10,7 +10,8 @@ python3Packages.buildPythonApplication rec {
   format = "wheel";
 
   src = fetchPypi {
-    inherit pname version format;
+    inherit pname version;
+    format = "wheel";
     hash = "sha256-9FggDDOxWr4z1DBbvYLyvgs3CCguFjq3I4E9ULwL0+Q=";
   };
 
diff --git a/pkgs/by-name/so/sourcery/package.nix b/pkgs/by-name/so/sourcery/package.nix
index 5594087a5c2c..45348e09a4af 100644
--- a/pkgs/by-name/so/sourcery/package.nix
+++ b/pkgs/by-name/so/sourcery/package.nix
@@ -28,7 +28,8 @@ python3Packages.buildPythonApplication rec {
   format = "wheel";
 
   src = fetchPypi {
-    inherit pname version format;
+    inherit pname version;
+    format = "wheel";
     inherit (platformInfo) platform hash;
   };
 
diff --git a/pkgs/development/python-modules/array-record/default.nix b/pkgs/development/python-modules/array-record/default.nix
index f4d804ab8731..ff4d552842b2 100644
--- a/pkgs/development/python-modules/array-record/default.nix
+++ b/pkgs/development/python-modules/array-record/default.nix
@@ -21,7 +21,8 @@ buildPythonPackage rec {
       pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
     in
     fetchPypi {
-      inherit version format;
+      inherit version;
+      format = "wheel";
       pname = "array_record";
       dist = pyShortVersion;
       python = pyShortVersion;
diff --git a/pkgs/development/python-modules/fontawesomefree/default.nix b/pkgs/development/python-modules/fontawesomefree/default.nix
index 5faebbf181a3..97b26b9244c3 100644
--- a/pkgs/development/python-modules/fontawesomefree/default.nix
+++ b/pkgs/development/python-modules/fontawesomefree/default.nix
@@ -11,7 +11,8 @@ buildPythonPackage rec {
 
   # they only provide a wheel
   src = fetchPypi {
-    inherit pname version format;
+    inherit pname version;
+    format = "wheel";
     dist = "py3";
     python = "py3";
     hash = "sha256-WZtXRDHJvZLtX8BU0QRaB8QjNdo2wXiE8rk0dV7vkIk=";
diff --git a/pkgs/development/python-modules/gviz-api/default.nix b/pkgs/development/python-modules/gviz-api/default.nix
index 47fdc10c23a8..6b14a04aa65b 100644
--- a/pkgs/development/python-modules/gviz-api/default.nix
+++ b/pkgs/development/python-modules/gviz-api/default.nix
@@ -11,7 +11,8 @@ buildPythonPackage rec {
   format = "wheel";
 
   src = fetchPypi {
-    inherit pname version format;
+    inherit pname version;
+    format = "wheel";
     sha256 = "a05055fed8c279f34f4b496eace7648c7fe9c1b06851e8a36e748541f1adbb05";
   };
 
diff --git a/pkgs/development/python-modules/ipympl/default.nix b/pkgs/development/python-modules/ipympl/default.nix
index 58b313c4a752..3966079067a5 100644
--- a/pkgs/development/python-modules/ipympl/default.nix
+++ b/pkgs/development/python-modules/ipympl/default.nix
@@ -20,7 +20,8 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
-    inherit pname version format;
+    inherit pname version;
+    format = "wheel";
     hash = "sha256-NpjufqoLBHp2A1F9eqG3GzIRil9RdUyrRexdmU9nII8=";
     dist = "py3";
     python = "py3";
diff --git a/pkgs/development/python-modules/paddle2onnx/default.nix b/pkgs/development/python-modules/paddle2onnx/default.nix
index bf6dae50e388..7dd80a466912 100644
--- a/pkgs/development/python-modules/paddle2onnx/default.nix
+++ b/pkgs/development/python-modules/paddle2onnx/default.nix
@@ -14,7 +14,8 @@ let
   format = "wheel";
   pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
   src = fetchPypi {
-    inherit pname version format;
+    inherit pname version;
+    format = "wheel";
     dist = pyShortVersion;
     python = pyShortVersion;
     abi = pyShortVersion;
diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index 51480f98b010..755ae203d8f2 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -24,7 +24,8 @@ buildPythonPackage rec {
   # artifacts using npm, the bundling invoked in setup.py
   # tries to fetch even more artifacts
   src = fetchPypi {
-    inherit pname version format;
+    inherit pname version;
+    format = "wheel";
     hash = "sha256-HDtKM11W1aoM9dbhw2hKKX4kpiz5k0XF6euFUoN7l8M=";
     dist = "py3";
     python = "py3";
diff --git a/pkgs/development/python-modules/pydata-sphinx-theme/default.nix b/pkgs/development/python-modules/pydata-sphinx-theme/default.nix
index 55ef311bd4e3..1fa37c079658 100644
--- a/pkgs/development/python-modules/pydata-sphinx-theme/default.nix
+++ b/pkgs/development/python-modules/pydata-sphinx-theme/default.nix
@@ -20,7 +20,8 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    inherit version format;
+    inherit version;
+    format = "wheel";
     dist = "py3";
     python = "py3";
     pname = "pydata_sphinx_theme";
diff --git a/pkgs/development/python-modules/pyttsx3/default.nix b/pkgs/development/python-modules/pyttsx3/default.nix
index 7c0d205b7f1c..eb58ac98e57a 100644
--- a/pkgs/development/python-modules/pyttsx3/default.nix
+++ b/pkgs/development/python-modules/pyttsx3/default.nix
@@ -10,7 +10,8 @@ buildPythonPackage rec {
   format = "wheel";
 
   src = fetchPypi {
-    inherit pname version format;
+    inherit pname version;
+    format = "wheel";
     sha256 = "sha256-/z5P91bCTXK58/LzBODtqv0PWK2w5vS5DZMEQM2osgc=";
     dist = "py3";
     python = "py3";
diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index a99b72d0b395..247015bd3269 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -114,7 +114,8 @@ buildPythonPackage rec {
       };
     in
     fetchPypi {
-      inherit pname version format;
+      inherit pname version;
+      format = "wheel";
       dist = pyShortVersion;
       python = pyShortVersion;
       abi = pyShortVersion;
diff --git a/pkgs/development/python-modules/requests-download/default.nix b/pkgs/development/python-modules/requests-download/default.nix
index 63390f71e1fd..e6f52acfd6ab 100644
--- a/pkgs/development/python-modules/requests-download/default.nix
+++ b/pkgs/development/python-modules/requests-download/default.nix
@@ -18,7 +18,8 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     pname = "requests_download";
-    inherit version format;
+    inherit version;
+    format = "wheel";
     sha256 = "1ballx1hljpdpyvqzqn79m0dc21z2smrnxk2ylb6dbpg5crrskcr";
   };
 
diff --git a/pkgs/development/python-modules/sphinx-book-theme/default.nix b/pkgs/development/python-modules/sphinx-book-theme/default.nix
index db9619909119..6067f922d2c4 100644
--- a/pkgs/development/python-modules/sphinx-book-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-book-theme/default.nix
@@ -17,7 +17,8 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
-    inherit version format;
+    inherit version;
+    format = "wheel";
     dist = "py3";
     python = "py3";
     pname = "sphinx_book_theme";
diff --git a/pkgs/development/python-modules/tensorboard-data-server/default.nix b/pkgs/development/python-modules/tensorboard-data-server/default.nix
index 629fdb75766f..8c4a37bc75b4 100644
--- a/pkgs/development/python-modules/tensorboard-data-server/default.nix
+++ b/pkgs/development/python-modules/tensorboard-data-server/default.nix
@@ -13,7 +13,8 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     pname = "tensorboard_data_server";
-    inherit version format;
+    inherit version;
+    format = "wheel";
     dist = "py3";
     python = "py3";
     hash = "sha256-fgYQ0gWIlYiYODbsBdwJjoD5e357v/fplOu3j1eNDds=";
diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
index 3c4d65d2bf83..106a5753fc98 100644
--- a/pkgs/development/python-modules/tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorboard/default.nix
@@ -27,7 +27,8 @@ buildPythonPackage rec {
   # tensorflow/tensorboard is built from a downloaded wheel, because
   # https://github.com/tensorflow/tensorboard/issues/719 blocks buildBazelPackage.
   src = fetchPypi {
-    inherit pname version format;
+    inherit pname version;
+    format = "wheel";
     dist = "py3";
     python = "py3";
     hash = "sha256-ncn5eMuEwHI6z5o0XZbBhPApPRjxZruNWe4Jjmz6q6Y=";
diff --git a/pkgs/development/python-modules/tensorflow-estimator/bin.nix b/pkgs/development/python-modules/tensorflow-estimator/bin.nix
index b9ee6496a692..68b760131346 100644
--- a/pkgs/development/python-modules/tensorflow-estimator/bin.nix
+++ b/pkgs/development/python-modules/tensorflow-estimator/bin.nix
@@ -14,7 +14,8 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     pname = "tensorflow_estimator";
-    inherit version format;
+    inherit version;
+    format = "wheel";
     hash = "sha256-rt8h7sf7LckRUPyRoc4SvETbtyJ4oItY55/4fJ4o8VM=";
   };
 
diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index ccc058636994..5ebdae5c71e0 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -12,7 +12,8 @@ buildPythonPackage rec {
   format = "wheel";
 
   src = fetchPypi {
-    inherit version format;
+    inherit version;
+    format = "wheel";
     pname = "home_assistant_frontend";
     dist = "py3";
     python = "py3";
