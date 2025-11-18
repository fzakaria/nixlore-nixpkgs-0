From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ml-dtypes: 0.5.3 -> 0.5.4
Date: Tue, 18 Nov 2025 09:46:55 +0000
Message-ID: <462842.patch.fce0b8700d96@nixpkgs.nixlore.dev>
In-Reply-To: <462842@nixpkgs.nixlore.dev>
References: <462842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462842/commits/fce0b8700d9617aa12629dfe0a4a9c20d60efc60
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jax-ml/ml_dtypes/compare/v0.5.3...v0.5.4

Changelog: https://github.com/jax-ml/ml_dtypes/releases/tag/v0.5.4
---
 pkgs/development/python-modules/ml-dtypes/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
index 8d11a991a5e0..5a6c426b2921 100644
--- a/pkgs/development/python-modules/ml-dtypes/default.nix
+++ b/pkgs/development/python-modules/ml-dtypes/default.nix
@@ -16,25 +16,20 @@
 
 buildPythonPackage rec {
   pname = "ml-dtypes";
-  version = "0.5.3";
+  version = "0.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jax-ml";
     repo = "ml_dtypes";
     tag = "v${version}";
-    hash = "sha256-y0w+8h6KMYf6ZvlP3rEVt1I11jkbNNuJDIvfNFFaBQE=";
+    hash = "sha256-vGCDLs7Te/3fBZmCQVp2Zm5NnP7K/KCkTod0oFVVKN4=";
     # Since this upstream patch (https://github.com/jax-ml/ml_dtypes/commit/1bfd097e794413b0d465fa34f2eff0f3828ff521),
     # the attempts to use the nixpkgs packaged eigen dependency have failed.
     # Hence, we rely on the bundled eigen library.
     fetchSubmodules = true;
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools~=80.8.0" "setuptools"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
