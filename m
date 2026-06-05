From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.babelgladeextractor: modernize
Date: Fri, 05 Jun 2026 18:04:24 +0000
Message-ID: <528518.patch.f3db7685d76f@nixpkgs.nixlore.dev>
In-Reply-To: <528518@nixpkgs.nixlore.dev>
References: <528518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528518/commits/f3db7685d76f45db91af52ffd0aecfcbe573fcb2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/babelgladeextractor/default.nix  | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/babelgladeextractor/default.nix b/pkgs/development/python-modules/babelgladeextractor/default.nix
index c3297256ce19..81c9f15f3920 100644
--- a/pkgs/development/python-modules/babelgladeextractor/default.nix
+++ b/pkgs/development/python-modules/babelgladeextractor/default.nix
@@ -7,17 +7,20 @@
   babel,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "babelgladeextractor";
   version = "0.7.0";
   pyproject = true;
+
+  __structuredAttrs = true;
+
   disabled = (!isPy3k); # uses python3 specific file io in setup.py
 
   src = fetchPypi {
     pname = "BabelGladeExtractor";
-    inherit version;
+    inherit (finalAttrs) version;
     extension = "tar.bz2";
-    sha256 = "160p4wi2ss69g141c2z59azvrhn7ymy5m9h9d65qrcabigi0by5w";
+    hash = "sha256-vPgF4otLsYyLaQmmWnz1x8K8v0rlCxZIeMloLSInF5g=";
   };
 
   build-system = [ setuptools ];
@@ -27,10 +30,12 @@ buildPythonPackage rec {
   # SyntaxError: Non-ASCII character '\xc3' in file /build/BabelGladeExtractor-0.6.3/babelglade/tests/test_translate.py on line 20, but no encoding declared; see http://python.org/dev/peps/pep-0263/ for details
   doCheck = isPy3k;
 
+  pythonImportsCheck = [ "babelglade" ];
+
   meta = {
     homepage = "https://github.com/gnome-keysign/babel-glade";
     description = "Babel Glade XML files translatable strings extractor";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
