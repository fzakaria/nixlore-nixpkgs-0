From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.human-readable: modernize
Date: Sun, 26 Apr 2026 13:40:42 +0000
Message-ID: <513698.patch.1d657eb9a93b@nixpkgs.nixlore.dev>
In-Reply-To: <513698@nixpkgs.nixlore.dev>
References: <513698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513698/commits/1d657eb9a93b840499e6dc2e744ea5d9c507bef7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/human-readable/default.nix       | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/human-readable/default.nix b/pkgs/development/python-modules/human-readable/default.nix
index 279f6807d98e..faa76071c3f1 100644
--- a/pkgs/development/python-modules/human-readable/default.nix
+++ b/pkgs/development/python-modules/human-readable/default.nix
@@ -6,27 +6,28 @@
   hatch-vcs,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "human-readable";
   version = "2.0.3";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "human_readable";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-P4Ef1W7oZpVyyy7J+FK1PuBwB0jlPDaVcx/9mrT8Uks=";
   };
 
-  pyproject = true;
-
-  nativeBuildInputs = [
+  build-system = [
     hatchling
     hatch-vcs
   ];
 
+  pythonImportsCheck = [ "human_readable" ];
+
   meta = {
     description = "Library to make data intended for machines, readable to humans";
     homepage = "https://github.com/staticdev/human-readable";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mkg20001 ];
   };
-}
+})
