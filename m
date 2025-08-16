From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python313Packages.emojis: update ordering
Date: Sat, 16 Aug 2025 11:10:10 +0000
Message-ID: <434200.patch.e38efb391714@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/e38efb39171474be19987d59acea999c770abf82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emojis/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
index 7b65487579dd..6044c6e2979b 100644
--- a/pkgs/development/python-modules/emojis/default.nix
+++ b/pkgs/development/python-modules/emojis/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.7.0";
   pyproject = true;
 
-  build-system = [ setuptools ];
-
   src = fetchFromGitHub {
     owner = "alexandrevicenzi";
     repo = "emojis";
@@ -21,9 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-rr/BM39U1j8EL8b/YojclI4h0NnOCdoMlecR/1f9ISg=";
   };
 
-  nativeBuildInputs = [
-    pkgs.pandoc
-  ];
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ pkgs.pandoc ];
 
   preBuild = ''
     make pandoc
