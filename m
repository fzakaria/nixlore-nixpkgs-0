From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.mlx: remove pybind11 from buildInputs
Date: Sun, 25 Jan 2026 20:25:25 +0000
Message-ID: <483750.patch.1f1f66c30b29@nixpkgs.nixlore.dev>
In-Reply-To: <483750@nixpkgs.nixlore.dev>
References: <483750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483750/commits/1f1f66c30b29510f7e8091b6a59c31f3d56e03ae
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was used to generate bindings before (meaning, it should
have probably belonged to nativeBuildInputs). But it's no longer used
since https://github.com/ml-explore/mlx/pull/839 (included with v0.8.0).
---
 pkgs/development/python-modules/mlx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index c68c8d78bd68..600d5dd6a5cf 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -15,7 +15,6 @@
   apple-sdk,
   fmt,
   nlohmann_json,
-  pybind11,
   # linux-only
   openblas,
 
@@ -105,7 +104,6 @@ buildPythonPackage (finalAttrs: {
   buildInputs = [
     fmt
     nlohmann_json
-    pybind11
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     openblas
