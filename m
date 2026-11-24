From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidcheck: enable strictDeps, enable structuredAttrs
Date: Tue, 24 Nov 2026 13:31:15 +0000
Message-ID: <592572.patch.46d2a906f021@nixpkgs.nixlore.dev>
In-Reply-To: <592572@nixpkgs.nixlore.dev>
References: <592572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592572/commits/46d2a906f021fe2bfa86850bf15498814e115e04
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidcheck/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ra/rapidcheck/package.nix b/pkgs/by-name/ra/rapidcheck/package.nix
index f2076b35af41..8c2d3afc06f6 100644
--- a/pkgs/by-name/ra/rapidcheck/package.nix
+++ b/pkgs/by-name/ra/rapidcheck/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "RC_INSTALL_ALL_EXTRAS" true)
@@ -35,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "C++ framework for property based testing inspired by QuickCheck";
     inherit (finalAttrs.src.meta) homepage;
