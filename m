From: "ui-1" <134524800+ui-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] curl-impersonate: 1.5.6 -> 2.1.0
Date: Tue, 18 Aug 2026 20:16:53 +0000
Message-ID: <554045.patch.6bab5512fdbb@nixpkgs.nixlore.dev>
In-Reply-To: <554045@nixpkgs.nixlore.dev>
References: <554045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554045/commits/6bab5512fdbbfa36441128f1bf91240a3df5e226
X-GitHub-Login: ui-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/curl-impersonate.nix              |  93 ++++---
 .../darwin-libidn2-linker-flags.patch         |  17 ++
 pkgs/by-name/cu/curl-impersonate/deps.nix     |  27 +--
 pkgs/by-name/cu/curl-impersonate/package.nix  | 228 ++++++------------
 pkgs/by-name/cu/curl-impersonate/update.sh    | 110 ++++-----
 5 files changed, 196 insertions(+), 279 deletions(-)
 create mode 100644 pkgs/by-name/cu/curl-impersonate/darwin-libidn2-linker-flags.patch

diff --git a/nixos/tests/curl-impersonate.nix b/nixos/tests/curl-impersonate.nix
index cbb31572c254..d18fa665acee 100644
--- a/nixos/tests/curl-impersonate.nix
+++ b/nixos/tests/curl-impersonate.nix
@@ -9,7 +9,7 @@
     2. Spins up an nghttpd2 server to test client HTTP/2 headers against
        known-good headers
 
-    See https://github.com/lwthiker/curl-impersonate/tree/main/tests/signatures
+    See https://github.com/lexiforest/curl-impersonate/tree/main/tests/signatures
     for details.
 
   Notes:
@@ -22,18 +22,20 @@
     - We started skipping the test_http2_headers test due to log format differences
       between the nghttpd2 version in nixpkgs and the outdated one curl-impersonate
       uses upstream for its tests.
+    - test_http3_fingerprint is skipped because it requires connecting to
+      third-party endpoint (fp.impersonate.pro) which isn't reachable from the test VM
 */
-
-{ pkgs, lib, ... }:
+{ config, lib, ... }:
 let
+  pkgs = config.node.pkgs;
+
   # Update with domains in TestImpersonate.TEST_URLS if needed from:
-  # https://github.com/lwthiker/curl-impersonate/blob/main/tests/test_impersonate.py
+  # https://github.com/lexiforest/curl-impersonate/blob/main/tests/test_impersonate.py
   domains = [
     "www.wikimedia.org"
     "www.wikipedia.org"
     "www.mozilla.org"
     "www.apache.org"
-    "www.kernel.org"
     "git-scm.com"
   ];
 
@@ -92,7 +94,12 @@ let
           }
           ''
             mkdir -p $out/bin
-            $CC -Wall -Werror -o $out/bin/minicurl ${pkgs.curl-impersonate.src}/tests/minicurl.c `curl-config --libs`
+            sed -e 's/opts->local_port_end - opts->local_port_start);/(long)(opts->local_port_end - opts->local_port_start));/' \
+                -e 's/^\( *\)opts->local_port_start);/\1(long)opts->local_port_start);/' \
+                -e 's/CURLOPT_SSL_VERIFYPEER, 0)/CURLOPT_SSL_VERIFYPEER, 0L)/' \
+                -e 's/CURLOPT_SSL_VERIFYHOST, 0)/CURLOPT_SSL_VERIFYHOST, 0L)/' \
+                ${pkgs.curl-impersonate.src}/tests/minicurl.c > minicurl.c
+            $CC -Wall -Werror -o $out/bin/minicurl minicurl.c `curl-config --libs`
           '';
     in
     pkgs.writeShellScript "curl-impersonate-test" ''
@@ -127,50 +134,42 @@ let
 
       # Run tests
       cd tests
