From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] napari: 0.6.4 -> 0.6.6
Date: Fri, 12 Sep 2025 18:10:17 +0000
Message-ID: <442433.patch.d2fe76107e1b@nixpkgs.nixlore.dev>
In-Reply-To: <442433@nixpkgs.nixlore.dev>
References: <442433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442433/commits/d2fe76107e1bad2c7035bee78e427a854d607414
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/napari/napari/releases/tag/v0.6.6
---
 pkgs/development/python-modules/napari/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index 05867d8c3b7f..df51ce3b3603 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -45,16 +45,18 @@
 
 mkDerivationWith buildPythonPackage rec {
   pname = "napari";
-  version = "0.6.4";
+  version = "0.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "napari";
     tag = "v${version}";
-    hash = "sha256-SmFDIj170CWRuQ/rQX+Nc3cME4GCItNGkxIPPWIn7AA=";
+    hash = "sha256-F0l6GWyZ6n4HNZW7XyUk4ZBPQfrAW4DWixCaRHViDPI=";
   };
 
+  pythonRelaxDeps = [ "app-model" ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "scikit-image[data]>=0.19.1" "scikit-image"
