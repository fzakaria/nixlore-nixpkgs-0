From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quick-lint-js: fix build with CMake 4
Date: Wed, 08 Oct 2025 20:29:23 +0000
Message-ID: <450061.patch.5e5d21e3860d@nixpkgs.nixlore.dev>
In-Reply-To: <450061@nixpkgs.nixlore.dev>
References: <450061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450061/commits/5e5d21e3860d0155fa81837af9957a8804c8b331
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://github.com/quick-lint/quick-lint-js/commit/adc7db66a434f7d0ec6a1ab17679c6f57e079566>
<https://github.com/NixOS/nixpkgs/issues/445447>
---
 pkgs/by-name/qu/quick-lint-js/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quick-lint-js/package.nix b/pkgs/by-name/qu/quick-lint-js/package.nix
index b413e9d7e2ba..cafc5c83f78b 100644
--- a/pkgs/by-name/qu/quick-lint-js/package.nix
+++ b/pkgs/by-name/qu/quick-lint-js/package.nix
@@ -2,6 +2,7 @@
   buildPackages,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   ninja,
   stdenv,
@@ -19,9 +20,17 @@ let
     hash = "sha256-L2LCRm1Fsg+xRdPc8YmgxDnuXJo92nxs862ewzObZ3I=";
   };
 
+  patches = [
+    # Patch the vendored googletest to build with CMake >=3.5
+    (fetchpatch {
+      url = "https://github.com/quick-lint/quick-lint-js/commit/adc7db66a434f7d0ec6a1ab17679c6f57e079566.patch";
+      hash = "sha256-2uswkHyqJB7X4NT9nMfn/u2/po5xeDDwN6nTMIH8JGU=";
+    })
+  ];
+
   quick-lint-js-build-tools = buildPackages.stdenv.mkDerivation {
     pname = "quick-lint-js-build-tools";
-    inherit version src;
+    inherit version src patches;
 
     nativeBuildInputs = [
       cmake
@@ -45,7 +54,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "quick-lint-js";
-  inherit version src;
+  inherit version src patches;
 
   nativeBuildInputs = [
     cmake
