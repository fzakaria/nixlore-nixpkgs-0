From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolfinx: disable kahip on darwin
Date: Wed, 25 Nov 2026 14:35:14 +0000
Message-ID: <593100.patch.2a9ce079fb47@nixpkgs.nixlore.dev>
In-Reply-To: <593100@nixpkgs.nixlore.dev>
References: <593100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593100/commits/2a9ce079fb47621be8f2d7044983152e11a5d520
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/do/dolfinx/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index 402f9b7aa820..1dc2d796367a 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -14,6 +14,9 @@
   python3Packages,
   catch2_3,
   withParmetis ? false,
+  # On darwin, kaffpa binds to the copy exported by libparhip_interface,
+  # which traps in the KaHIP configure check
+  withKahip ? !stdenv.hostPlatform.isDarwin,
 }:
 let
   dolfinxPackages = petsc.petscPackages.overrideScope (
@@ -41,9 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    dolfinxPackages.kahip
     dolfinxPackages.scotch
   ]
+  ++ lib.optional withKahip dolfinxPackages.kahip
   ++ lib.optional withParmetis dolfinxPackages.parmetis;
 
   propagatedBuildInputs = [
@@ -66,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "DOLFIN_ENABLE_PARMETIS" withParmetis)
     (lib.cmakeBool "DOLFINX_ENABLE_SCOTCH" true)
     (lib.cmakeBool "DOLFINX_ENABLE_SLEPC" true)
-    (lib.cmakeBool "DOLFINX_ENABLE_KAHIP" true)
+    (lib.cmakeBool "DOLFINX_ENABLE_KAHIP" withKahip)
     (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
