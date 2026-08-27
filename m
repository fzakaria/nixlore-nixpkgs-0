From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/76] skawarePackages: support finalAttrs
Date: Thu, 27 Aug 2026 19:20:09 +0000
Message-ID: <557137.patch.2be83426656b@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/2be83426656b4f6a0ee67f80434c270ec15785a9
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert buildPackage and buildManPages to lib.extendMkDerivation.

Assisted-by: pi (GPT-5.6-Luna)
---
 .../build-skaware-man-pages.nix               |  83 +++--
 .../build-skaware-package.nix                 | 319 ++++++++----------
 .../skaware-packages/execline/default.nix     |   2 +-
 .../skaware-packages/mdevd/default.nix        |   4 +-
 .../skaware-packages/nsss/default.nix         |   4 +-
 .../skaware-packages/s6-dns/default.nix       |   2 +-
 .../s6-linux-init/default.nix                 |   4 +-
 .../s6-linux-utils/default.nix                |   4 +-
 .../s6-networking/default.nix                 |   2 +-
 .../s6-portable-utils/default.nix             |   2 +-
 .../skaware-packages/s6-rc/default.nix        |   4 +-
 .../skaware-packages/s6/default.nix           |   2 +-
 .../skaware-packages/skalibs/2_10.nix         |   2 +-
 .../skaware-packages/skalibs/default.nix      |   2 +-
 .../skaware-packages/tipidee/default.nix      |   4 +-
 .../skaware-packages/utmps/default.nix        |   4 +-
 16 files changed, 206 insertions(+), 238 deletions(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-man-pages.nix b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
index f561d9d9ef74..04b35e41876c 100644
--- a/pkgs/development/skaware-packages/build-skaware-man-pages.nix
+++ b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
@@ -3,47 +3,46 @@
   stdenv,
   fetchFromSourcehut,
 }:
-
-{
-  # : string
-  pname,
-  # : string
-  version,
-  # : string
-  sha256,
-  # : string
-  description,
-  # : list Maintainer
-  maintainers,
-  # : license
-  license ? lib.licenses.isc,
-  # : string
-  owner ? "~humm",
-  # : string
-  rev ? "v${version}",
-}:
-
-let
-  manDir = "${placeholder "out"}/share/man";
-
-  src = fetchFromSourcehut {
-    inherit owner rev sha256;
-    repo = pname;
-  };
-in
-
-stdenv.mkDerivation {
-  inherit pname version src;
-
-  makeFlags = [
-    "MAN_DIR=${manDir}"
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  excludeDrvArgNames = [
+    "sha256"
+    "description"
+    "maintainers"
+    "license"
+    "owner"
+    "rev"
   ];
-
-  dontBuild = true;
-
-  meta = {
-    inherit description license maintainers;
-    inherit (src.meta) homepage;
-    platforms = lib.platforms.all;
-  };
+  extendDrvArgs =
+    finalAttrs:
+    {
+      sha256,
+      description,
+      maintainers,
+      license ? lib.licenses.isc,
+      owner ? "~humm",
+      rev ? "v${finalAttrs.version}",
+      meta ? { },
+      ...
+    }:
+    let
+      manDir = "${placeholder "out"}/share/man";
+      src = fetchFromSourcehut {
+        inherit owner rev sha256;
+        repo = finalAttrs.pname;
+      };
+    in
+    {
+      inherit src;
+      makeFlags = [
+        "MAN_DIR=${manDir}"
+      ];
+      dontBuild = true;
+      meta = {
+        inherit description license maintainers;
+        inherit (src.meta) homepage;
+        platforms = lib.platforms.all;
+      }
+      // meta;
+    };
 }
diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
index 6c7a862727f8..b4e2291425c0 100644
--- a/pkgs/development/skaware-packages/build-skaware-package.nix
+++ b/pkgs/development/skaware-packages/build-skaware-package.nix
@@ -4,186 +4,151 @@
   cleanPackaging,
   fetchurl,
   nix-update-script,
+  pkg-config,
 }:
