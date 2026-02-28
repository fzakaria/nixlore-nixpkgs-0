From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pixel-font-knife: fix build
Date: Sat, 28 Feb 2026 23:12:52 +0000
Message-ID: <495342.patch.ead37fcf6020@nixpkgs.nixlore.dev>
In-Reply-To: <495342@nixpkgs.nixlore.dev>
References: <495342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495342/commits/ead37fcf6020d9731c61114218b032b8c50e59dc
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchPyPi -> fetchFromGithub, hatchling -> uv-build
---
 .../python-modules/pixel-font-knife/default.nix   | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pixel-font-knife/default.nix b/pkgs/development/python-modules/pixel-font-knife/default.nix
index 6559128b8f88..73ba66f0738c 100644
--- a/pkgs/development/python-modules/pixel-font-knife/default.nix
+++ b/pkgs/development/python-modules/pixel-font-knife/default.nix
@@ -1,11 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pythonOlder,
   pytestCheckHook,
   nix-update-script,
-  hatchling,
+  uv-build,
   pypng,
   unidata-blocks,
   pyyaml,
@@ -18,13 +18,14 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.12";
 
-  src = fetchPypi {
-    pname = "pixel_font_knife";
-    inherit version;
-    hash = "sha256-QTwrxXn5uAp44D/rgbZiCaFP+rDU4H4LGw75n2hQJGs=";
+  src = fetchFromGitHub {
+    owner = "TakWolf";
+    repo = "pixel-font-knife";
+    tag = version;
+    hash = "sha256-f4jaLEPXl8oo1olWBeymMn5a8Tyl07h1TW4pZ5OItZU=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [ uv-build ];
 
   dependencies = [
     pypng
