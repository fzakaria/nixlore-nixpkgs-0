From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow: 11.3.0 -> 12.0.0
Date: Thu, 16 Oct 2025 21:28:57 +0000
Message-ID: <452742.patch.922c5f556e01@nixpkgs.nixlore.dev>
In-Reply-To: <452742@nixpkgs.nixlore.dev>
References: <452742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452742/commits/922c5f556e0134ee609e04463dbae3a2e31abc54
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pillow.readthedocs.io/en/stable/releasenotes/12.0.0.html
---
 pkgs/development/python-modules/pillow/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 153192fb6dbf..a2cfc6de6be0 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -8,6 +8,7 @@
   # build-system
   setuptools,
   pkg-config,
+  pybind11,
 
   # native dependencies
   freetype,
@@ -43,17 +44,20 @@
 
 buildPythonPackage rec {
   pname = "pillow";
-  version = "11.3.0";
+  version = "12.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-pillow";
     repo = "pillow";
     tag = version;
-    hash = "sha256-VOOIxzTyERI85CvA2oIutybiivU14kIko8ysXpmwUN8=";
+    hash = "sha256-58mjwHErEZPkkGBVZznkkMQN5Zo4ZBBiXnhqVp1F81g=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    pybind11
+  ];
 
   nativeBuildInputs = [ pkg-config ];
 
