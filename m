From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] python3Packages.extractcode-7z: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:39 +0000
Message-ID: <511832.patch.171d2f3fa6e1@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/171d2f3fa6e19962244de4f910540b7ed09881af
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/extractcode/7z.nix | 11 +++--------
 pkgs/top-level/python-packages.nix                 |  2 +-
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
index e9e92e0564c8..6d1b99bc335e 100644
--- a/pkgs/development/python-modules/extractcode/7z.nix
+++ b/pkgs/development/python-modules/extractcode/7z.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   buildPythonPackage,
   plugincode,
-  p7zip,
+  _7zz,
 }:
 
 buildPythonPackage rec {
@@ -23,13 +23,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ plugincode ];
 
   preBuild = ''
-    pushd src/extractcode_7z/bin
-
-    rm 7z 7z.so
-    ln -s ${p7zip}/bin/7z 7z
-    ln -s ${lib.getLib p7zip}/lib/p7zip/7z.so 7z.so
-
-    popd
+    rm src/extractcode_7z/bin/7z{,.so}
+    ln -s ${_7zz}/bin/7zz src/extractcode_7z/bin/7z
   '';
 
   # no tests
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 067fbf6bdaad..028125ed95c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5251,7 +5251,7 @@ self: super: with self; {
   extractcode = callPackage ../development/python-modules/extractcode { };
 
   extractcode-7z = callPackage ../development/python-modules/extractcode/7z.nix {
-    inherit (pkgs) p7zip;
+    inherit (pkgs) _7zz;
   };
 
   extractcode-libarchive = callPackage ../development/python-modules/extractcode/libarchive.nix {
