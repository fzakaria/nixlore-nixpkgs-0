From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.tilelang: preserve and relax the z3-solver dependency
Date: Wed, 28 Oct 2026 08:09:16 +0000
Message-ID: <579961.patch.2699d63608ad@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961/commits/2699d63608ad19282418901e8a2ff07839f65347
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the z3-solver distribution metadata now supplied by Z3.
Keep its runtime dependency, relax its version constraint, and restrict source removal to the build-system requirements.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/python-modules/tilelang/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
index 0f894d39853a..bf0e6eaf6733 100644
--- a/pkgs/development/python-modules/tilelang/default.nix
+++ b/pkgs/development/python-modules/tilelang/default.nix
@@ -56,12 +56,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   };
 
   postPatch =
-    # remove binary only packages from build-system.requires (pythonRelaxDeps
-    # doesn't work)
+    # Nix supplies these build dependencies; keep Z3's runtime dependency.
     ''
-      substituteInPlace pyproject.toml \
-        --replace-fail '"z3-solver' '# "z3-solver' \
-        --replace-fail '"patchelf' '# "patchelf'
+      sed -i '/^\[build-system\]/,/^\[/{ /"z3-solver/d; /"patchelf/d; }' pyproject.toml
     ''
     # don't call git
     + ''
@@ -98,6 +95,8 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     scikit-build-core
   ];
 
+  pythonRelaxDeps = [ "z3-solver" ];
+
   env = {
     NO_GIT_VERSION = true;
     USE_CUDA = if cudaSupport then "ON" else "OFF";
