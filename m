From: "dmadisetti" <dmadisetti@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msgspec: 0.19.0 -> 0.20.0
Date: Fri, 12 Dec 2025 20:36:58 +0000
Message-ID: <470239.patch.38120f002536@nixpkgs.nixlore.dev>
In-Reply-To: <470239@nixpkgs.nixlore.dev>
References: <470239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470239/commits/38120f00253612cc6e11771ac0debac59aef447a
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msgspec/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 8749bcbc9cde..ead0e711557d 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -13,7 +13,7 @@
   pyright,
   pytest,
   pyyaml,
-  setuptools,
+  setuptools-scm,
   sphinx,
   sphinx-copybutton,
   sphinx-design,
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "msgspec";
-  version = "0.19.0";
+  version = "0.20.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -32,14 +32,10 @@ buildPythonPackage rec {
     owner = "jcrist";
     repo = "msgspec";
     tag = version;
-    # Note that this hash changes after some time after release because they
-    # use `$Format:%d$` in msgspec/_version.py, and GitHub produces different
-    # tarballs depending on whether tagged commit is the last commit, see
-    # https://github.com/NixOS/nixpkgs/issues/84312
-    hash = "sha256-CajdPNAkssriY/sie5gR+4k31b3Wd7WzqcsFmrlSoPY=";
+    hash = "sha256-DWDmnSuo12oXl9NVfNhIOtWrQeJ9DMmHxOyHY33Datk=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools-scm ];
 
   optional-dependencies = {
     dev = [