-      pytest . --install-dir ../usr --capture-interface eth1 --exitfirst -k 'not test_http2_headers'
+      pytest . --install-dir ../usr --capture-interface eth1 --exitfirst -k 'not test_http2_headers and not test_http3_fingerprint'
     '';
 in
 {
   name = "curl-impersonate";
 
   meta = {
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      ui-1
+    ];
   };
 
   nodes = {
-    web =
-      {
-        nodes,
-        pkgs,
-        lib,
-        config,
-        ...
-      }:
-      {
-        networking.firewall.allowedTCPPorts = [
-          80
-          443
-        ];
-
-        services = {
-          nginx = {
-            enable = true;
-            virtualHosts."curl-impersonate.nixos.test" = {
-              default = true;
-              addSSL = true;
-              sslCertificate = "${tls-certs}/cert.pem";
-              sslCertificateKey = "${tls-certs}/key.pem";
-            };
+    web = { ... }: {
+      networking.firewall.allowedTCPPorts = [
+        80
+        443
+      ];
+
+      services = {
+        nginx = {
+          enable = true;
+          virtualHosts."curl-impersonate.nixos.test" = {
+            default = true;
+            addSSL = true;
+            sslCertificate = "${tls-certs}/cert.pem";
+            sslCertificateKey = "${tls-certs}/key.pem";
           };
         };
       };
+    };
 
     curl =
       {
         nodes,
-        pkgs,
         lib,
-        config,
         ...
       }:
       {
@@ -182,22 +181,20 @@ in
       };
   };
 
-  testScript =
-    { nodes, ... }:
-    ''
-      start_all()
+  testScript = { ... }: ''
+    start_all()
 
-      with subtest("Wait for network"):
-          web.systemctl("start network-online.target")
-          curl.systemctl("start network-online.target")
-          web.wait_for_unit("network-online.target")
-          curl.wait_for_unit("network-online.target")
+    with subtest("Wait for network"):
+        web.systemctl("start network-online.target")
+        curl.systemctl("start network-online.target")
+        web.wait_for_unit("network-online.target")
+        curl.wait_for_unit("network-online.target")
 
-      with subtest("Wait for web server"):
-          web.wait_for_unit("nginx.service")
-          web.wait_for_open_port(443)
+    with subtest("Wait for web server"):
+        web.wait_for_unit("nginx.service")
+        web.wait_for_open_port(443)
 
-      with subtest("Run curl-impersonate tests"):
-          curl.succeed("${curl-impersonate-test}")
-    '';
+    with subtest("Run curl-impersonate tests"):
+        curl.succeed("${curl-impersonate-test}")
+  '';
 }
diff --git a/pkgs/by-name/cu/curl-impersonate/darwin-libidn2-linker-flags.patch b/pkgs/by-name/cu/curl-impersonate/darwin-libidn2-linker-flags.patch
new file mode 100644
index 000000000000..a0d02b7a65b0
--- /dev/null
+++ b/pkgs/by-name/cu/curl-impersonate/darwin-libidn2-linker-flags.patch
@@ -0,0 +1,17 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index f7c4d67..89ac386 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -503,6 +503,12 @@ endif()
+ if(CMAKE_MSVC_RUNTIME_LIBRARY)
+   list(APPEND _curl_platform_flags "-DCMAKE_MSVC_RUNTIME_LIBRARY=${CMAKE_MSVC_RUNTIME_LIBRARY}")
+ endif()
++if(APPLE AND USE_LIBIDN2)
++  set(_curl_exe_linker_flags "${CMAKE_EXE_LINKER_FLAGS} -liconv")
++  set(_curl_shared_linker_flags "${CMAKE_SHARED_LINKER_FLAGS} -liconv")
++  list(APPEND _curl_platform_flags "-DCMAKE_EXE_LINKER_FLAGS=${_curl_exe_linker_flags}")
++  list(APPEND _curl_platform_flags "-DCMAKE_SHARED_LINKER_FLAGS=${_curl_shared_linker_flags}")
++endif()
+ if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
+   # Static BoringSSL is C++. Retain its runtime even when link flags are
+   # evaluated before the OpenSSL archives.
diff --git a/pkgs/by-name/cu/curl-impersonate/deps.nix b/pkgs/by-name/cu/curl-impersonate/deps.nix
index 8e5a7b54197d..0764c5832ad3 100644
--- a/pkgs/by-name/cu/curl-impersonate/deps.nix
+++ b/pkgs/by-name/cu/curl-impersonate/deps.nix
@@ -1,10 +1,8 @@
 # Generated by update.sh
-{ fetchurl }:
-
-{
-  "curl-8_15_0.tar.gz" = fetchurl {
-    url = "https://github.com/curl/curl/archive/curl-8_15_0.tar.gz";
-    hash = "sha256-KTfK3eAHqjpSoXwhrJFT6gVHAPN5JtHZZgK/B+iIyEc=";
+{ fetchurl }: {
+  "curl-8_21_0.tar.gz" = fetchurl {
+    url = "https://github.com/curl/curl/archive/curl-8_21_0.tar.gz";
+    hash = "sha256-7HU6pvQIo8qfDW1fendBeuzRVE2xPAOuXUQ2Er82c2Q=";
   };
 
   "brotli-1.2.0.tar.gz" = fetchurl {
@@ -12,9 +10,9 @@
     hash = "sha256-gWyW6Ojxk7QBUdrX6P83sSIdAZ28ucNc0/rb/mR33+w=";
   };
 
-  "boringssl-673e61fc215b178a90c0e67858bbf162c8158993.zip" = fetchurl {
-    url = "https://github.com/google/boringssl/archive/673e61fc215b178a90c0e67858bbf162c8158993.zip";
-    hash = "sha256-7bfWHo3j95EHAXJyPuQfvFUPtVCAzbGHu0oF5g4FmiI=";
+  "boringssl-156c7b75ae9b8c3b3f847acf264f17594c3859fb.zip" = fetchurl {
+    url = "https://github.com/google/boringssl/archive/156c7b75ae9b8c3b3f847acf264f17594c3859fb.zip";
+    hash = "sha256-RQ4WmyhGl8bq/lI8t2efQiH74aCZP3c6VmwzsYh2KEQ=";
   };
 
   "nghttp2-1.63.0.tar.bz2" = fetchurl {
@@ -37,14 +35,9 @@
     hash = "sha256-mpOyt9/ax3zrpaVYpYDnRmfdb+3kWFuR7vtg8Dty3yM=";
   };
 
-  "zstd-1.5.6.tar.gz" = fetchurl {
-    url = "https://github.com/facebook/zstd/releases/download/v1.5.6/zstd-1.5.6.tar.gz";
-    hash = "sha256-jCngbPQqrMHq/EB3ri7Gxvy5amJhV+BZPV6Co0/UA8E=";
-  };
-
-  "libunistring-1.1.tar.gz" = fetchurl {
-    url = "https://ftp.gnu.org/gnu/libunistring/libunistring-1.1.tar.gz";
-    hash = "sha256-oiUr7uyDCsREufaNazitiD2xmRnbNbUiIs+CfDhb22o=";
+  "zstd-1.5.7.tar.gz" = fetchurl {
+    url = "https://github.com/facebook/zstd/releases/download/v1.5.7/zstd-1.5.7.tar.gz";
+    hash = "sha256-6zPlH0mhXgI5UM14Jcp0pKK0Pbg1SCWsJPwbfuCeb6M=";
   };
 
   "libidn2-2.3.7.tar.gz" = fetchurl {
diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
index bc97666dd282..6b3bdb4631a7 100644
--- a/pkgs/by-name/cu/curl-impersonate/package.nix
+++ b/pkgs/by-name/cu/curl-impersonate/package.nix
@@ -1,35 +1,22 @@
 {
   lib,
   stdenv,
-  darwin,
   fetchFromGitHub,
   callPackage,
-  buildGoModule,
   installShellFiles,
   buildPackages,
-  c-ares,
-  zlib,
-  zstd,
-  sqlite,
   cmake,
-  python3,
   ninja,
-  perl,
   pkg-config,
   autoconf,
   automake,
   libtool,
-  cctools,
-  cacert,
   unzip,
-  go,
-  p11-kit,
   nixosTests,
-  c-aresSupport ? false,
 }:
 stdenv.mkDerivation rec {
   pname = "curl-impersonate";
-  version = "1.5.6";
+  version = "2.1.0";
 
   outputs = [
     "out"
@@ -40,13 +27,9 @@ stdenv.mkDerivation rec {
     owner = "lexiforest";
     repo = "curl-impersonate";
     tag = "v${version}";
-    hash = "sha256-t4fdTp/pb00dcuelvvZyN7ZdgLoQt3nbYXU9sW9jlS8=";
+    hash = "sha256-gN4TD+WxQM2eJofHsOHA/JpH6bQ8CI3VUTPL8NuySn4=";
   };
 
-  # Disable blanket -Werror to fix build on `gcc-13` related to minor
-  # warnings on `boringssl`.
-  env.NIX_CFLAGS_COMPILE = "-Wno-error";
-
   separateDebugInfo = true;
   strictDeps = true;
   __structuredAttrs = true;
@@ -55,162 +38,101 @@ stdenv.mkDerivation rec {
     buildPackages.stdenv.cc
   ];
 
-  nativeBuildInputs =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      # Must come first so that it shadows the 'libtool' command but leaves 'libtoolize'
-      cctools
-    ]
-    ++ [
-      installShellFiles
-      cmake
-      python3
-      python3.pythonOnBuildForHost.pkgs.gyp
-      ninja
-      perl
-      pkg-config
-      autoconf
-      automake
-      libtool
-      unzip
-      go
-    ];
-
-  buildInputs = [
-    zlib
-    zstd
-    sqlite
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.ICU
-  ];
-
-  configureFlags = [
-    "--with-ca-bundle=${
-      if stdenv.hostPlatform.isDarwin then "/etc/ssl/cert.pem" else "/etc/ssl/certs/ca-certificates.crt"
-    }"
-    "--with-ca-path=${cacert}/etc/ssl/certs"
+  nativeBuildInputs = [
+    installShellFiles
+    cmake
+    ninja
+    pkg-config
+    autoconf
+    automake
+    libtool
+    unzip
   ];
 
-  buildFlags = [ "build" ];
-  checkTarget = "checkbuild";
-  installTargets = [ "install" ];
-
-  doCheck = true;
-
-  dontUseCmakeConfigure = true;
-  dontUseNinjaBuild = true;
-  dontUseNinjaInstall = true;
-  dontUseNinjaCheck = true;
-
-  postUnpack =
-    lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: dep: "ln -sT ${dep.outPath} ${src.name}/${name}") (
-        lib.filterAttrs (n: v: v ? outPath) passthru.deps
-      )
-    )
-    + ''
-
-      curltar=$(realpath -s ${src.name}/curl-*.tar.gz)
+  # Upstream CMake build wants its own specific versions of
+  # zlib, zstd, brotli, nghttp2, ngtcp2, nghttp3, boringssl.
+  # These come from passthru.deps, instead of buildInputs.
 
-      pushd "$(mktemp -d)"
-
-      tar -xf "$curltar"
-
-      pushd curl-curl-*/
-      patchShebangs scripts
-      popd
+  cmakeFlags =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      "-DCURL_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # This fork's CMakeLists sets USE_APPLE_IDN=ON expecting curl to use Apple's IDN support.
+      # This however results in no IDN at all in the built binary (none listed in -V)? Force to
+      # use libidn instead, this needs the -liconv in postPatch below
+      "-DUSE_LIBIDN2=ON"
+    ];
 
-      rm "$curltar"
-      tar -czf "$curltar" .
+  patches = [
+    ./darwin-libidn2-linker-flags.patch
+  ];
 
-      popd
+  postPatch =
+    let
+      localDep = name: "file://${passthru.deps.${name}}";
+    in
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'URL "''${ZLIB_URL}"' 'URL "${localDep "zlib-1.3.1.tar.gz"}"' \
+        --replace-fail 'URL "''${ZSTD_URL}"' 'URL "${localDep "zstd-1.5.7.tar.gz"}"' \
+        --replace-fail 'URL "''${BROTLI_URL}"' 'URL "${localDep "brotli-1.2.0.tar.gz"}"' \
+        --replace-fail 'URL "''${BORINGSSL_URL}"' 'URL "${localDep "boringssl-156c7b75ae9b8c3b3f847acf264f17594c3859fb.zip"}"' \
+        --replace-fail 'URL "''${NGHTTP2_URL}"' 'URL "${localDep "nghttp2-1.63.0.tar.bz2"}"' \
+        --replace-fail 'URL "''${NGTCP2_URL}"' 'URL "${localDep "ngtcp2-1.20.0.tar.bz2"}"' \
+        --replace-fail 'URL "''${NGHTTP3_URL}"' 'URL "${localDep "nghttp3-1.15.0.tar.bz2"}"' \
+        --replace-fail 'URL "''${CURL_URL}"' 'URL "${localDep "curl-8_21_0.tar.gz"}"'
+
+      substituteInPlace scripts/build-libidn2.sh \
+        --replace-fail '[ -f "$archive" ] || curl -L "$libidn2_url" -o "$archive"' \
+          '[ -f "$archive" ] || cp ${passthru.deps."libidn2-2.3.7.tar.gz"} "$archive"'
     '';
 
-  postPatch = ''
-    substituteInPlace Makefile.in \
-      --replace-fail "-lc++" "-lstdc++"
-
-    ${lib.optionalString c-aresSupport ''
-      substituteInPlace Makefile.in \
-        --replace-fail \
-          'config_flags="$$config_flags --enable-ipv6";' \
-          'config_flags="$$config_flags --enable-ipv6"; config_flags="$$config_flags --enable-ares=${lib.getDev c-ares}";'
-    ''}
+  preConfigure = ''
+    # Prebuild libidn2 (statically, with bundled libunistring) offline,
+    # matching `make prepare-libidn2`.
+    BUILD_DIR="$PWD/build" ./scripts/build-libidn2.sh
   '';
 
-  preConfigure = ''
-    export GOCACHE=$TMPDIR/go-cache
-    export GOPATH=$TMPDIR/go
-    export GOPROXY=file://${passthru.boringssl-go-modules}
-    export GOSUMDB=off
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib $dev/include
+    install -Dm755 deps/build/curl/src/curl-impersonate $out/bin/curl-impersonate
+    cp -P deps/build/curl/lib/libcurl-impersonate.* $out/lib/
+    cp -r deps/src/curl/include/curl $dev/include/curl
+    install -Dm755 -t $out/bin ../bin/curl_*
 
-    # Need to get value of $out for this flag
-    configureFlagsArray+=("--with-libnssckbi=$out/lib")
+    runHook postInstall
   '';
 
   postInstall = ''
-    # Remove vestigial *-config script
-    rm $out/bin/curl-impersonate-config
-
-    # Patch all shebangs of installed scripts
     patchShebangs $out/bin
-
-    # Install headers
-    make -C curl-*/include install
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # Patch completion names
-    substituteInPlace curl-*/scripts/Makefile \
-      --replace-fail "_curl" "_curl-impersonate" \
-      --replace-fail "curl.fish" "curl-impersonate.fish"
-
-    # Install completions
-    make -C curl-*/scripts install
   '';
 
-  preFixup =
-    let
-      libext = stdenv.hostPlatform.extensions.sharedLibrary;
-    in
-    # sh
-    ''
-      # If libnssckbi.so is needed, link libnssckbi.so without needing nss in closure
-      if grep -F nssckbi $out/lib/libcurl-impersonate${libext} &>/dev/null; then
-        ln -s ${p11-kit}/lib/pkcs11/p11-kit-trust${libext} $out/lib/libnssckbi${libext}
-        ${lib.optionalString stdenv.hostPlatform.isElf ''
-          patchelf --add-needed libnssckbi${libext} $out/lib/libcurl-impersonate${libext}
-        ''}
-      fi
-
-      # installPhase already installs curl headers in $dev, better to override those
-      rm -rf "$dev/include/curl"
-    '';
+  installCheckPhase = ''
+    runHook preInstallCheck
 
-  disallowedReferences = [ go ];
+    version_output=$($out/bin/curl-impersonate -V)
+    echo "$version_output"
+    echo "$version_output" | grep -q zlib
+    echo "$version_output" | grep -q zstd
+    echo "$version_output" | grep -q brotli
+    echo "$version_output" | grep -q nghttp2
+    echo "$version_output" | grep -q BoringSSL
+    echo "$version_output" | grep -q IDN
+
+    runHook postInstallCheck
+  '';
+
+  doInstallCheck = true;
 
   passthru = {
     deps = callPackage ./deps.nix { };
 
     updateScript = ./update.sh;
 
-    # Find the correct boringssl source file
-    boringssl-source = builtins.head (
-      lib.attrValues (lib.filterAttrs (name: _: lib.strings.hasPrefix "boringssl-" name) passthru.deps)
-    );
-    boringssl-go-modules =
-      (buildGoModule {
-        inherit (passthru.boringssl-source) name;
-
-        src = passthru.boringssl-source;
-        vendorHash = "sha256-HepiJhj7OsV7iQHlM2yi5BITyAM04QqWRX28Rj7sRKk=";
-
-        nativeBuildInputs = [ unzip ];
-
-        proxyVendor = true;
-      }).goModules;
-
     inherit src;
-
     tests = { inherit (nixosTests) curl-impersonate; };
   };
 
@@ -222,7 +144,9 @@ stdenv.mkDerivation rec {
       curl
       mit
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      ui-1
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "curl-impersonate";
   };
diff --git a/pkgs/by-name/cu/curl-impersonate/update.sh b/pkgs/by-name/cu/curl-impersonate/update.sh
index fa3ecce6a4f3..b050c5724fce 100755
--- a/pkgs/by-name/cu/curl-impersonate/update.sh
+++ b/pkgs/by-name/cu/curl-impersonate/update.sh
@@ -13,14 +13,6 @@ narhash() {
     nix --extra-experimental-features nix-command store prefetch-file --json "$1" | jq -r .hash
 }
 
-nixeval() {
-    nix --extra-experimental-features nix-command eval --json --impure -f "$nixpkgs" "$1" | jq -r .
-}
-
-vendorhash() {
-    (nix --extra-experimental-features nix-command build --no-link -f "$nixpkgs" --no-link "$1" 2>&1 >/dev/null | tail -n3 | grep -F got: | cut -d: -f2- | stripwhitespace) 2>/dev/null || true
-}
-
 findpath() {
     path="$(nix --extra-experimental-features nix-command eval --json --impure -f "$nixpkgs" "$1.meta.position" | jq -r . | cut -d: -f1)"
     outpath="$(nix --extra-experimental-features nix-command eval --json --impure --expr "fetchGit \"$nixpkgs\"")"
@@ -32,22 +24,27 @@ findpath() {
     echo "$path"
 }
 
-getvar() {
-    echo "$2" | grep -F "$1 " | sed -e 's/:=/:/g' | cut -d: -f2- | stripwhitespace
-}
-
-evalvar() {
-    local out="$(getvar "$1" "$2")"
+getcmakevar() {
+    local var="$1" text="$2"
+    local out
+    out="$(echo "$text" | grep -F "set($var " | head -n1 | sed -e "s/set($var //" -e 's/)[[:space:]]*$//' | tr -d '"' | stripwhitespace)"
 
-    # Replace $(VAR) within variables with other variables
-    while [[ "$out" =~ (\$\(([A-Za-z_][A-Za-z0-9_]*)\)) ]]; do
+    while [[ "$out" =~ (\$\{([A-Za-z_][A-Za-z0-9_]*)\}) ]]; do
         local match="${BASH_REMATCH[1]}"
-        local var="${BASH_REMATCH[2]}"
-        local value="$(getvar "$var" "$2")"
+        local var2="${BASH_REMATCH[2]}"
+        local value
+        value="$(getcmakevar "$var2" "$text")"
         out="${out//$match/$value}"
     done
 
-    echo $out
+    echo "$out"
+}
+
+getcmakehash() {
+    local var="$1" text="$2"
+    local hex
+    hex="$(getcmakevar "$var" "$text" | sed -e 's/^SHA256=//')"
+    nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hex"
 }
 
 attr="${UPDATE_NIX_ATTR_PATH:-curl-impersonate}"
@@ -62,71 +59,60 @@ if [ "$updated" -eq 0 ]; then
     exit 0
 fi
 
-vars="$(curl -sSL "https://github.com/lexiforest/curl-impersonate/raw/v$version/Makefile.in" | grep '^ *[^ ]*_\(VERSION\|URL\|COMMIT\) *:=')"
+cmakelists="$(curl -sSL "https://github.com/lexiforest/curl-impersonate/raw/v$version/CMakeLists.txt")"
+buildlibidn2="$(curl -sSL "https://github.com/lexiforest/curl-impersonate/raw/v$version/scripts/build-libidn2.sh")"
+
+libidn2_version="$(echo "$buildlibidn2" | grep -F 'libidn2_version=' | head -n1 | sed -e 's/.*:-\(.*\)}/\1/')"
+libidn2_url="https://ftp.gnu.org/gnu/libidn/libidn2-$libidn2_version.tar.gz"
 
-# TODO: Fix hash for curl.
 cat >"$(dirname "$pkgpath")"/deps.nix <<EOF
 # Generated by update.sh
 { fetchurl }:
 
 {
-  "$(getvar CURL_VERSION "$vars").tar.gz" = fetchurl {
-    url = "https://github.com/curl/curl/archive/$(getvar CURL_VERSION "$vars").tar.gz";
-    hash = "$(narhash "https://github.com/curl/curl/archive/$(getvar CURL_VERSION "$vars").tar.gz")";
-  };
-
-  "brotli-$(getvar BROTLI_VERSION "$vars").tar.gz" = fetchurl {
-    url = "https://github.com/google/brotli/archive/refs/tags/v$(getvar BROTLI_VERSION "$vars").tar.gz";
-    hash = "$(narhash "https://github.com/google/brotli/archive/refs/tags/v$(getvar BROTLI_VERSION "$vars").tar.gz")";
+  "$(getcmakevar CURL_VERSION "$cmakelists").tar.gz" = fetchurl {
+    url = "$(getcmakevar CURL_URL "$cmakelists")";
+    hash = "$(getcmakehash CURL_URL_HASH "$cmakelists")";
   };
 
-  "boringssl-$(getvar BORING_SSL_COMMIT "$vars").zip" = fetchurl {
-    url = "https://github.com/google/boringssl/archive/$(getvar BORING_SSL_COMMIT "$vars").zip";
-    hash = "$(narhash "https://github.com/google/boringssl/archive/$(getvar BORING_SSL_COMMIT "$vars").zip")";
+  "brotli-$(getcmakevar BROTLI_VERSION "$cmakelists").tar.gz" = fetchurl {
+    url = "$(getcmakevar BROTLI_URL "$cmakelists")";
+    hash = "$(getcmakehash BROTLI_URL_HASH "$cmakelists")";
   };
 
-  "nghttp2-$(getvar NGHTTP2_VERSION "$vars").tar.bz2" = fetchurl {
-    url = "$(evalvar NGHTTP2_URL "$vars")";
-    hash = "$(narhash "$(evalvar NGHTTP2_URL "$vars")")";
+  "boringssl-$(getcmakevar BORINGSSL_COMMIT "$cmakelists").zip" = fetchurl {
+    url = "$(getcmakevar BORINGSSL_URL "$cmakelists")";
+    hash = "$(getcmakehash BORINGSSL_URL_HASH "$cmakelists")";
   };
 
-  "ngtcp2-$(getvar NGTCP2_VERSION "$vars").tar.bz2" = fetchurl {
-    url = "$(evalvar NGTCP2_URL "$vars")";
-    hash = "$(narhash "$(evalvar NGTCP2_URL "$vars")")";
+  "nghttp2-$(getcmakevar NGHTTP2_VERSION "$cmakelists").tar.bz2" = fetchurl {
+    url = "$(getcmakevar NGHTTP2_URL "$cmakelists")";
+    hash = "$(getcmakehash NGHTTP2_URL_HASH "$cmakelists")";
   };
 
-  "nghttp3-$(getvar NGHTTP3_VERSION "$vars").tar.bz2" = fetchurl {
-    url = "$(evalvar NGHTTP3_URL "$vars")";
-    hash = "$(narhash "$(evalvar NGHTTP3_URL "$vars")")";
+  "ngtcp2-$(getcmakevar NGTCP2_VERSION "$cmakelists").tar.bz2" = fetchurl {
+    url = "$(getcmakevar NGTCP2_URL "$cmakelists")";
+    hash = "$(getcmakehash NGTCP2_URL_HASH "$cmakelists")";
   };
 
-  "zlib-$(getvar ZLIB_VERSION "$vars").tar.gz" = fetchurl {
-    url = "$(evalvar ZLIB_URL "$vars")";
-    hash = "$(narhash "$(evalvar ZLIB_URL "$vars")")";
+  "nghttp3-$(getcmakevar NGHTTP3_VERSION "$cmakelists").tar.bz2" = fetchurl {
+    url = "$(getcmakevar NGHTTP3_URL "$cmakelists")";
+    hash = "$(getcmakehash NGHTTP3_URL_HASH "$cmakelists")";
   };
 
-  "zstd-$(getvar ZSTD_VERSION "$vars").tar.gz" = fetchurl {
-    url = "$(evalvar ZSTD_URL "$vars")";
-    hash = "$(narhash "$(evalvar ZSTD_URL "$vars")")";
+  "zlib-$(getcmakevar ZLIB_VERSION "$cmakelists").tar.gz" = fetchurl {
+    url = "$(getcmakevar ZLIB_URL "$cmakelists")";
+    hash = "$(getcmakehash ZLIB_URL_HASH "$cmakelists")";
   };
 
-  "libunistring-$(getvar LIBUNISTRING_VERSION "$vars").tar.gz" = fetchurl {
-    url = "$(evalvar LIBUNISTRING_URL "$vars")";
-    hash = "$(narhash "$(evalvar LIBUNISTRING_URL "$vars")")";
+  "zstd-$(getcmakevar ZSTD_VERSION "$cmakelists").tar.gz" = fetchurl {
+    url = "$(getcmakevar ZSTD_URL "$cmakelists")";
+    hash = "$(getcmakehash ZSTD_URL_HASH "$cmakelists")";
   };
 
-  "libidn2-$(getvar LIBIDN2_VERSION "$vars").tar.gz" = fetchurl {
-    url = "$(evalvar LIBIDN2_URL "$vars")";
-    hash = "$(narhash "$(evalvar LIBIDN2_URL "$vars")")";
+  "libidn2-$libidn2_version.tar.gz" = fetchurl {
+    url = "$libidn2_url";
+    hash = "$(narhash "$libidn2_url")";
   };
 }
 EOF
-
-curhash="$(nixeval "$attr.boringssl-go-modules.outputHash")"
-newhash="$(vendorhash "$attr.boringssl-go-modules")"
-
-if [ -n "$newhash" ] && [ "$curhash" != "$newhash" ]; then
-    sed -i -e "s|\"$curhash\"|\"$newhash\"|" "$pkgpath"
-else
-    echo 'update.sh: New vendorHash same as old vendorHash, nothing to do.'
-fi
