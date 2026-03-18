From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: Declare runtime dependencies
Date: Wed, 18 Mar 2026 07:36:05 +0000
Message-ID: <500949.patch.38f2cae4490c@nixpkgs.nixlore.dev>
In-Reply-To: <500949@nixpkgs.nixlore.dev>
References: <500949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500949/commits/38f2cae4490ccc5af6e4019b1479e7971c787e27
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`prek` assumes that `git` is on the `PATH`.

`prek` will attempt to download `uv` if it's not on the `PATH`, but the
downloaded executable is not compatible with NixOS. `prek` also assumes
`python` is on the `PATH` when dealing with Python-based hooks. Because
of this I've bundled those under a `withPythonSupport` flag. This flag
defaults to `false` for compatibility with the original code, and to
keep the package the minimal size by default.

Closes <https://github.com/j178/prek/issues/1707>.
---
 pkgs/by-name/pr/prek/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index e4481ea776a4..f99fdcbc2a68 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -9,8 +9,14 @@
   python312,
   versionCheckHook,
   nix-update-script,
+  withPythonSupport ? false,
 }:
-
+let
+  pythonRuntimeDeps = [
+    python312
+    uv
+  ];
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
   version = "0.3.6";
@@ -30,9 +36,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     git
-    python312
-    uv
-  ];
+  ]
+  ++ pythonRuntimeDeps;
+
+  propagatedBuildInputs = [
+    git
+  ]
+  ++ lib.optionals withPythonSupport pythonRuntimeDeps;
 
   # many tests just do not work, as they require network access
   # best to disable all, as the upstream already tests everything