-{
-  # : string
-  pname,
-  # : string
-  version,
-  # : string
-  sha256 ? lib.fakeSha256,
-  # : drv | null
-  manpages ? null,
-  # : string
-  description,
-  # : list Platform
-  platforms ? lib.platforms.all,
-  # : list string
-  outputs ? [
-    "bin"
-    "lib"
-    "dev"
-    "doc"
-    "out"
-  ],
-  # TODO(Profpatsch): automatically infer most of these
-  # : list string
-  configureFlags,
-  # : string
-  postConfigure ? null,
-  # mostly for moving and deleting files from the build directory
-  # : lines
-  postInstall,
-  # : list Maintainer
-  maintainers ? [ ],
-  # : passthru arguments (e.g. tests)
-  passthru ? { },
-  # : attributes to be merged into meta
-  broken ? false,
-}:
-
-let
-
-  # File globs that can always be deleted
-  commonNoiseFiles = [
-    ".gitignore"
-    "Makefile"
-    "INSTALL"
-    "configure"
-    "patch-for-solaris"
-    "src/**/*"
-    "tools/**/*"
-    "package/**/*"
-    "config.mak"
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  excludeDrvArgNames = [
+    "sha256"
+    "manpages"
   ];
-
-  # File globs that should be moved to $doc
-  commonMetaFiles = [
-    "COPYING"
-    "AUTHORS"
-    "NEWS"
-    "CHANGELOG"
-    "README"
-    "README.*"
-    "DCO"
-    "CONTRIBUTING"
-  ];
-
-  libraryOutput = if lib.elem "lib" outputs then "lib" else "out";
-
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = fetchurl {
-    url = "https://skarnet.org/software/${pname}/${pname}-${version}.tar.gz";
-    inherit sha256;
-  };
-
-  outputs =
-    if manpages == null then
-      outputs
-    else
-      assert (
-        lib.assertMsg (!lib.elem "man" outputs)
-          "If you pass `manpages` to `skawarePackages.buildPackage`, you cannot have a `man` output already!"
-      );
-      # insert as early as possible, but keep the first element
-      if lib.length outputs > 0 then
-        [
-          (lib.head outputs)
-          "man"
+  extendDrvArgs =
+    finalAttrs:
+    {
+      sha256 ? lib.fakeSha256,
+      manpages ? null,
+      meta ? { },
+      outputs ? [
+        "bin"
+        "lib"
+        "dev"
+        "doc"
+        "out"
+      ],
+      nativeBuildInputs ? [ ],
+      configureFlags,
+      passthru ? { },
+      ...
+    }@args:
+    let
+      # File globs that can always be deleted
+      commonNoiseFiles = [
+        ".gitignore"
+        "Makefile"
+        "INSTALL"
+        "configure"
+        "patch-for-solaris"
+        "src/**/*"
+        "tools/**/*"
+        "package/**/*"
+        "config.mak"
+      ];
+      # File globs that should be moved to $doc
+      commonMetaFiles = [
+        "COPYING"
+        "AUTHORS"
+        "NEWS"
+        "CHANGELOG"
+        "README"
+        "README.*"
+        "DCO"
+        "CONTRIBUTING"
+      ];
+      libraryOutput = if lib.elem "lib" outputs then "lib" else "out";
+    in
+    {
+      src = fetchurl {
+        url = "https://skarnet.org/software/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+        inherit sha256;
+      };
+      outputs =
+        if manpages == null then
+          outputs
+        else
+          assert (
+            lib.assertMsg (!lib.elem "man" outputs)
+              "If you pass `manpages` to `skawarePackages.buildPackage`, you cannot have a `man` output already!"
+          );
+          if lib.length outputs > 0 then
+            [
+              (lib.head outputs)
+              "man"
+            ]
+            ++ lib.tail outputs
+          else
+            [ "man" ];
+      dontDisableStatic = true;
+      enableParallelBuilding = true;
+      nativeBuildInputs = [ pkg-config ] ++ nativeBuildInputs;
+      configureFlags =
+        configureFlags
+        ++ [
+          "--enable-absolute-paths"
+          "--with-sysdep-devurandom=yes"
+          (if stdenv.hostPlatform.isDarwin then "--disable-shared" else "--enable-shared")
         ]
-        ++ lib.tail outputs
-      else
-        [ "man" ];
-
-  dontDisableStatic = true;
-  enableParallelBuilding = true;
-
-  configureFlags =
-    configureFlags
-    ++ [
-      "--enable-absolute-paths"
-      # We assume every nix-based cross target has urandom.
-      # This might not hold for e.g. BSD.
-      "--with-sysdep-devurandom=yes"
-      (if stdenv.hostPlatform.isDarwin then "--disable-shared" else "--enable-shared")
-    ]
-    # On darwin, the target triplet from -dumpmachine includes version number,
-    # but skarnet.org software uses the triplet to test binary compatibility.
-    # Explicitly setting target ensures code can be compiled against a skalibs
-    # binary built on a different version of darwin.
-    # http://www.skarnet.org/cgi-bin/archive.cgi?1:mss:623:heiodchokfjdkonfhdph
-    ++ (lib.optional stdenv.hostPlatform.isDarwin "--build=${stdenv.hostPlatform.system}");
-
-  inherit postConfigure;
-
-  makeFlags = lib.optionals stdenv.cc.isClang [
-    "AR=${stdenv.cc.targetPrefix}ar"
-    "RANLIB=${stdenv.cc.targetPrefix}ranlib"
-  ];
-
-  # TODO(Profpatsch): ensure that there is always a $doc output!
-  postInstall = ''
-    echo "Cleaning & moving common files"
-    ${
-      cleanPackaging.commonFileActions {
-        noiseFiles = commonNoiseFiles;
-        docFiles = commonMetaFiles;
-      }
-    } $doc/share/doc/${pname}
-
-    ${
-      if manpages == null then
-        ''echo "no manpages for this package"''
-      else
-        ''
-          echo "copying manpages"
-          cp -vr ${manpages} $man
-        ''
-    }
-
-    ${postInstall}
-  '';
-
-  postFixup = ''
-    if [ -d "$dev/lib/pkgconfig" ]; then
-      for pc in "$dev"/lib/pkgconfig/*.pc; do
-        sed -i "s|^libdir=.*|libdir=${placeholder libraryOutput}/lib|" "$pc"
-        if ! grep -q '^Libs.private:' "$pc"; then
-          sed -i "/^Libs:/a Libs.private: -L${placeholder libraryOutput}/lib" "$pc"
-        fi
-      done
-    fi
-    ${cleanPackaging.checkForRemainingFiles}
-  '';
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--url"
-        "https://github.com/skarnet/${pname}"
-        "--override-filename"
-        "pkgs/development/skaware-packages/${pname}/default.nix"
+        ++ (lib.optional stdenv.hostPlatform.isDarwin "--build=${stdenv.hostPlatform.system}");
+      makeFlags = lib.optionals stdenv.cc.isClang [
+        "AR=${stdenv.cc.targetPrefix}ar"
+        "RANLIB=${stdenv.cc.targetPrefix}ranlib"
       ];
+      postInstall = ''
+        echo "Cleaning & moving common files"
+        ${
+          cleanPackaging.commonFileActions {
+            noiseFiles = commonNoiseFiles;
+            docFiles = commonMetaFiles;
+          }
+        } $doc/share/doc/${finalAttrs.pname}
+
+        ${
+          if manpages == null then
+            ''echo "no manpages for this package"''
+          else
+            ''
+              echo "copying manpages"
+              cp -vr ${manpages} $man
+            ''
+        }
+
+        ${args.postInstall or ""}
+      '';
+      postFixup = ''
+        if [ -d "$dev/lib/pkgconfig" ]; then
+          for pc in "$dev"/lib/pkgconfig/*.pc; do
+            sed -i "s|^libdir=.*|libdir=${placeholder libraryOutput}/lib|" "$pc"
+            if ! grep -q '^Libs.private:' "$pc"; then
+              sed -i "/^Libs:/a Libs.private: -L${placeholder libraryOutput}/lib" "$pc"
+            fi
+          done
+        fi
+        ${cleanPackaging.checkForRemainingFiles}
+      '';
+      passthru = {
+        updateScript = nix-update-script {
+          extraArgs = [
+            "--url"
+            "https://github.com/skarnet/${finalAttrs.pname}"
+            "--override-filename"
+            "pkgs/development/skaware-packages/${finalAttrs.pname}/default.nix"
+          ];
+        };
+      }
+      // passthru
+      // (if manpages == null then { } else { inherit manpages; });
+      meta = {
+        homepage = "https://skarnet.org/software/${finalAttrs.pname}/";
+        platforms = lib.platforms.all;
+        license = lib.licenses.isc;
+        maintainers =
+          with lib.maintainers;
+          [
+            pmahoney
+            Profpatsch
+            qyliss
+          ]
+          ++ (meta.maintainers or [ ]);
+      }
+      // meta;
     };
-  }
-  // passthru
-  // (if manpages == null then { } else { inherit manpages; });
-
-  meta = {
-    homepage = "https://skarnet.org/software/${pname}/";
-    inherit broken description platforms;
-    license = lib.licenses.isc;
-    maintainers =
-      with lib.maintainers;
-      [
-        pmahoney
-        Profpatsch
-        qyliss
-      ]
-      ++ maintainers;
-  };
-
 }
diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
index 17c04a432370..2edfaaa5befd 100644
--- a/pkgs/development/skaware-packages/execline/default.nix
+++ b/pkgs/development/skaware-packages/execline/default.nix
@@ -28,7 +28,7 @@ skawarePackages.buildPackage {
     maintainers = [ lib.maintainers.sternenseemann ];
   };
 
-  description = "Small scripting language, to be used in place of a shell in non-interactive scripts";
+  meta.description = "Small scripting language, to be used in place of a shell in non-interactive scripts";
 
   outputs = [
     "bin"
diff --git a/pkgs/development/skaware-packages/mdevd/default.nix b/pkgs/development/skaware-packages/mdevd/default.nix
index 374f2e72b731..637876a9e890 100644
--- a/pkgs/development/skaware-packages/mdevd/default.nix
+++ b/pkgs/development/skaware-packages/mdevd/default.nix
@@ -9,8 +9,8 @@ skawarePackages.buildPackage {
   version = "0.1.8.2";
   sha256 = "sha256-zhrgFJtqV6NPYIIY/WGBqmqmgTXKwvTZMbW0F7By4kQ=";
 
-  description = "mdev-compatible Linux hotplug manager daemon";
-  platforms = lib.platforms.linux;
+  meta.description = "mdev-compatible Linux hotplug manager daemon";
+  meta.platforms = lib.platforms.linux;
 
   outputs = [
     "bin"
diff --git a/pkgs/development/skaware-packages/nsss/default.nix b/pkgs/development/skaware-packages/nsss/default.nix
index 9c8a7bb99ecd..ef5c1c6446ae 100644
--- a/pkgs/development/skaware-packages/nsss/default.nix
+++ b/pkgs/development/skaware-packages/nsss/default.nix
@@ -5,7 +5,9 @@ skawarePackages.buildPackage {
   version = "0.2.1.3";
   sha256 = "sha256-FNpESoNtJLaihvrIilAr2qKWpNMo8J1Sl1aK07PgJoU=";
 
-  description = "Implementation of a subset of the pwd.h, group.h and shadow.h family of functions";
+  meta.description = "Implementation of a subset of the pwd.h, group.h and shadow.h family of functions";
+
+  buildInputs = [ skalibs ];
 
   # TODO: nsss support
   configureFlags = [
diff --git a/pkgs/development/skaware-packages/s6-dns/default.nix b/pkgs/development/skaware-packages/s6-dns/default.nix
index 4056fee8073f..fc47c59a888a 100644
--- a/pkgs/development/skaware-packages/s6-dns/default.nix
+++ b/pkgs/development/skaware-packages/s6-dns/default.nix
@@ -5,7 +5,7 @@ skawarePackages.buildPackage {
   version = "2.4.1.3";
   sha256 = "sha256-+enetGSMVQeoSFVINkvRxW2r2jlLye4tfxy7FqA2zXY=";
 
-  description = "Suite of DNS client programs and libraries for Unix systems";
+  meta.description = "Suite of DNS client programs and libraries for Unix systems";
 
   outputs = [
     "bin"
diff --git a/pkgs/development/skaware-packages/s6-linux-init/default.nix b/pkgs/development/skaware-packages/s6-linux-init/default.nix
index 0495d24f4dfa..62f3e2bf0274 100644
--- a/pkgs/development/skaware-packages/s6-linux-init/default.nix
+++ b/pkgs/development/skaware-packages/s6-linux-init/default.nix
@@ -13,8 +13,8 @@ skawarePackages.buildPackage {
   version = "1.2.0.2";
   sha256 = "sha256-b60BTaFiwMgZJBl8V9FuGnXBM7NKIOQjQxobdB6Qex0=";
 
-  description = "Set of minimalistic tools used to create a s6-based init system, including a /sbin/init binary, on a Linux kernel";
-  platforms = lib.platforms.linux;
+  meta.description = "Set of minimalistic tools used to create a s6-based init system, including a /sbin/init binary, on a Linux kernel";
+  meta.platforms = lib.platforms.linux;
 
   outputs = [
     "bin"
diff --git a/pkgs/development/skaware-packages/s6-linux-utils/default.nix b/pkgs/development/skaware-packages/s6-linux-utils/default.nix
index cce44ea4784d..e2b981321d32 100644
--- a/pkgs/development/skaware-packages/s6-linux-utils/default.nix
+++ b/pkgs/development/skaware-packages/s6-linux-utils/default.nix
@@ -10,8 +10,8 @@ skawarePackages.buildPackage {
   version = "2.6.4.1";
   sha256 = "sha256-FuGltaK0qYZ0tKlxlhKtt5WI48IMQIM2AnjqOPLTISk=";
 
-  description = "Set of minimalistic Linux-specific system utilities";
-  platforms = lib.platforms.linux;
+  meta.description = "Set of minimalistic Linux-specific system utilities";
+  meta.platforms = lib.platforms.linux;
 
   outputs = [
     "bin"
diff --git a/pkgs/development/skaware-packages/s6-networking/default.nix b/pkgs/development/skaware-packages/s6-networking/default.nix
index d9ce2152b4a5..9e05d47af36a 100644
--- a/pkgs/development/skaware-packages/s6-networking/default.nix
+++ b/pkgs/development/skaware-packages/s6-networking/default.nix
@@ -36,7 +36,7 @@ skawarePackages.buildPackage {
     maintainers = [ lib.maintainers.sternenseemann ];
   };
 
-  description = "Suite of small networking utilities for Unix systems";
+  meta.description = "Suite of small networking utilities for Unix systems";
 
   outputs = [
     "bin"
diff --git a/pkgs/development/skaware-packages/s6-portable-utils/default.nix b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
index 62f75cb2cd7b..8a5eee7a5cd3 100644
--- a/pkgs/development/skaware-packages/s6-portable-utils/default.nix
+++ b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
@@ -17,7 +17,7 @@ skawarePackages.buildPackage {
     maintainers = [ lib.maintainers.somasis ];
   };
 
-  description = "Set of tiny general Unix utilities optimized for simplicity and small size";
+  meta.description = "Set of tiny general Unix utilities optimized for simplicity and small size";
 
   outputs = [
     "bin"
diff --git a/pkgs/development/skaware-packages/s6-rc/default.nix b/pkgs/development/skaware-packages/s6-rc/default.nix
index 696286df4cc5..5706a12385a5 100644
--- a/pkgs/development/skaware-packages/s6-rc/default.nix
+++ b/pkgs/development/skaware-packages/s6-rc/default.nix
@@ -21,8 +21,8 @@ skawarePackages.buildPackage {
     maintainers = [ lib.maintainers.qyliss ];
   };
 
-  description = "Service manager for s6-based systems";
-  platforms = lib.platforms.unix;
+  meta.description = "Service manager for s6-based systems";
+  meta.platforms = lib.platforms.unix;
 
   outputs = [
     # "bin" "lib"
diff --git a/pkgs/development/skaware-packages/s6/default.nix b/pkgs/development/skaware-packages/s6/default.nix
index ae593b1a6f6d..2e1fa0ed2f99 100644
--- a/pkgs/development/skaware-packages/s6/default.nix
+++ b/pkgs/development/skaware-packages/s6/default.nix
@@ -18,7 +18,7 @@ skawarePackages.buildPackage {
     maintainers = [ lib.maintainers.sternenseemann ];
   };
 
-  description = "skarnet.org's small & secure supervision software suite";
+  meta.description = "skarnet.org's small & secure supervision software suite";
 
   # NOTE lib: cannot split lib from bin at the moment,
   # since some parts of lib depend on executables in bin.
diff --git a/pkgs/development/skaware-packages/skalibs/2_10.nix b/pkgs/development/skaware-packages/skalibs/2_10.nix
index 2ca852bb77e6..42f67311491f 100644
--- a/pkgs/development/skaware-packages/skalibs/2_10.nix
+++ b/pkgs/development/skaware-packages/skalibs/2_10.nix
@@ -5,7 +5,7 @@ skawarePackages.buildPackage {
   version = "2.10.0.3";
   sha256 = "0ka6n5rnxd5sn5lycarf596d5wlak5s535zqqlz0rnhdcnpb105p";
 
-  description = "Set of general-purpose C programming libraries";
+  meta.description = "Set of general-purpose C programming libraries";
 
   outputs = [
     "lib"
diff --git a/pkgs/development/skaware-packages/skalibs/default.nix b/pkgs/development/skaware-packages/skalibs/default.nix
index 35ee57ca3bbf..ec36d81657ce 100644
--- a/pkgs/development/skaware-packages/skalibs/default.nix
+++ b/pkgs/development/skaware-packages/skalibs/default.nix
@@ -10,7 +10,7 @@ skawarePackages.buildPackage {
   version = "2.15.1.0";
   sha256 = "sha256-+ckF50k1xv6RHH40Tj6J1fvSAUwaBGULUksVzptWNdE=";
 
-  description = "Set of general-purpose C programming libraries";
+  meta.description = "Set of general-purpose C programming libraries";
 
   outputs = [
     "lib"
diff --git a/pkgs/development/skaware-packages/tipidee/default.nix b/pkgs/development/skaware-packages/tipidee/default.nix
index 239231eb9e69..080a6c3d373c 100644
--- a/pkgs/development/skaware-packages/tipidee/default.nix
+++ b/pkgs/development/skaware-packages/tipidee/default.nix
@@ -9,7 +9,7 @@ skawarePackages.buildPackage {
   version = "0.0.8.0";
   sha256 = "sha256-GjllM2YqxwvCsKC4xlYW/6f6IBUIhZMA67mtM82mEC0=";
 
-  description = "HTTP 1.1 webserver, serving static files and CGI/NPH";
+  meta.description = "HTTP 1.1 webserver, serving static files and CGI/NPH";
 
   outputs = [
     "bin"
@@ -46,5 +46,5 @@ skawarePackages.buildPackage {
     mv examples $doc/share/doc/tipidee/examples
   '';
 
-  broken = stdenv.hostPlatform.isDarwin;
+  meta.broken = stdenv.hostPlatform.isDarwin;
 }
diff --git a/pkgs/development/skaware-packages/utmps/default.nix b/pkgs/development/skaware-packages/utmps/default.nix
index d9253c37af9a..580ecb70fc4e 100644
--- a/pkgs/development/skaware-packages/utmps/default.nix
+++ b/pkgs/development/skaware-packages/utmps/default.nix
@@ -5,7 +5,9 @@ skawarePackages.buildPackage {
   version = "0.1.3.4";
   sha256 = "sha256-EtzBAq1qyB+BrsxJUHM9uU81CBlHBUubFHPKxckIELw=";
 
-  description = "Secure utmpx and wtmp implementation";
+  meta.description = "Secure utmpx and wtmp implementation";
+
+  buildInputs = [ skalibs ];
 
   configureFlags = [
     "--libdir=${placeholder "lib"}/lib"
