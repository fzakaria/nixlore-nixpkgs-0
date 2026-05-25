From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bezier: unbreak on Darwin
Date: Mon, 25 May 2026 16:16:08 +0000
Message-ID: <524087.patch.8d2eaa762aff@nixpkgs.nixlore.dev>
In-Reply-To: <524087@nixpkgs.nixlore.dev>
References: <524087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524087/commits/8d2eaa762afff3cb231c90676b2b254475fc84c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bb9a2d4e5a88c7ae233359e67c4b77517e1ec24)
---
 pkgs/development/python-modules/bezier/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bezier/default.nix b/pkgs/development/python-modules/bezier/default.nix
index e7c3990db4cb..9fa66ee44f4f 100644
--- a/pkgs/development/python-modules/bezier/default.nix
+++ b/pkgs/development/python-modules/bezier/default.nix
@@ -50,7 +50,12 @@ buildPythonPackage rec {
         gfortran
       ];
 
-      env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-z,noexecstack";
+      env = {
+        # -fmacro-prefix-map is not a valid option for Fortran.
+        # This is true on all platforms, but the flag only seems to be a problem on Darwin.
+        NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-complain-wrong-lang";
+        NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-z,noexecstack";
+      };
     };
     NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=incompatible-pointer-types"
