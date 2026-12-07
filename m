From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aemet-opendata: 0.6.4 -> 0.6.5
Date: Mon, 07 Dec 2026 06:07:02 +0000
Message-ID: <598621.patch.3d132c7310ab@nixpkgs.nixlore.dev>
In-Reply-To: <598621@nixpkgs.nixlore.dev>
References: <598621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598621/commits/3d132c7310ab7752f95259d2390f0e31049ba332
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/AEMET-OpenData/compare/0.6.4...0.6.5

Changelog: https://github.com/Noltari/AEMET-OpenData/releases/tag/0.6.5
---
 pkgs/development/python-modules/aemet-opendata/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aemet-opendata/default.nix b/pkgs/development/python-modules/aemet-opendata/default.nix
index 2ef3e4997a97..ce13eaf8c487 100644
--- a/pkgs/development/python-modules/aemet-opendata/default.nix
+++ b/pkgs/development/python-modules/aemet-opendata/default.nix
@@ -4,19 +4,22 @@
   buildPythonPackage,
   fetchFromGitHub,
   geopy,
+  pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aemet-opendata";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
+  disabled = pythonOlder "3.14";
+
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "AEMET-OpenData";
     tag = version;
-    hash = "sha256-xxpB5JFPkTwd7dxba9pXRvcont/i3wXBdJh5NfLnZTM=";
+    hash = "sha256-zLrvPoMPq6wYGzVPWn+z8FPMg+37cDWzY42U+XQC7O0=";
   };
 
   build-system = [ setuptools ];
