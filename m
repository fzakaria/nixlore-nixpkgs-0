From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.distrax: fetch upstream patches to fix jax 0.7.0 compatibility
Date: Tue, 22 Jul 2025 22:49:25 +0000
Message-ID: <427588.patch.352643aea12c@nixpkgs.nixlore.dev>
In-Reply-To: <427588@nixpkgs.nixlore.dev>
References: <427588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427588/commits/352643aea12c2866862b06a134f2924da4c4a1e8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/distrax/default.nix        | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index 014167bf2aea..e7b6257d141d 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
+  fetchpatch2,
   chex,
   jaxlib,
   numpy,
@@ -26,13 +26,28 @@ buildPythonPackage rec {
 
   patches = [
     # TODO: remove at the next release (already on master)
-    (fetchpatch {
+    (fetchpatch2 {
       name = "fix-jax-0.6.0-compat";
       url = "https://github.com/google-deepmind/distrax/commit/c02708ac46518fac00ab2945311e0f2ee32c672c.patch";
       hash = "sha256-hFNXKoA1b5I6dzhwTRXp/SnkHv89GI6tYwlnBBHwG78=";
     })
+    # https://github.com/google-deepmind/distrax/pull/289
+    (fetchpatch2 {
+      name = "fix-jax-0.7.0-compat";
+      url = "https://github.com/google-deepmind/distrax/commit/7fc5bd7efff4a7144d175199159f115c3e68a3cf.patch";
+      hash = "sha256-TiD72YIb6ajpaCO1yOGl/+JCuaikQ879Zcpaf2wzMq4=";
+    })
   ];
 
+  # TODO: remove at the next release (already on master)
+  # https://github.com/google-deepmind/distrax/pull/293
+  postPatch = ''
+    substituteInPlace distrax/_src/utils/transformations.py \
+      --replace-fail \
+        "jax.experimental.pjit.pjit_p" \
+        "jex.core.primitives.jit_p"
+  '';
+
   dependencies = [
     chex
     jaxlib
