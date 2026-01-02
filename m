From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python3Packages.cupy: pass custom stdenv to buildPythonApplication with an override
Date: Fri, 02 Jan 2026 22:44:54 +0000
Message-ID: <476401.patch.1127e9df030e@nixpkgs.nixlore.dev>
In-Reply-To: <476401@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401/commits/1127e9df030ec2682f5b4ac8bd0f19265aeaf7df
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.
---
 pkgs/development/python-modules/cupy/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 0eb635c06a15..3af28161ba4e 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -49,13 +49,11 @@ let
       outpaths ++ lib.concatMap (outpath: lib.map (output: outpath.${output}) outpath.outputs) outpaths;
   };
 in
-buildPythonPackage rec {
+buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } rec {
   pname = "cupy";
   version = "13.6.0";
   pyproject = true;
 
-  stdenv = cudaPackages.backendStdenv;
-
   src = fetchFromGitHub {
     owner = "cupy";
     repo = "cupy";
