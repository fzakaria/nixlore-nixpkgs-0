From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] scs: 3.2.11 -> 3.3.0
Date: Mon, 31 Aug 2026 07:01:19 +0000
Message-ID: <558267.patch.9b1b438ad810@nixpkgs.nixlore.dev>
In-Reply-To: <558267@nixpkgs.nixlore.dev>
References: <558267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558267/commits/9b1b438ad810acfe64132b5bee93924984a59bab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cvxgrp/scs/compare/3.2.11...3.3.0

Changelog: https://github.com/cvxgrp/scs/releases/tag/3.3.0
---
 pkgs/by-name/sc/scs/package.nix                | 18 ++++++++----------
 .../development/python-modules/scs/default.nix |  3 ++-
 2 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sc/scs/package.nix b/pkgs/by-name/sc/scs/package.nix
index 3cc3e15d6c8c..c58ca317ace6 100644
--- a/pkgs/by-name/sc/scs/package.nix
+++ b/pkgs/by-name/sc/scs/package.nix
@@ -14,23 +14,21 @@ assert (!blas.isILP64) && (!lapack.isILP64);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scs";
-  version = "3.2.11";
+  version = "3.3.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "cvxgrp";
     repo = "scs";
     tag = finalAttrs.version;
-    hash = "sha256-hF5BxCLscyUmNXIVFIAAjY0GDbcH7WjODC4116aQfIs=";
+    hash = "sha256-5Mq/mi2pW9DHXjhUEjflBeZMjJN+aJZRenVlRlloBcw=";
   };
 
-  # Actually link and add libgfortran to the rpath
-  postPatch = ''
-    substituteInPlace scs.mk \
-      --replace-fail "# -lgfortran" "-lgfortran" \
-      --replace-fail "gcc" "cc"
-  '';
-
-  nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
 
   buildInputs = [
     blas
diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
index 2c11f92e31a1..90c41eaf14fa 100644
--- a/pkgs/development/python-modules/scs/default.nix
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -24,13 +24,14 @@ buildPythonPackage (finalAttrs: {
   pname = "scs";
   inherit (pkgs.scs) version;
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bodono";
     repo = "scs-python";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-ZB1A6613ZgwGsZ97MpK9c1vUfNe+0RkUULtzQxGKd88=";
+    hash = "sha256-k6G336VZPnbYU1GfZrS+f0vEshMKhSJMWcH2dgD0CaY=";
   };
 
   postPatch = ''
