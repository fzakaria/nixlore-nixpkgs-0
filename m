From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] or-tools: fix python installation
Date: Fri, 23 Jan 2026 19:29:33 +0000
Message-ID: <483150.patch.fdf6dbde9f23@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150/commits/fdf6dbde9f23488cb75d9ce235cbaa828289441a
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- python: add --no-index, and --no-build-isolation to pip install
  to prevent network access and environment isolation in the sandbox.

- python: Disable 3.14.

This fixes the build for downstream consumers like openroad/librelane
which were failing due to sandbox violations during the python install phase.

This also disables Python 3.14 which is only supported in or-tools 9.15
and pybind11 3.0.0.
---
 pkgs/by-name/or/or-tools/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index c2f7071a90fe..eb334bcd0b4d 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -232,7 +232,12 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     cmake . -DBUILD_EXAMPLES=OFF -DBUILD_PYTHON=OFF -DBUILD_SAMPLES=OFF
     cmake --install .
-    pip install --prefix="$python" python/
+
+    # Install the Python bindings.
+    # --no-build-isolation: Required because Nix provides build tools (setuptools/wheel)
+    #   locally; without this, pip tries to download them from the internet.
+    # --no-index: Prevents pip from searching PyPI for packages.
+    pip install --no-index --no-build-isolation --prefix="$python" python/
   '';
 
   outputs = [
@@ -249,5 +254,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "fzn-cp-sat";
     maintainers = with lib.maintainers; [ andersk ];
     platforms = with lib.platforms; linux ++ darwin;
+
+    # Only version 9.15 adds support for Python 3.14: https://github.com/google/or-tools/releases/tag/v9.15
+    # Also this package is tied to pybind 2.13.6, and only 3.0.0 supports Python 3.14: https://github.com/pybind/pybind11/releases/tag/v3.0.0
+    # Also, nix review fails to build python314Packages.ortools
+    broken = python3.pythonAtLeast "3.14";
   };
 })
