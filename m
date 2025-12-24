From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.primecountpy: 0.1.1 -> 0.2.1
Date: Wed, 24 Dec 2025 13:25:48 +0000
Message-ID: <473854.patch.8255976c3501@nixpkgs.nixlore.dev>
In-Reply-To: <473854@nixpkgs.nixlore.dev>
References: <473854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473854/commits/8255976c3501260ad6636fbfa68d6ead0c0cbb80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/primecountpy/default.nix    | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/primecountpy/default.nix b/pkgs/development/python-modules/primecountpy/default.nix
index 5c50b43b7352..08b2269fdf02 100644
--- a/pkgs/development/python-modules/primecountpy/default.nix
+++ b/pkgs/development/python-modules/primecountpy/default.nix
@@ -2,8 +2,10 @@
   lib,
   fetchPypi,
   buildPythonPackage,
-  primecount,
+  meson-python,
   cython,
+  pkg-config,
+  primecount,
   cysignals,
 
   # Reverse dependency
@@ -12,18 +14,24 @@
 
 buildPythonPackage rec {
   pname = "primecountpy";
-  version = "0.1.1";
-  format = "setuptools";
+  version = "0.2.1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-yFYYF8C+hu7/xBuXtu9hfXlfcs895Z2SNNHIPX5CQDA=";
+    sha256 = "sha256-iIcGq2XMCJ+5g95GOTYN3ccouqTZh3p62LEW9kVlCzk=";
   };
 
+  build-system = [
+    meson-python
+    cython
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [ primecount ];
 
   propagatedBuildInputs = [
-    cython
     cysignals
   ];
 
