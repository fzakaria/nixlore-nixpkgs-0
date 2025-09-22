From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pystring: 1.1.3 -> 1.1.4-unstable-2025-06-23
Date: Mon, 22 Sep 2025 20:40:05 +0000
Message-ID: <445327.patch.ce7e308c1a42@nixpkgs.nixlore.dev>
In-Reply-To: <445327@nixpkgs.nixlore.dev>
References: <445327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445327/commits/ce7e308c1a42640b90cfc8f909e80c3637f9f272
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guilhem Saurel <guilhem.saurel@laas.fr>
---
 pkgs/by-name/py/pystring/package.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/py/pystring/package.nix b/pkgs/by-name/py/pystring/package.nix
index 3e885d78d1c6..ee818255062f 100644
--- a/pkgs/by-name/py/pystring/package.nix
+++ b/pkgs/by-name/py/pystring/package.nix
@@ -2,29 +2,20 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pystring";
-  version = "1.1.3";
+  version = "1.1.4-unstable-2025-06-23";
 
   src = fetchFromGitHub {
     owner = "imageworks";
     repo = "pystring";
-    rev = "v${version}";
-    sha256 = "1w31pjiyshqgk6zd6m3ab3xfgb0ribi77r6fwrry2aw8w1adjknf";
+    rev = "02ef1186d6b77bc35f385bd4db2da75b4736adb7";
+    hash = "sha256-M0/nDxeRo8NBQ3/SvBc0i5O4ImIP/A8ry/jA27dLybg=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "pystring-cmake-configuration.patch";
-      url = "https://github.com/imageworks/pystring/commit/4f653fc35421129eae8a2c424901ca7170059370.patch";
-      sha256 = "1hynzz76ff4vvmi6kwixsmjswkpyj6s4vv05d7nw0zscj4cdp8k3";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   doCheck = true;
