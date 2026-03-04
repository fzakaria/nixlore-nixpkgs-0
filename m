From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logstalgia: 1.1.4 -> 1.1.5
Date: Wed, 04 Mar 2026 14:42:12 +0000
Message-ID: <496576.patch.d428cb42a94c@nixpkgs.nixlore.dev>
In-Reply-To: <496576@nixpkgs.nixlore.dev>
References: <496576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496576/commits/d428cb42a94c61c935169d9186436c3a171086d3
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release includes the previously-unreleased fix for boost 1.89,
which was recently patched by @iedame in #494897
---
 pkgs/by-name/lo/logstalgia/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/lo/logstalgia/package.nix b/pkgs/by-name/lo/logstalgia/package.nix
index fae6ef8971b9..0a0280bb0cdb 100644
--- a/pkgs/by-name/lo/logstalgia/package.nix
+++ b/pkgs/by-name/lo/logstalgia/package.nix
@@ -21,20 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "logstalgia";
-  version = "1.1.4";
+  version = "1.1.5";
 
   src = fetchurl {
     url = "https://github.com/acaudwell/Logstalgia/releases/download/logstalgia-${finalAttrs.version}/logstalgia-${finalAttrs.version}.tar.gz";
-    hash = "sha256-wEnv9AXpJANSIu2ya8xse18AoIkmq9t7Rn4kSSQnkKk=";
+    hash = "sha256-Aok26fZjyHfWlprSXxRce0IHl+mj4BxsGEgV7YMJ9IE=";
   };
 
-  postPatch = ''
-    # Fix build with boost 1.89
-    rm m4/ax_boost_system.m4
-    substituteInPlace configure.ac \
-      --replace-fail "AX_BOOST_SYSTEM" ""
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -57,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-boost-system=boost_system"
     "--with-boost-filesystem=boost_filesystem"
   ];
 
