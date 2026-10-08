From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.imagededup: 03.3 -> 0.3.3.post2
Date: Thu, 08 Oct 2026 21:36:37 +0000
Message-ID: <571886.patch.a4d659bd9627@nixpkgs.nixlore.dev>
In-Reply-To: <571886@nixpkgs.nixlore.dev>
References: <571886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571886/commits/a4d659bd9627e09bee2e38b1e394ea7b7410b133
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/idealo/imagededup/releases/tag/v0.3.3.post2

Fixes the build: the old upstream tag v03.3 was a typo, so the derivation
version did not match the 0.3.3 in the package metadata.

The new pyproject-based build would install the docs generator as a
top-level `mkdocs` package, so exclude it. Disable test_import_defaults,
which deletes the preloaded MobileNet checkpoint.

Assisted-by: claude-opus-5-5
---
 .../python-modules/imagededup/default.nix         | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
index 715c42c2170d..4ec51494bc37 100644
--- a/pkgs/development/python-modules/imagededup/default.nix
+++ b/pkgs/development/python-modules/imagededup/default.nix
@@ -31,16 +31,22 @@ let
 in
 buildPythonPackage rec {
   pname = "imagededup";
-  version = "03.3";
+  version = "0.3.3.post2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "idealo";
     repo = "imagededup";
     tag = "v${version}";
-    hash = "sha256-tm6WGf74xu3CcwpyeA7+rvO5wemO0daXpj/jvYrH19E=";
+    hash = "sha256-+/83xsfbrny8x7szVQezix+FBYvoeYXNfTA+Go18ASY=";
   };
 
+  # don't install the docs generator as a top-level `mkdocs` package
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'exclude = ["tests*"]' 'exclude = ["tests*", "mkdocs*"]'
+  '';
+
   nativeBuildInputs = [
     cython
     setuptools
@@ -71,6 +77,11 @@ buildPythonPackage rec {
     ln -s ${EfficientNet} $HOME/.cache/torch/hub/checkpoints/${EfficientNet.name}
   '';
 
+  disabledTests = [
+    # deletes the preloaded MobileNet checkpoint, so later tests try to download it
+    "test_import_defaults"
+  ];
+
   pythonImportsCheck = [ "imagededup" ];
 
   meta = {
