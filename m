From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.monai: 1.5.0 -> 1.5.1
Date: Wed, 10 Dec 2025 17:44:26 +0000
Message-ID: <469663.patch.834c30f4691e@nixpkgs.nixlore.dev>
In-Reply-To: <469663@nixpkgs.nixlore.dev>
References: <469663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469663/commits/834c30f4691e41a08399337e95cc2fbb6d3ab0ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add postFetch to mitigate versioneer and git-archive modifying the source, invalidating its checksum

(cherry picked from commit 55fc31bdd8fb58148593fe67e3db2a87f26ac6fd)
---
 .../python-modules/monai/default.nix          | 24 +++++++------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
index 2b46ecb02d93..9cdc1eb8b733 100644
--- a/pkgs/development/python-modules/monai/default.nix
+++ b/pkgs/development/python-modules/monai/default.nix
@@ -13,24 +13,20 @@
 
 buildPythonPackage rec {
   pname = "monai";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "Project-MONAI";
     repo = "MONAI";
     tag = version;
-    hash = "sha256-SUZSWChO0oQlLblPwmCg2zt2Jp5QnpM1CXWnMiOiLhw=";
-    # note: upstream consistently seems to modify the tag shortly after release,
-    # so best to wait a few days before updating
+    hash = "sha256-GhyUOp/iLpuKKQAwQsA6D7IiW8ym8QTC4OmRxEKydVA=";
+    # fix source non-reproducibility due to versioneer + git-archive, as with Numba, Pytensor etc. derivations:
+    postFetch = ''
+      sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${src.tag})"/' $out/monai/_version.py
+    '';
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail 'torch>=2.4.1, <2.7.0' 'torch'
-  '';
-
   preBuild = ''
     export MAX_JOBS=$NIX_BUILD_CORES;
   '';
@@ -48,8 +44,6 @@ buildPythonPackage rec {
     torch
   ];
 
-  pythonRelaxDeps = [ "torch" ];
-
   env.BUILD_MONAI = 1;
 
   doCheck = false; # takes too long; tries to download data
@@ -70,11 +64,11 @@ buildPythonPackage rec {
     "monai.visualize"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Pytorch framework (based on Ignite) for deep learning in medical imaging";
     homepage = "https://github.com/Project-MONAI/MONAI";
     changelog = "https://github.com/Project-MONAI/MONAI/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.bcdarwin ];
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.bcdarwin ];
   };
 }
