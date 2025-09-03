From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.torchio: 0.20.21 -> 0.20.22
Date: Wed, 03 Sep 2025 21:20:53 +0000
Message-ID: <439981.patch.5a4671226135@nixpkgs.nixlore.dev>
In-Reply-To: <439981@nixpkgs.nixlore.dev>
References: <439981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439981/commits/5a4671226135b94f86c99126de58f8a45b77d5dc
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchio/default.nix        | 24 +++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/torchio/default.nix b/pkgs/development/python-modules/torchio/default.nix
index a5c3ad52f795..941bd288dfe0 100644
--- a/pkgs/development/python-modules/torchio/default.nix
+++ b/pkgs/development/python-modules/torchio/default.nix
@@ -10,7 +10,7 @@
   # dependencies
   deprecated,
   einops,
-  matplotlib,
+  humanize,
   nibabel,
   numpy,
   packaging,
@@ -21,22 +21,28 @@
   tqdm,
   typer,
 
+  # optional dependencies
+  colorcet,
+  matplotlib,
+  pandas,
+  ffmpeg-python,
+  scikit-learn,
+
   # tests
-  humanize,
   parameterized,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "torchio";
-  version = "0.20.21";
+  version = "0.20.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TorchIO-project";
     repo = "torchio";
     tag = "v${version}";
-    hash = "sha256-l2KQLZDxsP8Bjk/vPG2YbU+8Z6/lOvNvy9NYKTdW+cY=";
+    hash = "sha256-LP0hlle8BCoZrJWs5aX/xvI+EPHdOGBARoKwQRqswQc=";
   };
 
   build-system = [
@@ -58,6 +64,16 @@ buildPythonPackage rec {
     typer
   ];
 
+  optional-dependencies = {
+    csv = [ pandas ];
+    plot = [
+      colorcet
+      matplotlib
+    ];
+    video = [ ffmpeg-python ];
+    sklearn = [ scikit-learn ];
+  };
+
   nativeCheckInputs = [
     matplotlib
     parameterized
