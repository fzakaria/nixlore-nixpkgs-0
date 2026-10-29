From: "Tom Hinton" <tom.hinton@cse.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add CMAKE_INSTALL_RPATH to cmakeFlags
Date: Thu, 29 Oct 2026 11:55:01 +0000
Message-ID: <580483.patch.1b8afd5e3f1e@nixpkgs.nixlore.dev>
In-Reply-To: <580483@nixpkgs.nixlore.dev>
References: <580483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580483/commits/1b8afd5e3f1ecaa4b603aeaa6f0b1ea2c833443a
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this the binaries don't have libmetis on the rpath and won't run.
---
 pkgs/by-name/me/metis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
index 22f1e51e273d..21f4fd26eec6 100644
--- a/pkgs/by-name/me/metis/package.nix
+++ b/pkgs/by-name/me/metis/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "OPENMP" true)
     (lib.cmakeBool "SHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" "${placeholder "out"}/lib")
   ];
 
   meta = {
