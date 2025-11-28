From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.wxpython: fix references to libraries
Date: Fri, 28 Nov 2025 13:09:09 +0000
Message-ID: <465935.patch.a9ae2724a903@nixpkgs.nixlore.dev>
In-Reply-To: <465935@nixpkgs.nixlore.dev>
References: <465935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465935/commits/a9ae2724a903cff3123089090148a0bd8f1c5c15
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This corrects the following issues:
+ libpangocairo was referencing the library in an incorrect package output
+ the substitution for libcairo was not having the desired effect
+ the used library extensions were not correct on all platforms
---
 .../python-modules/wxpython/4.2-ctypes.patch       | 14 +++++++++++---
 pkgs/development/python-modules/wxpython/4.2.nix   |  6 +++---
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/wxpython/4.2-ctypes.patch b/pkgs/development/python-modules/wxpython/4.2-ctypes.patch
index 17fd8a9a8490..1f07fb004d1a 100644
--- a/pkgs/development/python-modules/wxpython/4.2-ctypes.patch
+++ b/pkgs/development/python-modules/wxpython/4.2-ctypes.patch
@@ -1,8 +1,17 @@
 diff --git a/wx/lib/wxcairo/wx_pycairo.py b/wx/lib/wxcairo/wx_pycairo.py
-index 7cfe3071..24d1120f 100644
+index 19a28dd131f659cd596de280bc52f3f7fb1acb5f..dc6bea6afb36e4197fac990877b7112ade84d6f4 100644
 --- a/wx/lib/wxcairo/wx_pycairo.py
 +++ b/wx/lib/wxcairo/wx_pycairo.py
-@@ -197,7 +197,12 @@ def _findCairoLib():
+@@ -25,7 +25,7 @@ import ctypes.util
+ #----------------------------------------------------------------------------
+ 
+ # A reference to the cairo shared lib via ctypes.CDLL
+-cairoLib = None
++cairoLib = ctypes.CDLL("@libcairo@")
+ 
+ # A reference to the pycairo C API structure
+ pycairoAPI = None
+@@ -196,7 +196,11 @@ def _findCairoLib():
  
  # For other DLLs we'll just use a dictionary to track them, as there
  # probably isn't any need to use them outside of this module.
@@ -10,7 +19,6 @@ index 7cfe3071..24d1120f 100644
 +_dlls = {
 +    "gdk": ctypes.CDLL("@libgdk@"),
 +    "pangocairo": ctypes.CDLL("@libpangocairo@"),
-+    "cairoLib": ctypes.CDLL("@libcairo@"),
 +    "appsvc": ctypes.CDLL(None),
 +}
  
diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index a4bd7a8af2f1..6346fefa0014 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -53,9 +53,9 @@ buildPythonPackage rec {
 
   patches = [
     (replaceVars ./4.2-ctypes.patch {
-      libgdk = "${gtk3.out}/lib/libgdk-3.so";
-      libpangocairo = "${pango}/lib/libpangocairo-1.0.so";
-      libcairo = "${cairo}/lib/libcairo.so";
+      libgdk = "${lib.getLib gtk3}/lib/libgdk-3${stdenv.hostPlatform.extensions.sharedLibrary}";
+      libpangocairo = "${lib.getLib pango}/lib/libpangocairo-1.0${stdenv.hostPlatform.extensions.sharedLibrary}";
+      libcairo = "${lib.getLib cairo}/lib/libcairo${stdenv.hostPlatform.extensions.sharedLibrary}";
     })
     ./0001-add-missing-bool-c.patch # Add missing bool.c from old source
   ];
