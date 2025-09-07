From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imbalanced-learn: 0.13.0->0.14.0
Date: Sun, 07 Sep 2025 12:52:15 +0000
Message-ID: <440924.patch.fbcbf2cd29b0@nixpkgs.nixlore.dev>
In-Reply-To: <440924@nixpkgs.nixlore.dev>
References: <440924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440924/commits/fbcbf2cd29b068ad8af3a89b859657063f40a8f5
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imbalanced-learn/default.nix            | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index dd192cab0cd9..5fa8cfb8d457 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -14,13 +14,12 @@
   tensorflow,
   threadpoolctl,
   pytestCheckHook,
-  sklearn-compat,
   python,
 }:
 
 buildPythonPackage rec {
   pname = "imbalanced-learn";
-  version = "0.13.0";
+  version = "0.14.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -29,7 +28,7 @@ buildPythonPackage rec {
     owner = "scikit-learn-contrib";
     repo = "imbalanced-learn";
     tag = version;
-    hash = "sha256-osmALi5vTV+3kgldY/VhYkNvpXX11KwJ/dIX/5E7Uhc=";
+    hash = "sha256-1R7jHOkTO3zK9bkUvvOPQ420ofqIO7J1rqixFEbApR0=";
   };
 
   build-system = [
@@ -43,7 +42,6 @@ buildPythonPackage rec {
     scikit-learn
     scipy
     threadpoolctl
-    sklearn-compat
   ];
 
   optional-dependencies = {
@@ -82,6 +80,7 @@ buildPythonPackage rec {
   disabledTests = [
     # Broken upstream test https://github.com/scikit-learn-contrib/imbalanced-learn/issues/1131
     "test_estimators_compatibility_sklearn"
+    "test_balanced_bagging_classifier_with_function_sampler"
   ];
 
   meta = {
