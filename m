From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.pystemmer: 3.0.0 -> 3.1.0
Date: Sat, 06 Jun 2026 22:05:17 +0000
Message-ID: <528957.patch.2de0c3412b2a@nixpkgs.nixlore.dev>
In-Reply-To: <528957@nixpkgs.nixlore.dev>
References: <528957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528957/commits/2de0c3412b2a0fbc27f7aba8d40878224efd6ad5
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pystemmer/default.nix      | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystemmer/default.nix b/pkgs/development/python-modules/pystemmer/default.nix
index 3d1c69c7e349..9628e6fc3af0 100644
--- a/pkgs/development/python-modules/pystemmer/default.nix
+++ b/pkgs/development/python-modules/pystemmer/default.nix
@@ -2,6 +2,7 @@
   lib,
   python,
   fetchFromGitHub,
+  fetchpatch2,
   buildPythonPackage,
   cython,
   setuptools,
@@ -10,16 +11,30 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pystemmer";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowballstem";
     repo = "pystemmer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c3ucbneUo5UBfdrd5Ktl4HriVusvWBEA1brrgahEQ9A=";
+    hash = "sha256-GPPl6ioB9sB2y8G2hYfu2ksR+D9xNJjK6glMADLnr7M=";
   };
 
+  patches = [
+    # These 2 patches should be removed on the next version bump after 3.1.0
+    (fetchpatch2 {
+      name = "libstemmer-3.1-algorithms.patch";
+      url = "https://github.com/snowballstem/pystemmer/commit/301c074791708ab2c479808b410480c34183cd9a.patch?full_index=1";
+      hash = "sha256-830nep2gjlVuVaepsHIkzL/U4fejwK0jH+WujLrOfUs=";
+    })
+    (fetchpatch2 {
+      name = "dont-hard-code-algorithms-doctest.patch";
+      url = "https://github.com/snowballstem/pystemmer/commit/77ee7b34fdcd61c78146ae4c6e536a63755db0e6.patch?full_index=1";
+      hash = "sha256-eEfNFpD6T+prokVnpAOx4rABCPS5YXdbG3xKdJzb48M=";
+    })
+  ];
+
   build-system = [
     cython
     setuptools
