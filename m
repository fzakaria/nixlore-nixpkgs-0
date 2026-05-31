From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alectryon: 1.4.0 -> 2.0.0
Date: Sun, 31 May 2026 23:07:59 +0000
Message-ID: <526535.patch.2f7bf9cf02e5@nixpkgs.nixlore.dev>
In-Reply-To: <526535@nixpkgs.nixlore.dev>
References: <526535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526535/commits/2f7bf9cf02e518b0af88c1e7da1aa3b7f29fe31f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alectryon/default.nix          | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/alectryon/default.nix b/pkgs/development/python-modules/alectryon/default.nix
index 035a272b3be1..44666d12935d 100644
--- a/pkgs/development/python-modules/alectryon/default.nix
+++ b/pkgs/development/python-modules/alectryon/default.nix
@@ -6,27 +6,34 @@
   dominate,
   beautifulsoup4,
   docutils,
+  myst-parser,
+  setuptools,
   sphinx,
 }:
 
 buildPythonPackage rec {
   pname = "alectryon";
-  version = "1.4.0";
-  format = "setuptools";
+  version = "2.0.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "00cxzfifvgcf3d3s8lsj1yxcwyf3a1964p86fj7b42q8pa0b4r3i";
+    sha256 = "sha256-ouuCwipCQKSlH8NpF5QZd4jx4mEYooyIcnRhtDRWOnU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     pygments
     dominate
     beautifulsoup4
     docutils
+    myst-parser
     sphinx
   ];
 
+  pythonImportsCheck = [ "alectryon" ];
+
   doCheck = false;
 
   meta = {
