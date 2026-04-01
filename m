From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.torchio: 0.21.2 -> 1.0.1
Date: Wed, 01 Apr 2026 04:04:01 +0000
Message-ID: <505544.patch.d6f46e60b01e@nixpkgs.nixlore.dev>
In-Reply-To: <505544@nixpkgs.nixlore.dev>
References: <505544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505544/commits/d6f46e60b01ed28b3f333566b05b21770a61b593
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchio/default.nix        | 34 ++++++++++++-------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/torchio/default.nix b/pkgs/development/python-modules/torchio/default.nix
index 7060b38a1a88..fe56d66701e8 100644
--- a/pkgs/development/python-modules/torchio/default.nix
+++ b/pkgs/development/python-modules/torchio/default.nix
@@ -11,6 +11,7 @@
   deprecated,
   einops,
   humanize,
+  jaxtyping,
   nibabel,
   numpy,
   packaging,
@@ -24,6 +25,7 @@
   # optional dependencies
   colorcet,
   matplotlib,
+  monai,
   pandas,
   ffmpeg-python,
   scikit-learn,
@@ -35,14 +37,14 @@
 
 buildPythonPackage rec {
   pname = "torchio";
-  version = "0.21.2";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TorchIO-project";
     repo = "torchio";
     tag = "v${version}";
-    hash = "sha256-HyhoF3F4EsJCOkWmoQkFqNsx8YbBsUFlQC+AggaXLXI=";
+    hash = "sha256-b6ED3IyQgC0A0dqYiXC0GTf6ZqwE1Ka7ojM7OJu1xfI=";
   };
 
   build-system = [
@@ -53,6 +55,7 @@ buildPythonPackage rec {
     deprecated
     einops
     humanize
+    jaxtyping
     nibabel
     numpy
     packaging
@@ -64,21 +67,28 @@ buildPythonPackage rec {
     typer
   ];
 
-  optional-dependencies = {
-    csv = [ pandas ];
-    plot = [
-      colorcet
-      matplotlib
-    ];
-    video = [ ffmpeg-python ];
-    sklearn = [ scikit-learn ];
-  };
+  optional-dependencies =
+    let
+      extras = {
+        csv = [ pandas ];
+        monai = [ monai ];
+        plot = [
+          colorcet
+          matplotlib
+        ];
+        video = [ ffmpeg-python ];
+        sklearn = [ scikit-learn ];
+      };
+    in
+    extras // { all = lib.concatLists (lib.attrValues extras); };
 
   nativeCheckInputs = [
     matplotlib
     parameterized
     pytestCheckHook
-  ];
+  ]
+  ++ optional-dependencies.monai
+  ++ optional-dependencies.sklearn;
 
   disabledTests = [
     # tries to download models:
