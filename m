From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.flax: 0.12.7 -> 0.12.8
Date: Thu, 30 Jul 2026 12:23:53 +0000
Message-ID: <547383.patch.6cfb8fb44845@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383/commits/6cfb8fb448457a691dfce30a57a1ad1b6026eda2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/flax/compare/v0.12.7...v0.12.8

Changelog: https://github.com/google/flax/releases/tag/v0.12.8
---
 pkgs/development/python-modules/flax/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 9f653e05715b..51fdcbf27b9e 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -35,7 +35,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flax";
-  version = "0.12.7";
+  version = "0.12.8";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -43,17 +43,9 @@ buildPythonPackage (finalAttrs: {
     owner = "google";
     repo = "flax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a78KiTsCCARWZvbxz9QKdUKnjkDJGXcPVVJu5rU4m/U=";
+    hash = "sha256-0I5RwA1ORlWtSawOZhgsZMBQSOusyxD0WnIoPgZdxZw=";
   };
 
-  # DeprecationWarning: `with mesh:` context manager has been deprecated. Please use `with jax.set_mesh(mesh):` instead.
-  postPatch = ''
-    substituteInPlace tests/nnx/transforms_test.py \
-      --replace-fail \
-        "with mesh:" \
-        "with jax.set_mesh(mesh):"
-  '';
-
   build-system = [
     setuptools
     setuptools-scm
