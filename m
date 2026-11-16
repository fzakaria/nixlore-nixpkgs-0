From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frobby: 0.9.9 -> 0.10.0
Date: Mon, 16 Nov 2026 12:33:08 +0000
Message-ID: <588990.patch.e1c54969382d@nixpkgs.nixlore.dev>
In-Reply-To: <588990@nixpkgs.nixlore.dev>
References: <588990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588990/commits/e1c54969382d446bd20414478ab79815b120f7b9
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frobby/package.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
index f570548aa4fa..8c8eab483b83 100644
--- a/pkgs/by-name/fr/frobby/package.nix
+++ b/pkgs/by-name/fr/frobby/package.nix
@@ -1,22 +1,26 @@
 {
   lib,
   stdenv,
+  autoreconfHook,
   fetchFromGitHub,
   fixDarwinDylibNames,
   gmp,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "frobby";
-  version = "0.9.9";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "Macaulay2";
     repo = "frobby";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LndLfORnypLqFgNMPEJ8jc2Fa2xWWgYS9rZ7gGFbwwo=";
+    hash = "sha256-JBBG3KxDOb10swzeHpk7Cb7wofz7x/Z/zhFObtEuvzo=";
   };
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+  nativeBuildInputs = [
+    autoreconfHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
   ];
 
@@ -30,16 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  makeFlags = [
-    "MODE=shared"
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  buildFlags = [
-    "all"
-    "library"
-  ];
-
   preCheck = ''
     patchShebangs --build ./test
   '';
