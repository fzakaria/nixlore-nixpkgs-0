From: "Guillaume Racicot" <dev@gracicot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vcpkg: disable wrapper tests on unwrapped package
Date: Tue, 05 Aug 2025 03:25:00 +0000
Message-ID: <431078.patch.f867d886794c@nixpkgs.nixlore.dev>
In-Reply-To: <431078@nixpkgs.nixlore.dev>
References: <431078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431078/commits/f867d886794c06cf7af2ad3d2885297c5df49ab7
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg-tool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index 38e414cca1fc..8c6a014844a7 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -176,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm555 "$vcpkgWrapperPath" "$out/bin/vcpkg"
   '';
 
-  passthru.tests = {
+  passthru.tests = lib.optionalAttrs doWrap {
     testWrapper = runCommand "vcpkg-tool-test-wrapper" { buildInputs = [ finalAttrs.finalPackage ]; } ''
       export NIX_VCPKG_DEBUG_PRINT_ENVVARS=true
       export VCPKG_ROOT=.
