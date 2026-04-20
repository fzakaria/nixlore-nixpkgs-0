From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Mon, 20 Apr 2026 21:52:40 +0000
Message-ID: <511890.patch.daf29e3004ee@nixpkgs.nixlore.dev>
In-Reply-To: <511890@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890/commits/daf29e3004ee771126a890d57a68dbd259f3c784
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptpad/package.nix | 85 +++++++++++++++++++++-------
 1 file changed, 63 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
index 6a7576478dd7..82675d042d71 100644
--- a/pkgs/by-name/cr/cryptpad/package.nix
+++ b/pkgs/by-name/cr/cryptpad/package.nix
@@ -3,7 +3,6 @@
   buildNpmPackage,
   coreutils,
   fetchFromGitHub,
-  fetchpatch,
   fetchurl,
   lib,
   makeBinaryWrapper,
@@ -23,11 +22,12 @@
   # so we still allow installing all the way back to v1.
   # Older versions are not tested and might be removed in the future.
   oldest_needed_version ? "v7",
+  withSSO ? true,
 }:
 
 let
-  version = "2025.9.0";
-  # nix version of install-onlyoffice.sh
+  version = "2026.10.0";
+  # nix version of install-office.sh
   # a later version could rebuild from sdkjs/web-apps as per
   # https://github.com/cryptpad/onlyoffice-builds/blob/main/build.sh
   onlyoffice_fetch =
@@ -70,8 +70,16 @@ let
           echo "${oo.version}" > "$oo_dir/.version"
 
           # Clean up help files and dictionaries as per upstream
+          ${lib.optionalString
+            (lib.elem oo.subdir [
+              "v7"
+              "v8"
+            ])
+            ''
+              rm -rf "$oo_dir"/web-apps/apps/*/main/resources/help
+            ''
+          }
           ${lib.optionalString (oo.subdir == "v7") ''
-            rm -rf "$oo_dir"/web-apps/apps/*/main/resources/help
             rm -rf "$oo_dir"/dictionaries/
           ''}
         ''
@@ -123,12 +131,19 @@ let
       version = "v8.3.3.23+5";
       hash = "sha256-+53jzvmGltD1yjXAimLl8zL1V4YDc1qF1PUFSeyiUm8=";
     }
+    {
+      # Euro-Office (OnlyOffice fork) since 2026.10.0.
+      # sha512 is the checksum from upstream's install-office.sh.
+      subdir = "v9";
+      version = "v9.3.2+3";
+      hash = "sha512-GBl4F25EO5/5zOEn5qqWaKTujoFHPLDAxM8Ng96ptmNscw1A5wTr6P3zE0mKMQa6/lxAIa6TeyadBaB7e+a7tA==";
+    }
   ];
 
-  x2t_version = "v7.3+1";
+  x2t_version = "v9.3.2+3";
   x2t = fetchurl {
     url = "https://github.com/cryptpad/onlyoffice-x2t-wasm/releases/download/${x2t_version}/x2t.zip";
-    hash = "sha256-hrbxrI8RC1pBatGZ76TAiVfUbZid7+eRuXk6lmz7OgQ=";
+    hash = "sha512-7QV5CXoCaYd9ZiKyix4nGOH59OismTAfXxP18FKz2yTbeJ3quMZUBE21iL4QPBOb50+DoMoGbe4XiVIiQcGvbg==";
   };
   x2t_install = ''
     echo "Installing x2t"
@@ -137,6 +152,30 @@ let
     echo "${x2t_version}" > "$X2T_DIR"/.version
   '';
 
