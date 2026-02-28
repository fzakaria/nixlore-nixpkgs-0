From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Sat, 28 Feb 2026 08:16:21 +0000
Message-ID: <494583.c3976649590@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3976649590
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For review purposes, here's a diff of the prior *package.nix* to the current (in this PR) *ceph.nix* because GitHub does display a different (much less useful) diff for the file.
Note that most of the file has been outright removed (patches and patched packages), but other things have moved to a separate file (like the python-env).
Just throwing this in here for convenience.

Ceph package diff
How to generate
Generated with:
```bash
# the latter blob hash can be replaced by the file in the tree to diff the most current one
git diff -w 0309d5af5d9564d64a7a1f686ec9407c4146ad50 89e1e6db01312fe23f408b398209a812f1f6e88b
```
You can get the blob hashes from the header in a diff:
```patch
diff --git a/pkgs/by-name/ce/ceph/arrow-cpp-19.nix b/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
deleted file mode 100644
index 549ca5e77f17..000000000000 <- these here are the blob hashes
--- a/pkgs/by-name/ce/ceph/arrow-cpp-19.nix
+++ /dev/null
```
(Note: there's a second collapsible HTML thing right above, easy to miss)
```patch
diff --git a/0309d5af5d9564d64a7a1f686ec9407c4146ad50 b/89e1e6db01312fe23f408b398209a812f1f6e88b
index 0309d5af5d95..89e1e6db0131 100644
--- a/0309d5af5d9564d64a7a1f686ec9407c4146ad50
+++ b/89e1e6db01312fe23f408b398209a812f1f6e88b
@@ -1,52 +1,31 @@
 {
   lib,
   stdenv,
-  runCommand,
-  fetchurl,
-  fetchFromGitHub,
-  fetchPypi,
-  fetchpatch2,
-  callPackage,
+  overrideScope,
+  ceph-meta,
+  ceph-src,
 
   # Build time
   autoconf,
   automake,
   cmake,
   ensureNewerSourcesHook,
-  # To see which `fmt` version Ceph upstream recommends, check its `src/fmt` submodule.
-  #
-  # Ceph does not currently build with `fmt_10`; see https://github.com/NixOS/nixpkgs/issues/281027#issuecomment-1899128557
-  # If we want to switch for that before upstream fixes it, use this patch:
-  # https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899648638
-  fmt_9,
+  fmt,
   git,
   libtool,
   makeWrapper,
   nasm,
   pkg-config,
   which,
-  openssl,
 
   # Tests
   nixosTests,
 
   # Runtime dependencies
 
-  # Remove once Ceph supports arrow-cpp >= 20, see:
-  # * https://tracker.ceph.com/issues/71269
-  # * https://github.com/NixOS/nixpkgs/issues/406306
-  ceph-arrow-cpp ? callPackage ./arrow-cpp-19.nix { },
+  arrow-cpp,
   babeltrace,
-  # Note when trying to upgrade boost:
-  # * When upgrading Ceph, it's recommended to check which boost version Ceph uses on Fedora,
-  #   and default to that.
-  # * The version that Ceph downloads if `-DWITH_SYSTEM_BOOST:BOOL=ON` is not given
-  #   is declared in `cmake/modules/BuildBoost.cmake` line `set(boost_version ...)`.
-  #
-  # If you want to upgrade to boost >= 1.86, you need a Ceph version that
-  # has this PR in:
-  #     https://github.com/ceph/ceph/pull/61312
-  boost183,
+  ceph-boost,
   bzip2,
   cryptsetup,
   cunit,
@@ -73,9 +52,9 @@
   oath-toolkit,
   openldap,
   parted,
-  python311, # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
+  ceph-python-env,
   rdkafka,
-  rocksdb,
+  ceph-rocksdb,
   snappy,
   openssh,
   sqlite,
@@ -84,9 +63,6 @@
   zlib,
   zstd,
 
-  # Dependencies of overridden Python dependencies, hopefully we can remove these soon.
-  rustPlatform,
-
   # Optional Dependencies
   curl ? null,
   expat ? null,
@@ -147,17 +123,6 @@ let
   optLibxfs = shouldUsePkg libxfs;
   optZfs = shouldUsePkg zfs;
 
-  # Downgrade rocksdb, 7.10 breaks ceph
-  rocksdb' = rocksdb.overrideAttrs {
-    version = "7.9.2";
-    src = fetchFromGitHub {
-      owner = "facebook";
-      repo = "rocksdb";
-      tag = "v7.9.2";
-      hash = "sha256-5P7IqJ14EZzDkbjaBvbix04ceGGdlWBuVFH/5dpD5VM=";
-    };
-  };
-
   hasRadosgw = optExpat != null && optCurl != null && optLibedit != null;
 
   # Malloc implementation (can be jemalloc, tcmalloc or null)
@@ -181,263 +146,25 @@ let
     none = [ ];
   };
 
-  getMeta = description: {
-    homepage = "https://ceph.io/en/";
-    inherit description;
-    license = with lib.licenses; [
-      lgpl21
-      gpl2Only
-      bsd3
-      mit
-      publicDomain
-    ];
-    maintainers = with lib.maintainers; [
-      adev
-      ak
-      johanot
-      krav
-      nh2
-      benaryorg
-    ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-  };
-
-  ceph-common =
-    with python.pkgs;
-    buildPythonPackage {
-      pname = "ceph-common";
-      format = "setuptools";
-      inherit src version;
-
-      sourceRoot = "ceph-${version}/src/python-common";
-
-      propagatedBuildInputs = [
-        pyyaml
-      ];
-
-      nativeCheckInputs = [
-        pytestCheckHook
-      ];
-
-      disabledTests = [
-        # requires network access
-        "test_valid_addr"
-      ];
-
-      meta = getMeta "Ceph common module for code shared by manager modules";
-    };
-
-  # Watch out for python <> boost compatibility
-  python = python311.override {
-    self = python;
-    packageOverrides =
-      self: super:
-      let
-        bcryptOverrideVersion = "4.0.1";
-      in
-      {
-        # Ceph does not support the following yet:
-        # * `bcrypt` > 4.0
-        # * `cryptography` > 40
-        # See:
-        # * https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602
-        # * Upstream issue: https://tracker.ceph.com/issues/63529
-        #   > Python Sub-Interpreter Model Used by ceph-mgr Incompatible With Python Modules Based on PyO3
-        # * Moved to issue: https://tracker.ceph.com/issues/64213
-        #   > MGR modules incompatible with later PyO3 versions - PyO3 modules may only be initialized once per interpreter process
-
-        bcrypt = super.bcrypt.overridePythonAttrs (old: rec {
-          pname = "bcrypt";
-          version = bcryptOverrideVersion;
-          src = fetchPypi {
-            inherit pname version;
-            hash = "sha256-J9N1kDrIJhz+QEf2cJ0W99GNObHskqr3KvmJVSplDr0=";
-          };
-          cargoRoot = "src/_bcrypt";
-          cargoDeps = rustPlatform.fetchCargoVendor {
-            inherit
-              pname
-              version
-              src
-              cargoRoot
-              ;
-            hash = "sha256-8PyCgh/rUO8uynzGdgylAsb5k55dP9fCnf40UOTCR/M=";
-          };
-        });
-
-        # We pin the older `cryptography` 40 here;
-        # this also forces us to pin other packages, see below
-        cryptography = self.callPackage ./old-python-packages/cryptography.nix { };
-
-        # This is the most recent version of `pyopenssl` that's still compatible with `cryptography` 40.
-        # See https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602
-        # and https://github.com/pyca/pyopenssl/blob/d9752e44127ba36041b045417af8a0bf16ec4f1e/CHANGELOG.rst#2320-2023-05-30
-        pyopenssl = super.pyopenssl.overridePythonAttrs (old: rec {
-          version = "23.1.1";
-          src = fetchPypi {
-            pname = "pyOpenSSL";
-            inherit version;
-            hash = "sha256-hBSYub7GFiOxtsR+u8AjZ8B9YODhlfGXkIF/EMyNsLc=";
-          };
-          disabledTests = old.disabledTests or [ ] ++ [
-            "test_export_md5_digest"
-          ];
-          disabledTestPaths = old.disabledTestPaths or [ ] ++ [
-            "tests/test_ssl.py"
-          ];
-          propagatedBuildInputs = old.propagatedBuildInputs or [ ] ++ [
-            self.flaky
-          ];
-          # hack: avoid building docs due to incompatibility with current sphinx
-          nativeBuildInputs = [ openssl ]; # old.nativeBuildInputs but without sphinx*
-          outputs = lib.filter (o: o != "doc") old.outputs;
-        });
-
-        # This is the most recent version of `trustme` that's still compatible with `cryptography` 40.
-        # See https://github.com/NixOS/nixpkgs/issues/359723
-        # and https://github.com/python-trio/trustme/commit/586f7759d5c27beb44da60615a71848eb2a5a490
-        trustme = self.callPackage ./old-python-packages/trustme.nix { };
-
-        fastapi = super.fastapi.overridePythonAttrs (old: {
-          # Flaky test:
-          #     ResourceWarning: Unclosed <MemoryObjectSendStream>
-          # Unclear whether it's flaky in general or only in this overridden package set.
-          doCheck = false;
-        });
-
-        # Ceph does not support `kubernetes` >= 19, see:
-        #     https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1900324090
-        kubernetes = super.kubernetes.overridePythonAttrs (old: rec {
-          version = "18.20.0";
-          src = fetchFromGitHub {
-            owner = "kubernetes-client";
-            repo = "python";
-            rev = "v${version}";
-            sha256 = "1sawp62j7h0yksmg9jlv4ik9b9i1a1w9syywc9mv8x89wibf5ql1";
-            fetchSubmodules = true;
-          };
-        });
-
-      };
-  };
-
-  boost' = boost183.override {
-    enablePython = true;
-    inherit python;
-  };
-
-  # TODO: split this off in build and runtime environment
-  ceph-python-env = python.withPackages (
-    ps: with ps; [
-      ceph-common
-
-      # build time
-      cython_0
-
-      # debian/control
-      bcrypt
-      cherrypy
-      influxdb
-      jinja2
-      kubernetes
-      natsort
-      numpy
-      pecan
-      prettytable
-      pyjwt
-      pyopenssl
-      python-dateutil
-      pyyaml
-      requests
-      routes
-      scikit-learn
-      scipy
-      setuptools
-      sphinx
-      virtualenv
-      werkzeug
-
-      # src/cephadm/zipapp-reqs.txt
-      markupsafe
-
-      # src/pybind/mgr/requirements-required.txt
-      cryptography
-      jsonpatch
-
-      # src/tools/cephfs/shell/setup.py
-      cmd2
-      colorama
-    ]
-  );
-  inherit (ceph-python-env.python) sitePackages;
-
-  version = "19.2.3";
-  src = fetchurl {
-    url = "https://download.ceph.com/tarballs/ceph-${version}.tar.gz";
-    hash = "sha256-zlgp28C81SZbaFJ4yvQk4ZgYz4K/aZqtcISTO8LscSU=";
-  };
 in
 stdenv.mkDerivation {
   pname = "ceph";
-  inherit src version;
-
-  patches = [
-    ./boost-1.85.patch
-
-    (fetchpatch2 {
-      name = "ceph-boost-1.86-uuid.patch";
-      url = "https://github.com/ceph/ceph/commit/01306208eac492ee0e67bff143fc32d0551a2a6f.patch?full_index=1";
-      hash = "sha256-OnDrr72inzGXXYxPFQevsRZImSvI0uuqFHqtFU2dPQE=";
-    })
-
-    # See:
-    # * <https://github.com/boostorg/python/issues/394>
-    # * <https://aur.archlinux.org/cgit/aur.git/commit/?h=ceph&id=8c5cc7d8deec002f7596b6d0860859a0a718f12b>
-    # * <https://github.com/ceph/ceph/pull/60999>
-    ./boost-1.86-PyModule.patch
-
-    (fetchpatch2 {
-      name = "ceph-cmake-4.patch";
-      url = "https://gitlab.alpinelinux.org/ashpool/aports/-/raw/d22b70eafe33c3daabe4eea6913c5be87d9463ad/community/ceph19/cpp_redis.patch";
-      hash = "sha256-wxPIsYt25CjXhJ6kmr/MXwFD58Sl4y4W+r9jAMND+uw=";
-    })
-
-    # See:
-    # * <https://github.com/ceph/ceph/pull/55560>
-    # * <https://github.com/ceph/ceph/pull/60575>
-    (fetchpatch2 {
-      name = "ceph-systemd-sans-cluster-name.patch";
-      url = "https://github.com/ceph/ceph/commit/5659920c7c128cb8d9552580dbe23dd167a56c31.patch?full_index=1";
-      hash = "sha256-Uch8ZghyTowUvSq0p/RxiVpdG1Yqlww9inpVksO6zyk=";
-    })
-    (fetchpatch2 {
-      name = "ceph-systemd-prefix.patch";
-      url = "https://github.com/ceph/ceph/commit/9b38df488d7101b02afa834ea518fd52076d582a.patch?full_index=1";
-      hash = "sha256-VcbJhCGTUdNISBd6P96Mm5M3fFVmZ8r7pMl+srQmnIQ=";
-    })
-    (fetchpatch2 {
-      name = "ceph-19.2.2-gcc15.patch";
-      url = "https://github.com/ceph/ceph/commit/830925f0dd196f920893b1947ae74171a202e825.patch";
-      hash = "sha256-bs+noyjiyAjwqfgSHDxdZJnZ/kptOOcz75KMqAaROpg=";
-    })
-  ];
+  inherit (ceph-src) version;
+  src = ceph-src;
 
   nativeBuildInputs = [
     autoconf # `autoreconf` is called, e.g. for `qatlib_ext`
     automake # `aclocal` is called, e.g. for `qatlib_ext`
     cmake
-    fmt_9
+    fmt
     git
     makeWrapper
     libtool # used e.g. for `qatlib_ext`
     nasm
     pkg-config
-    python
-    python.pkgs.python # for the toPythonPath function
-    python.pkgs.wrapPython
+    ceph-python-env
+    ceph-python-env.pkgs.python # for the toPythonPath function
+    ceph-python-env.pkgs.wrapPython
     which
     (ensureNewerSourcesHook { year = "1980"; })
     # for building docs/man-pages presumably
@@ -448,9 +175,9 @@ stdenv.mkDerivation {
   buildInputs =
     cryptoLibsMap.${cryptoStr}
     ++ [
-      ceph-arrow-cpp
+      arrow-cpp
       babeltrace
-      boost'
+      ceph-boost
       bzip2
       # Adding `ceph-python-env` here adds the env's `site-packages` to `PYTHONPATH` during the build.
       # This is important, otherwise the build system may not find the Python deps and then
@@ -479,7 +206,7 @@ stdenv.mkDerivation {
       optYasm
       parted # according to `debian/control` file, used by `src/ceph-volume/ceph_volume/util/disk.py`
       rdkafka
-      rocksdb'
+      ceph-rocksdb
       snappy
       openssh # according to `debian/control` file, `ssh` command used by `cephadm`
       sqlite
@@ -509,6 +236,8 @@ stdenv.mkDerivation {
       optLibedit
     ];
 
+  inherit (ceph-python-env) sitePackages;
+
   # Picked up, amongst others, by `wrapPythonPrograms`.
   pythonPath = [
     ceph-python-env
@@ -530,10 +259,10 @@ stdenv.mkDerivation {
     unset AS
 
     substituteInPlace src/common/module.c \
-      --replace "char command[128];" "char command[256];" \
-      --replace "/sbin/modinfo"  "${kmod}/bin/modinfo" \
-      --replace "/sbin/modprobe" "${kmod}/bin/modprobe" \
-      --replace "/bin/grep" "${gnugrep}/bin/grep"
+      --replace-fail "char command[128];" "char command[256];" \
+      --replace-fail "/sbin/modinfo"  "${kmod}/bin/modinfo" \
+      --replace-fail "/sbin/modprobe" "${kmod}/bin/modprobe" \
+      --replace-fail "/bin/grep" "${gnugrep}/bin/grep"
 
     # Patch remount to use full path to mount(8), otherwise ceph-fuse fails when run
     # from a systemd unit for example.
@@ -548,7 +277,7 @@ stdenv.mkDerivation {
        --replace-fail "GETOPT=getopt" "GETOPT=${getopt}/bin/getopt"
 
     # The install target needs to be in PYTHONPATH for "*.pth support" check to succeed
-    export PYTHONPATH=$PYTHONPATH:$lib/${sitePackages}:$out/${sitePackages}
+    export PYTHONPATH=$PYTHONPATH:$lib/$sitePackages:$out/$sitePackages
     patchShebangs src/
   '';
 
@@ -618,18 +347,18 @@ stdenv.mkDerivation {
     ! grep -F -r 'GETOPT=getopt' $out
     ! grep -F -r 'GETOPT=/usr/local/bin/getopt' $out
 
-    mkdir -p $client/{bin,etc,${sitePackages},share/bash-completion/completions}
+    mkdir -p $client/{bin,etc,$sitePackages,share/bash-completion/completions}
     cp -r $out/bin/{ceph,.ceph-wrapped,rados,rbd,rbdmap} $client/bin
     cp -r $out/bin/ceph-{authtool,conf,dencoder,rbdnamer,syn} $client/bin
     cp -r $out/bin/rbd-replay* $client/bin
     cp -r $out/sbin/mount.ceph $client/bin
     cp -r $out/sbin/mount.fuse.ceph $client/bin
     ln -s bin $client/sbin
-    cp -r $out/${sitePackages}/* $client/${sitePackages}
+    cp -r $out/$sitePackages/* $client/$sitePackages
     cp -r $out/etc/bash_completion.d $client/share/bash-completion/completions
     # wrapPythonPrograms modifies .ceph-wrapped, so lets just update its paths
-    substituteInPlace $client/bin/ceph          --replace $out $client
-    substituteInPlace $client/bin/.ceph-wrapped --replace $out $client
+    substituteInPlace $client/bin/ceph          --replace-fail $out $client
+    substituteInPlace $client/bin/.ceph-wrapped --replace-fail $out $client
   '';
 
   outputs = [
@@ -646,12 +375,13 @@ stdenv.mkDerivation {
   # Takes 7+h to build with 2 cores.
   requiredSystemFeatures = [ "big-parallel" ];
 
-  meta = getMeta "Distributed storage system";
+  meta = ceph-meta "Distributed storage system";
 
   passthru = {
-    inherit version;
-    inherit python; # to be able to test our overridden packages above individually with `nix-build -A`
-    arrow-cpp = ceph-arrow-cpp;
+    inherit (ceph-src) version;
+    inherit overrideScope;
+    inherit arrow-cpp;
+    pythonEnv = ceph-python-env;
     tests = {
       inherit (nixosTests)
         ceph-multi-node
```
