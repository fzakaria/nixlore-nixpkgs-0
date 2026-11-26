From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] palp: use package checks
Date: Thu, 26 Nov 2026 14:41:50 +0000
Message-ID: <593665.patch.a4464899985f@nixpkgs.nixlore.dev>
In-Reply-To: <593665@nixpkgs.nixlore.dev>
References: <593665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593665/commits/a4464899985f92bb70eab2c96a5aae11619911e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45f1eef3cc685f375bcd3a93a472dd43539baddf)
---
 pkgs/by-name/pa/palp/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pa/palp/package.nix b/pkgs/by-name/pa/palp/package.nix
index bb79a366f7d9..9f1fd100e7d4 100644
--- a/pkgs/by-name/pa/palp/package.nix
+++ b/pkgs/by-name/pa/palp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  singular,
   dimensions ? 6, # works for <= dimensions dimensions, but is only optimized for that exact value
   allDimensions ? false,
   doSymlink ? true, # symlink the executables to the default location (without dimension postfix)
@@ -41,19 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     "all-dims"
   ];
 
-  # palp has no tests of its own. This test is an adapted sage test that failed
-  # when #28029 was merged.
   doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    ./nef.x -f -N << EOF | grep -q 'np='
-      3 6
-      1  0  0 -1  0  0
-      0  1  0  0 -1  0
-      0  0  1  0  0 -1
-    EOF
-    runHook postCheck
-  '';
+  nativeCheckInputs = [
+    singular
+  ];
 
   preInstall = lib.optionalString (!allDimensions) ''
     for file in poly class cws nef mori; do
