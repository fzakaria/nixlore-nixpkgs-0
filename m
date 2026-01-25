From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.mlx: remove gguf-tools source checkout from buildInputs
Date: Sun, 25 Jan 2026 20:25:24 +0000
Message-ID: <483750.patch.45e266fad1b4@nixpkgs.nixlore.dev>
In-Reply-To: <483750@nixpkgs.nixlore.dev>
References: <483750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483750/commits/45e266fad1b4eccaca5ac42a90b2d88fdbf041c5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gguf-tools` are defined in `let` section to point to a source
checkout, not nixpkgs derivation.

Note: regardless, the tools are not used in runtime. Instead, some files
from the source checkout are statically compiled during the build.
---
 pkgs/development/python-modules/mlx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index 2cddc0359c93..c68c8d78bd68 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -104,7 +104,6 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [
     fmt
-    gguf-tools
     nlohmann_json
     pybind11
   ]
