From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] osqp: pass version
Date: Thu, 07 Aug 2025 08:05:47 +0000
Message-ID: <431680.patch.3eb299d3f95e@nixpkgs.nixlore.dev>
In-Reply-To: <431680@nixpkgs.nixlore.dev>
References: <431680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431680/commits/3eb299d3f95ecb37b7e8ee1740198059bd05c319
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream use a funny
```cmake
set(OSQP_VERSION
    "0.0.0"
    CACHE STRING "The version number of OSQP")
```
---
 pkgs/by-name/os/osqp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/os/osqp/package.nix b/pkgs/by-name/os/osqp/package.nix
index a3da73c31ddf..d2d718aa5295 100644
--- a/pkgs/by-name/os/osqp/package.nix
+++ b/pkgs/by-name/os/osqp/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   propagatedBuildInputs = [ qdldl ];
+  cmakeFlags = [ (lib.cmakeFeature "OSQP_VERSION" finalAttrs.version) ];
 
   meta = {
     description = "Quadratic programming solver using operator splitting";
