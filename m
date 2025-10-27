From: =?utf-8?q?Sebasti=C3=A1n_Zevallos?= <sebastian@sebastian.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaleido: remove unnecessary dependencies
Date: Mon, 27 Oct 2025 16:37:09 +0000
Message-ID: <456239.patch.d670ee20f59e@nixpkgs.nixlore.dev>
In-Reply-To: <456239@nixpkgs.nixlore.dev>
References: <456239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456239/commits/d670ee20f59ef06b27569bb8e5fd7c78a1dd1512
X-GitHub-Login: sebastian-zm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kaleido/default.nix        | 22 +------------------
 .../python-modules/kaleido/tests.nix          |  1 +
 2 files changed, 2 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
index a155dd55bf2b..f640d0e7dec5 100644
--- a/pkgs/development/python-modules/kaleido/default.nix
+++ b/pkgs/development/python-modules/kaleido/default.nix
@@ -7,15 +7,12 @@
   fetchurl,
   autoPatchelfHook,
   bash,
-  dejavu_fonts,
   expat,
   fontconfig,
-  lato,
   libGL,
   makeWrapper,
   nspr,
   nss,
-  sbclPackages,
   sqlite,
 }:
 
@@ -52,15 +49,6 @@ buildPythonPackage rec {
   ];
   buildInputs = [
     bash
-    dejavu_fonts
-    expat
-    fontconfig
-    lato
-    libGL
-    nspr
-    nss
-    sbclPackages.cl-dejavu
-    sqlite
   ];
 
   pythonImportsCheck = [ "kaleido" ];
@@ -82,15 +70,7 @@ buildPythonPackage rec {
     rm -rf $out/${python.sitePackages}/kaleido/executable/etc/fonts
     mkdir -p $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d
     ln -s ${fontconfig.out}/etc/fonts/fonts.conf $out/${python.sitePackages}/kaleido/executable/etc/fonts/
-    ls -s ${fontconfig.out}/etc/fonts/conf.d/* $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d/
-    ln -s ${sbclPackages.cl-dejavu}/dejavu-fonts-ttf-2.37/fontconfig/* $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d/
-
-    # Replace bundled fonts with nixpkgs-packaged fonts
-    # Currently this causes an issue where the fonts aren't found. I'm not sure why, so I'm leaving this commented out for now.
-    #rm -rf $out/${python.sitePackages}/kaleido/executable/xdg/fonts
-    #mkdir -p $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/dejavu $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/lato
-    #ln -s ${dejavu_fonts}/share/fonts/truetype/* $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/dejavu/
-    #ln -s ${lato}/share/fonts/lato/* $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/lato/
+    ln -s ${fontconfig.out}/etc/fonts/conf.d/* $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d/
   ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     # Replace bundled swiftshader with libGL
diff --git a/pkgs/development/python-modules/kaleido/tests.nix b/pkgs/development/python-modules/kaleido/tests.nix
index e09f4947a563..1b68b2a68ee9 100644
--- a/pkgs/development/python-modules/kaleido/tests.nix
+++ b/pkgs/development/python-modules/kaleido/tests.nix
@@ -11,5 +11,6 @@ runCommand "${kaleido.pname}-tests" {
     python
     plotly
     pandas
+    kaleido
   ];
 } "python3 ${./tests.py}"
