From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ml-dtypes: 0.5.2 -> 0.5.3
Date: Tue, 29 Jul 2025 19:47:32 +0000
Message-ID: <429448.patch.78318bc94ddf@nixpkgs.nixlore.dev>
In-Reply-To: <429448@nixpkgs.nixlore.dev>
References: <429448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429448/commits/78318bc94ddf174d7eb2001182adbb97fb280504
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jax-ml/ml_dtypes/compare/refs/tags/v0.5.2...refs/tags/v0.5.3

Changelog: https://github.com/jax-ml/ml_dtypes/releases/tag/v0.5.3
---
 pkgs/development/python-modules/ml-dtypes/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
index dc262a0cdac3..8d11a991a5e0 100644
--- a/pkgs/development/python-modules/ml-dtypes/default.nix
+++ b/pkgs/development/python-modules/ml-dtypes/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "ml-dtypes";
-  version = "0.5.2";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jax-ml";
     repo = "ml_dtypes";
     tag = "v${version}";
-    hash = "sha256-XRvqyWyi5smaLh5ese5QY2aIOkVliXGc7ngwT5CRsmc=";
+    hash = "sha256-y0w+8h6KMYf6ZvlP3rEVt1I11jkbNNuJDIvfNFFaBQE=";
     # Since this upstream patch (https://github.com/jax-ml/ml_dtypes/commit/1bfd097e794413b0d465fa34f2eff0f3828ff521),
     # the attempts to use the nixpkgs packaged eigen dependency have failed.
     # Hence, we rely on the bundled eigen library.
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools~=75.7.0" "setuptools"
+      --replace-fail "setuptools~=80.8.0" "setuptools"
   '';
 
   build-system = [ setuptools ];
