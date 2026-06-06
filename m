From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.basiciw: modernize
Date: Sat, 06 Jun 2026 08:10:55 +0000
Message-ID: <528702.patch.e1d51552ce58@nixpkgs.nixlore.dev>
In-Reply-To: <528702@nixpkgs.nixlore.dev>
References: <528702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528702/commits/e1d51552ce58f327982b112846b9774aaad62d7b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/basiciw/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/basiciw/default.nix b/pkgs/development/python-modules/basiciw/default.nix
index 7e67d1f38362..38c4f313ef31 100644
--- a/pkgs/development/python-modules/basiciw/default.nix
+++ b/pkgs/development/python-modules/basiciw/default.nix
@@ -8,16 +8,18 @@
   isPyPy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "basiciw";
   version = "0.2.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   disabled = isPyPy;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "1ajmflvvlkflrcmqmkrx0zaira84z8kv4ssb2jprfwvjh8vfkysb";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-S/vpNoJyc5evFEtrsif6BKkc1Qc9z4ory9RNujd1Vao=";
   };
 
   build-system = [ setuptools ];
@@ -25,10 +27,12 @@ buildPythonPackage rec {
   buildInputs = [ gcc ];
   dependencies = [ wirelesstools ];
 
+  pythonImportsCheck = [ "basiciw" ];
+
   meta = {
     description = "Get info about wireless interfaces using libiw";
     homepage = "https://github.com/enkore/basiciw";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2;
   };
-}
+})
