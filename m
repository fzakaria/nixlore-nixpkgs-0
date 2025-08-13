From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bmaptool: 3.8.0 -> 3.9.0
Date: Wed, 13 Aug 2025 14:07:05 +0000
Message-ID: <433408.patch.9316ea2eeb81@nixpkgs.nixlore.dev>
In-Reply-To: <433408@nixpkgs.nixlore.dev>
References: <433408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433408/commits/9316ea2eeb81143dc730d5fa5c487697f1fce8c1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yoctoproject/bmaptool/compare/v3.8.0...v3.9.0
---
 pkgs/by-name/bm/bmaptool/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bm/bmaptool/package.nix b/pkgs/by-name/bm/bmaptool/package.nix
index dbdb003173d7..ed13ebe1550f 100644
--- a/pkgs/by-name/bm/bmaptool/package.nix
+++ b/pkgs/by-name/bm/bmaptool/package.nix
@@ -6,16 +6,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "bmaptool";
-  version = "3.8.0";
-  format = "setuptools";
+  version = "3.9.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yoctoproject";
     repo = "bmaptool";
     rev = "v${version}";
-    hash = "sha256-YPY3sNuZ/TASNBPH94iqG6AuBRq5KjioKiuxAcu94+I=";
+    hash = "sha256-9KSBv420HJvK5fUg7paFJqA2MCw36BfaeAG4NME/co8=";
   };
 
+  build-system = [
+    python3Packages.hatchling
+  ];
+
   propagatedBuildInputs = with python3Packages; [ six ];
 
   # tests fail only on hydra.
