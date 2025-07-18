From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mozjpeg-lossless-optimization: do some cleanup
Date: Fri, 18 Jul 2025 13:59:27 +0000
Message-ID: <426394.patch.77079b1b5d92@nixpkgs.nixlore.dev>
In-Reply-To: <426394@nixpkgs.nixlore.dev>
References: <426394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426394/commits/77079b1b5d922a24a7c9733a5838b3baabdcd6c4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mozjpeg-lossless-optimization/default.nix     | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
index ce773acd107d..250ae56db2fe 100644
--- a/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
+++ b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  python3Packages,
   fetchFromGitHub,
   buildPythonPackage,
   mozjpeg,
@@ -18,7 +17,6 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "wanadev";
     repo = "mozjpeg-lossless-optimization";
-    # https://github.com/NixOS/nixpkgs/issues/26302
     tag = "v${version}";
     hash = "sha256-0w0e7QbYi3W6MahY8fnI+dYkQHqheOXQn3mJN/UfHlk=";
     fetchSubmodules = true;
@@ -27,18 +25,23 @@ buildPythonPackage rec {
   # This package needs cmake, but it is not the default builder
   dontUseCmakeConfigure = true;
 
-  buildInputs = [ mozjpeg ];
-  nativeBuildInputs = [ cmake ];
-  propagatedBuildInputs = [ cffi ];
+  build-system = [
+    cffi
+    cmake
+    setuptools
+  ];
+
+  dependencies = [ cffi ];
 
   # https://github.com/NixOS/nixpkgs/issues/255262
   preCheck = ''
     rm -r mozjpeg_lossless_optimization
   '';
 
-  build-system = [ setuptools ];
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "mozjpeg_lossless_optimization" ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