+  sso = buildNpmPackage (finalAttrs: {
+    pname = "cryptpad-sso";
+    version = "1.0.0";
+
+    src = fetchFromGitHub {
+      owner = "cryptpad";
+      repo = "sso";
+      tag = finalAttrs.version;
+      hash = "sha256-Tqzevoy+I7bSskQtgkIWoZBbd/cy4/tIJBwgNmmzAHM=";
+    };
+
+    npmDepsHash = "sha256-dsxMiK/yD5v+u930itDFGfm1XCpTYFm/Vljis6lM6Qk=";
+    npmDepsFetcherVersion = 2;
+
+    dontNpmBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r ./. $out/
+      runHook postInstall
+    '';
+  });
+
 in
 buildNpmPackage {
   inherit version;
@@ -146,14 +185,15 @@ buildNpmPackage {
     owner = "cryptpad";
     repo = "cryptpad";
     tag = version;
-    hash = "sha256-C5vj8vgSzR81NJhCSlY9sEoSAQs3ckeoCrChrSTTIso=";
+    hash = "sha256-wrF1Cyrqvq0OvrW7YUmrv3D3SEPYSkWG4APCZmin1PU=";
     # case-insensitive file results in different hash on darwin, delete to avoid collision
     postFetch = ''
       find $out -iname "funding.json" -delete
     '';
   };
 
-  npmDepsHash = "sha256-d/2JKGdC/tgDOo4Qr/0g83lh5gW6Varr0vkZUZe+WTA=";
+  npmDepsHash = "sha256-QNI/nkF0Mkzh3I9inB2h1qoowyohPTy833WK7UgC+0A=";
+  npmDepsFetcherVersion = 2;
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -162,15 +202,6 @@ buildNpmPackage {
     bash
   ];
 
-  patches = [
-    # fix httpSafePort setting
-    # https://github.com/cryptpad/cryptpad/pull/1571
-    ./0001-env.js-fix-httpSafePort-handling.patch
-    # fix install-onlyyofice.sh check
-    # https://github.com/cryptpad/cryptpad/pull/2097
-    ./0001-install-onlyoffice.sh-fix-check-for-new-install_vers.patch
-  ];
-
   # cryptpad build tries to write in cache dir
   makeCacheWritable = true;
 
@@ -197,19 +228,26 @@ buildNpmPackage {
       ln -Tfs "../../node_modules/$d" "$out_cryptpad/www/components/$d"
     done
 
-    # install OnlyOffice (install-onlyoffice.sh without network)
+    # install OnlyOffice (install-office.sh without network)
     mkdir -p "$out_cryptpad/www/common/onlyoffice/dist"
     ${lib.concatMapStringsSep "\n" onlyoffice_install onlyoffice_versions}
     ${x2t_install}
-    # Run upstream's `install-onlyoffice.sh` script in `--check` mode to
+    # Run upstream's `install-office.sh` script in `--check` mode to
     # verify that we've installed the correct versions of the various
     # OnlyOffice components.
 
-    patchShebangs --build $out_cryptpad/install-onlyoffice.sh
+    patchShebangs --build $out_cryptpad/install-office.sh
     mkdir -p $out_cryptpad/onlyoffice-conf
     # Need to set this before running the check script
     echo oldest_needed_version=${oldest_needed_version} > $out_cryptpad/onlyoffice-conf/onlyoffice.properties
-    $out_cryptpad/install-onlyoffice.sh --accept-license --check --rdfind
+    $out_cryptpad/install-office.sh --accept-license --check --rdfind
+
+    ${lib.optionalString withSSO ''
+      echo "Installing SSO plugin ${sso.version}"
+      mkdir -p "$out_cryptpad/lib/plugins/sso"
+      cp -a "${sso}/." "$out_cryptpad/lib/plugins/sso"
+      chmod -R +w "$out_cryptpad/lib/plugins/sso"
+    ''}
 
     # cryptpad assumes it runs in the source directory and also outputs
     # its state files there, which is not exactly great for us.
@@ -226,7 +264,10 @@ buildNpmPackage {
       --run "if ! [ -d customize ]; then \"${lib.getExe nodejs}\" \"$out_cryptpad/scripts/build.js\"; fi"
   '';
 
-  passthru.tests.cryptpad = nixosTests.cryptpad;
+  passthru = {
+    inherit sso;
+    tests.cryptpad = nixosTests.cryptpad;
+  };
 
   meta = {
     description = "Collaborative office suite, end-to-end encrypted and open-source";
