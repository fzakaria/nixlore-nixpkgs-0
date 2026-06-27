From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.xstatic-asciinema-player: modernize
Date: Sat, 27 Jun 2026 12:25:35 +0000
Message-ID: <536019.patch.c8b4c4ff0e63@nixpkgs.nixlore.dev>
In-Reply-To: <536019@nixpkgs.nixlore.dev>
References: <536019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536019/commits/c8b4c4ff0e63dd8cfe448e0426bf3ef6e53fd78f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xstatic-asciinema-player/default.nix               | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
index 6e75a387f2b1..595c898b9b92 100644
--- a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
+++ b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
@@ -5,14 +5,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xstatic-asciinema-player";
   version = "2.6.1.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "XStatic-asciinema-player";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-yA6WC067St82Dm6StaCKdWrRBhmNemswetIO8iodfcw=";
   };
 
@@ -21,10 +23,12 @@ buildPythonPackage rec {
   # no tests implemented
   doCheck = false;
 
+  pythonImportsCheck = [ "xstatic.pkg.asciinema_player" ];
+
   meta = {
     homepage = "https://github.com/python-xstatic/asciinema-player";
     description = "Asciinema-player packaged for python";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aither64 ];
   };
-}
+})
