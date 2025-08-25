From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyssim: drop obsolete patch
Date: Mon, 25 Aug 2025 04:04:04 +0000
Message-ID: <436668.patch.d4c8961f72ec@nixpkgs.nixlore.dev>
In-Reply-To: <436668@nixpkgs.nixlore.dev>
References: <436668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436668/commits/d4c8961f72ec70a67e285b0dbccc3567cd52d61b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyssim/default.nix         | 25 ++++++-------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pyssim/default.nix b/pkgs/development/python-modules/pyssim/default.nix
index 6c08c68b5278..52eaafa2349f 100644
--- a/pkgs/development/python-modules/pyssim/default.nix
+++ b/pkgs/development/python-modules/pyssim/default.nix
@@ -6,7 +6,6 @@
   scipy,
   pillow,
   pywavelets,
-  fetchpatch,
   setuptools,
 }:
 
@@ -15,6 +14,14 @@ buildPythonPackage rec {
   version = "0.7.1";
   pyproject = true;
 
+  # PyPI tarball doesn't contain test images so let's use GitHub
+  src = fetchFromGitHub {
+    owner = "jterrace";
+    repo = "pyssim";
+    tag = "v${version}";
+    hash = "sha256-6393EATaXg12pYXPaHty+8LepUM6kgtZ0zSjZ1Izytg=";
+  };
+
   build-system = [
     setuptools
   ];
@@ -26,22 +33,6 @@ buildPythonPackage rec {
     pywavelets
   ];
 
-  # PyPI tarball doesn't contain test images so let's use GitHub
-  src = fetchFromGitHub {
-    owner = "jterrace";
-    repo = "pyssim";
-    tag = "v${version}";
-    sha256 = "sha256-6393EATaXg12pYXPaHty+8LepUM6kgtZ0zSjZ1Izytg=";
-  };
-
-  patches = [
-    # "Use PyWavelets for continuous wavelet transform"; signal.cwt was removed and broke the build
-    (fetchpatch {
-      url = "https://github.com/jterrace/pyssim/commit/64a58687f261eb397e9c22609b5d48497ef02762.patch?full_index=1";
-      hash = "sha256-u6okuWZgGcYlf/SW0QLrAv0IYuJi7D8RHHEr8DeXKcw=";
-    })
-  ];
-
   # Tests are copied from .github/workflows/python-package.yml
   checkPhase = ''
     runHook preCheck
