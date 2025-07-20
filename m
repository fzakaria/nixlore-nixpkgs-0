From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nengo-gui: 0.4.9 -> 0.6.0, use pyproject = true
Date: Sun, 20 Jul 2025 10:11:37 +0000
Message-ID: <426873.patch.5b064be653ff@nixpkgs.nixlore.dev>
In-Reply-To: <426873@nixpkgs.nixlore.dev>
References: <426873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426873/commits/5b064be653ff8627c2172854e1b8d5b73b3bab5c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nengo-gui/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
index 21ced9321462..a013b9f01209 100644
--- a/pkgs/by-name/ne/nengo-gui/package.nix
+++ b/pkgs/by-name/ne/nengo-gui/package.nix
@@ -6,20 +6,21 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "nengo-gui";
-  version = "0.4.9";
-  format = "setuptools";
+  version = "0.6.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nengo";
     repo = "nengo-gui";
     tag = "v${version}";
-    sha256 = "sha256-aBi4roe9pqPmpbW5zrbDoIvyH5mTKgIzL2O5j1+VBMY=";
+    hash = "sha256-nm5rHXKTzVxrhEJ/ajEFC7yMzYicn+5ubeB2fHhoLys=";
   };
 
-  propagatedBuildInputs = with python3Packages; [ nengo ];
+  build-system = with python3Packages; [ setuptools ];
 
-  # checks req missing:
-  #   pyimgur
+  dependencies = with python3Packages; [ nengo ];
+
+  # selenium based tests don't seem to be working
   doCheck = false;
 
   meta = with lib; {
