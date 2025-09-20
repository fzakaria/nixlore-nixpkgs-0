From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tribler: 8.2.3 -> 8.2.3-unstable-2025-10-14
Date: Sat, 20 Sep 2025 22:30:46 +0000
Message-ID: <444792.patch.616d33536c59@nixpkgs.nixlore.dev>
In-Reply-To: <444792@nixpkgs.nixlore.dev>
References: <444792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444792/commits/616d33536c59f18b25b3027df4fd275367e9a34d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Tribler/tribler/compare/v8.2.3...3e5bc56a15c568d0ba41262cad63155445e062da
---
 pkgs/by-name/tr/tribler/package.nix | 61 ++++++++++++-----------------
 1 file changed, 26 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
index 8fcbc3aa3ff2..17cd26773c38 100644
--- a/pkgs/by-name/tr/tribler/package.nix
+++ b/pkgs/by-name/tr/tribler/package.nix
@@ -1,26 +1,23 @@
 {
   lib,
-  stdenv,
   python312,
-  makeWrapper,
   nix-update-script,
   fetchFromGitHub,
-  rustPlatform,
   buildNpmPackage,
   nodejs_24,
   wrapGAppsHook3,
   libappindicator-gtk3,
 }:
 let
-  version = "8.2.3";
+  version = "8.2.3-unstable-2025-10-14";
   python3 = python312;
   nodejs = nodejs_24;
 
   src = fetchFromGitHub {
     owner = "tribler";
     repo = "Tribler";
-    tag = "v${version}";
-    hash = "sha256-yThl3HhPtwi/pK5Rcr2ClVLY8uCnIyfvdc53A8gjKDg=";
+    rev = "3e5bc56a15c568d0ba41262cad63155445e062da";
+    hash = "sha256-zGh2nVcJyOwVfPEdU8ZDgANFt0KnTqEXU3I3ZOGot2c=";
   };
 
   tribler-webui = buildNpmPackage {
@@ -59,7 +56,6 @@ python3.pkgs.buildPythonApplication {
 
   dependencies = with python3.pkgs; [
     # requirements.txt
-    bitarray
     configobj
     pyipv8
     ipv8-rust-tunnels
@@ -68,12 +64,17 @@ python3.pkgs.buildPythonApplication {
     pillow
     pony
     pystray
+
+    # build/requirements.txt
+    cx-freeze
+    requests
   ];
 
+  nativeBuildInputs = [ wrapGAppsHook3 ];
+
   buildInputs = with python3.pkgs; [
     # setup.py requirements
     pygobject3
-    setuptools
     # sphinx requirements
     sphinxHook
     sphinx
@@ -81,43 +82,40 @@ python3.pkgs.buildPythonApplication {
     sphinx-rtd-theme
     astroid
     # tray icon deps
-    wrapGAppsHook3
     libappindicator-gtk3
     # test phase requirements
     pytestCheckHook
-
   ];
 
   outputs = [
     "out"
   ];
 
-  buildPhase = ''
-          # fix the entrypoint
-          substituteInPlace build/setup.py --replace-fail '"tribler=tribler.run:main"' '"tribler=tribler.run:main_sync"'
-          substituteInPlace src/run_tribler.py --replace-fail 'if __name__ == "__main__":' 'def main_sync():'
+  postPatch = ''
+    # fix the entrypoint
+    substituteInPlace build/setup.py --replace-fail '"tribler=tribler.run:main"' '"tribler=tribler.run:main_sync"'
+    substituteInPlace src/run_tribler.py --replace-fail 'if __name__ == "__main__":' 'def main_sync():'
 
-          # copy the built webui
-          rm -r src/tribler/ui
-          ln -s ${tribler-webui} src/tribler/ui
+    # ValueError: ZIP does not support timestamps before 1980
+    substituteInPlace build/win/build.py --replace-fail "if {'setup.py', 'bdist_wheel'}.issubset(sys.argv):" "if True:"
 
-          # build the docs
-    # FIXME:      make doc SPHINXBUILD=${lib.getExe' python3.pkgs.sphinx "sphinx-build"}
+    # copy the built webui
+    rm -r src/tribler/ui
+    ln -s ${tribler-webui} src/tribler/ui
+  '';
 
-          # build the wheel
-          substituteInPlace build/win/build.py --replace-fail "if {'setup.py', 'bdist_wheel'}.issubset(sys.argv):" "if True:"
-          export GITHUB_TAG=v${version}
-          python3 build/debian/update_metainfo.py
-          python3 build/setup.py bdist_wheel
+  buildPhase = ''
+    runHook preBuild
 
-        runHook pytestCheckHook
+    export GITHUB_TAG=v${version}
+    python3 build/debian/update_metainfo.py
+    python3 build/setup.py bdist_wheel
 
-          # build the docs
-        runHook sphinxHook
+    runHook postBuild
   '';
 
   postInstall = ''
-    ln -s ${tribler-webui} $out/lib/python3.12/site-packages/tribler/ui
+    ln -s ${tribler-webui} $out/lib/python*/site-packages/tribler/ui
   '';
 
   preFixup = ''
@@ -126,10 +124,6 @@ python3.pkgs.buildPythonApplication {
     )
   '';
 
-  postFixup = ''
-    runHook wrapGAppsHook3
-  '';
-
   disabledTests = [
     "test_request_for_version"
     "test_establish_connection"
@@ -139,9 +133,6 @@ python3.pkgs.buildPythonApplication {
     "test_get_set_explicit"
   ];
 
-  disabledTestPaths = [
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
