From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] botan3: move to by-name
Date: Thu, 25 Sep 2025 23:51:22 +0000
Message-ID: <446190.patch.98a16089ef58@nixpkgs.nixlore.dev>
In-Reply-To: <446190@nixpkgs.nixlore.dev>
References: <446190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446190/commits/98a16089ef58d31311fdc177fdf07189658b3fb8
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/botan3/package.nix           | 165 ++++++++++++++++++
 pkgs/development/libraries/botan/default.nix | 171 -------------------
 pkgs/top-level/all-packages.nix              |   7 -
 3 files changed, 165 insertions(+), 178 deletions(-)
 create mode 100644 pkgs/by-name/bo/botan3/package.nix
 delete mode 100644 pkgs/development/libraries/botan/default.nix

diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
new file mode 100644
index 000000000000..7a52f1d1b89b
--- /dev/null
+++ b/pkgs/by-name/bo/botan3/package.nix
@@ -0,0 +1,165 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  fetchurl,
+  pkgsStatic,
+  python3,
+  docutils,
+  bzip2,
+  zlib,
+  jitterentropy,
+  darwin,
+  esdm,
+  tpm2-tss,
+  static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
+  windows,
+
+  # build ESDM RNG plugin
+  withEsdm ? false,
+  # useful, but have to disable tests for now, as /dev/tpmrm0 is not accessible
+  withTpm2 ? false,
+  policy ? null,
+}:
+
+assert lib.assertOneOf "policy" policy [
+  # no explicit policy is given. The defaults by the library are used
+  null
+  # only allow BSI approved algorithms, FFI and SHAKE for XMSS
+  "bsi"
+  # only allow NIST approved algorithms in FIPS 140
+  "fips140"
+  # only allow "modern" algorithms
+  "modern"
+];
+
+let
+  stdenv' = if static then buildPackages.libxccStdenv else stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
+  version = "3.9.0";
+  pname = "botan";
+
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+  strictDeps = true;
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "http://botan.randombit.net/releases/Botan-${finalAttrs.version}.tar.xz";
+    hash = "sha256-jD8oS1jd1C6OQ+n6hqcSnYfqfD93aoDT2mPsIHIrCIM=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    docutils
+  ];
+
+  buildInputs = [
+    bzip2
+    zlib
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && withTpm2) [
+    tpm2-tss
+  ]
+  ++ lib.optionals (lib.versionAtLeast finalAttrs.version "3.6.0" && !stdenv.hostPlatform.isMinGW) [
+    jitterentropy
+  ]
+  ++
+    lib.optionals
+      (lib.versionAtLeast finalAttrs.version "3.7.0" && withEsdm && !stdenv.hostPlatform.isMinGW)
+      [
+        esdm
+      ]
+  ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
+    windows.pthreads
+  ];
+
+  buildTargets = [
+    "cli"
+  ]
+  ++ lib.optionals finalAttrs.finalPackage.doCheck [ "tests" ]
+  ++ lib.optionals static [ "static" ]
+  ++ lib.optionals (!static) [ "shared" ];
+
+  botanConfigureFlags = [
+    "--prefix=${placeholder "out"}"
+    "--bindir=${placeholder "bin"}/bin"
+    "--docdir=${placeholder "doc"}/share/doc"
+    "--mandir=${placeholder "man"}/share/man"
+    "--no-install-python-module"
+    "--build-targets=${lib.concatStringsSep "," finalAttrs.buildTargets}"
+    "--with-bzip2"
+    "--with-zlib"
+    "--with-rst2man"
+    "--cpu=${stdenv.hostPlatform.parsed.cpu.name}"
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    "--cc=clang"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && withTpm2) [
+    "--with-tpm2"
+  ]
+  ++ lib.optionals (lib.versionAtLeast finalAttrs.version "3.6.0" && !stdenv.hostPlatform.isMinGW) [
+    "--enable-modules=jitter_rng"
+  ]
+  ++
+    lib.optionals
+      (lib.versionAtLeast finalAttrs.version "3.7.0" && withEsdm && !stdenv.hostPlatform.isMinGW)
+      [
+        "--enable-modules=esdm_rng"
+      ]
+  ++ lib.optionals (lib.versionAtLeast finalAttrs.version "3.8.0" && policy != null) [
+    "--module-policy=${policy}"
+  ]
+  ++ lib.optionals (lib.versionAtLeast finalAttrs.version "3.8.0" && policy == "bsi") [
+    "--enable-module=ffi"
+    "--enable-module=shake"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
+    "--os=mingw"
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+    python configure.py ''${botanConfigureFlags[@]}
+    runHook postConfigure
+  '';
+
+  preInstall = ''
+    if [ -d src/scripts ]; then
+      patchShebangs src/scripts
+    fi
+  '';
+
+  postInstall = ''
+    cd "$out"/lib/pkgconfig
+    ln -s botan-*.pc botan.pc || true
+  '';
+
+  doCheck = true;
+
+  passthru.tests = {
+    static = pkgsStatic.botan3;
+  };
+
+  meta = with lib; {
+    description = "Cryptographic algorithms library";
+    homepage = "https://botan.randombit.net";
+    mainProgram = "botan";
+    maintainers = with maintainers; [
+      raskin
+      thillux
+      nikstur
+    ];
+    platforms = platforms.unix ++ platforms.windows;
+    license = licenses.bsd2;
+  };
+})
diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
deleted file mode 100644
index 03f0f0918412..000000000000
--- a/pkgs/development/libraries/botan/default.nix
+++ /dev/null
@@ -1,171 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkgsStatic,
-  python3,
-  docutils,
-  bzip2,
-  zlib,
-  jitterentropy,
-  darwin,
-  esdm,
-  tpm2-tss,
-  static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
-  windows,
-
-  # build ESDM RNG plugin
-  withEsdm ? false,
-  # useful, but have to disable tests for now, as /dev/tpmrm0 is not accessible
-  withTpm2 ? false,
-  policy ? null,
-}:
-
-assert lib.assertOneOf "policy" policy [
-  # no explicit policy is given. The defaults by the library are used
-  null
-  # only allow BSI approved algorithms, FFI and SHAKE for XMSS
-  "bsi"
-  # only allow NIST approved algorithms in FIPS 140
-  "fips140"
-  # only allow "modern" algorithms
-  "modern"
-];
-
-let
-  common =
-    {
-      version,
-      hash,
-      patches ? [ ],
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "botan";
-      inherit version;
-
-      __structuredAttrs = true;
-      enableParallelBuilding = true;
-      strictDeps = true;
-
-      outputs = [
-        "bin"
-        "out"
-        "dev"
-        "doc"
-        "man"
-      ];
-
-      src = fetchurl {
-        url = "http://botan.randombit.net/releases/Botan-${finalAttrs.version}.tar.xz";
-        inherit hash;
-      };
-
-      inherit patches;
-
-      nativeBuildInputs = [
-        python3
-        docutils
-      ];
-
-      buildInputs = [
-        bzip2
-        zlib
-      ]
-      ++ lib.optionals (stdenv.hostPlatform.isLinux && withTpm2) [
-        tpm2-tss
-      ]
-      ++ lib.optionals (lib.versionAtLeast version "3.6.0" && !stdenv.hostPlatform.isMinGW) [
-        jitterentropy
-      ]
-      ++ lib.optionals (lib.versionAtLeast version "3.7.0" && withEsdm && !stdenv.hostPlatform.isMinGW) [
-        esdm
-      ]
-      ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
-        windows.pthreads
-      ];
-
-      buildTargets = [
-        "cli"
-      ]
-      ++ lib.optionals finalAttrs.finalPackage.doCheck [ "tests" ]
-      ++ lib.optionals static [ "static" ]
-      ++ lib.optionals (!static) [ "shared" ];
-
-      botanConfigureFlags = [
-        "--prefix=${placeholder "out"}"
-        "--bindir=${placeholder "bin"}/bin"
-        "--docdir=${placeholder "doc"}/share/doc"
-        "--mandir=${placeholder "man"}/share/man"
-        "--no-install-python-module"
-        "--build-targets=${lib.concatStringsSep "," finalAttrs.buildTargets}"
-        "--with-bzip2"
-        "--with-zlib"
-        "--with-rst2man"
-        "--cpu=${stdenv.hostPlatform.parsed.cpu.name}"
-      ]
-      ++ lib.optionals stdenv.cc.isClang [
-        "--cc=clang"
-      ]
-      ++ lib.optionals (stdenv.hostPlatform.isLinux && withTpm2) [
-        "--with-tpm2"
-      ]
-      ++ lib.optionals (lib.versionAtLeast version "3.6.0" && !stdenv.hostPlatform.isMinGW) [
-        "--enable-modules=jitter_rng"
-      ]
-      ++ lib.optionals (lib.versionAtLeast version "3.7.0" && withEsdm && !stdenv.hostPlatform.isMinGW) [
-        "--enable-modules=esdm_rng"
-      ]
-      ++ lib.optionals (lib.versionAtLeast version "3.8.0" && policy != null) [
-        "--module-policy=${policy}"
-      ]
-      ++ lib.optionals (lib.versionAtLeast version "3.8.0" && policy == "bsi") [
-        "--enable-module=ffi"
-        "--enable-module=shake"
-      ]
-      ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
-        "--os=mingw"
-      ];
-
-      configurePhase = ''
-        runHook preConfigure
-        python configure.py ''${botanConfigureFlags[@]}
-        runHook postConfigure
-      '';
-
-      preInstall = ''
-        if [ -d src/scripts ]; then
-          patchShebangs src/scripts
-        fi
-      '';
-
-      postInstall = ''
-        cd "$out"/lib/pkgconfig
-        ln -s botan-*.pc botan.pc || true
-      '';
-
-      doCheck = true;
-
-      passthru.tests = {
-        static = pkgsStatic.botan3;
-      };
-
-      meta = with lib; {
-        description = "Cryptographic algorithms library";
-        homepage = "https://botan.randombit.net";
-        mainProgram = "botan";
-        maintainers = with maintainers; [
-          raskin
-          thillux
-          nikstur
-        ];
-        platforms = platforms.unix ++ platforms.windows;
-        license = licenses.bsd2;
-      };
-    });
-in
-{
-  botan3 = common {
-    version = "3.9.0";
-    hash = "sha256-jD8oS1jd1C6OQ+n6hqcSnYfqfD93aoDT2mPsIHIrCIM=";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 860d0312cc45..5882db3d8534 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7007,13 +7007,6 @@ with pkgs;
 
   boost = boost187;
 
-  inherit
-    (callPackages ../development/libraries/botan {
-      # botan3 only sensibly works with libcxxStdenv when building static binaries
-      stdenv = if stdenv.hostPlatform.isStatic then buildPackages.libcxxStdenv else stdenv;
-    })
-    botan3
-    ;
   botanEsdm = botan3.override { withEsdm = true; };
 
   c-ares = callPackage ../development/libraries/c-ares { };
