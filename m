From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] nengo-gui: migrate to pyproject
Date: Sun, 06 Dec 2026 17:28:49 +0000
Message-ID: <598381.patch.15ce9896ca05@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/15ce9896ca056c59b2c4b4583c6f0a12bfd4fb9d
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nengo-gui/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
index 1ed89089828c..466ceee7e438 100644
--- a/pkgs/by-name/ne/nengo-gui/package.nix
+++ b/pkgs/by-name/ne/nengo-gui/package.nix
@@ -7,7 +7,7 @@
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "nengo-gui";
   version = "0.4.9";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nengo";
@@ -16,6 +16,8 @@ python3Packages.buildPythonPackage (finalAttrs: {
     sha256 = "sha256-aBi4roe9pqPmpbW5zrbDoIvyH5mTKgIzL2O5j1+VBMY=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   propagatedBuildInputs = with python3Packages; [ nengo ];
 
   # checks req missing:
