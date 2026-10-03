From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp: fix build with cython 3.3.0
Date: Sat, 03 Oct 2026 21:16:45 +0000
Message-ID: <569967.patch.a2e39bb321f5@nixpkgs.nixlore.dev>
In-Reply-To: <569967@nixpkgs.nixlore.dev>
References: <569967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569967/commits/a2e39bb321f5dfc5fd84586b0595419df34414c8
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index d94a6bd4688c..b0b73909706c 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   isPyPy,
   pythonOlder,
 
@@ -58,6 +59,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-n8LH34N9V2Smqc23q/49gqRbP0U1glJAYiyPEGFtEmM=";
   };
 
+  patches = [
+    # https://github.com/aio-libs/aiohttp/issues/13520
+    (fetchpatch2 {
+      name = "cython-3.3.0-compat.patch";
+      url = "https://github.com/aio-libs/aiohttp/commit/fdebfa2b81c7f85c6dccddcbf4ab45d311970b03.patch?full_index=1";
+      hash = "sha256-feKp/utDEuFUqTjQOtpRgNKD9xq/CtcgLfsKGO5P2EQ=";
+    })
+  ];
+
   postPatch = ''
     rm -r vendor
     patchShebangs tools
