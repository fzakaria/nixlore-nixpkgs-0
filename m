From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.dask-glm: provide a temporary director for CUDA tests
Date: Sun, 20 Sep 2026 21:01:24 +0000
Message-ID: <565343.patch.196734efa7fd@nixpkgs.nixlore.dev>
In-Reply-To: <565343@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343/commits/196734efa7fd09a70e705d0d9c575430bad23325
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-glm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
index 5023411d498d..114d8d1f1ebe 100644
--- a/pkgs/development/python-modules/dask-glm/default.nix
+++ b/pkgs/development/python-modules/dask-glm/default.nix
@@ -57,6 +57,11 @@ buildPythonPackage rec {
   ]
   ++ dask.optional-dependencies.array;
 
+  # Tests want write access to the sandbox, faiil with access to .homeless-shelter otherwise
+  preCheck = ''
+    export CUPY_CACHE_DIR=$(mktemp -d)
+  '';
+
   nativeCheckInputs = [
     cupy
     pytest-xdist
