From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] knot-resolver: rename to knot-resolver_5 and move to by-name
Date: Sat, 06 Dec 2025 00:13:49 +0000
Message-ID: <468271.patch.e71817b5fda4@nixpkgs.nixlore.dev>
In-Reply-To: <468271@nixpkgs.nixlore.dev>
References: <468271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468271/commits/e71817b5fda41bb12a135d1a76c21ad973b1f471
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49a51d1c3bb8e4bbda202b3cb0674bf6de5848e4)
---
 nixos/modules/services/networking/kresd.nix |   4 +-
 pkgs/by-name/kn/knot-resolver_5/package.nix | 192 ++++++++++++++++++++
 pkgs/servers/dns/knot-resolver/default.nix  | 192 --------------------
 pkgs/top-level/aliases.nix                  |   1 +
 pkgs/top-level/all-packages.nix             |   4 -
 5 files changed, 195 insertions(+), 198 deletions(-)
 create mode 100644 pkgs/by-name/kn/knot-resolver_5/package.nix
 delete mode 100644 pkgs/servers/dns/knot-resolver/default.nix

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index 5c7facbcb530..f3cf1947d32e 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -71,8 +71,8 @@ in
         You can run `kresd-cli 1` and give commands interactively to kresd@1.service.
       '';
     };
-    package = lib.mkPackageOption pkgs "knot-resolver" {
-      example = "knot-resolver.override { extraFeatures = true; }";
+    package = lib.mkPackageOption pkgs "knot-resolver_5" {
+      example = "knot-resolver_5.override { extraFeatures = true; }";
     };
     extraConfig = lib.mkOption {
       type = lib.types.lines;
diff --git a/pkgs/by-name/kn/knot-resolver_5/package.nix b/pkgs/by-name/kn/knot-resolver_5/package.nix
new file mode 100644
index 000000000000..09313a070bfd
--- /dev/null
+++ b/pkgs/by-name/kn/knot-resolver_5/package.nix
@@ -0,0 +1,192 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  # native deps.
+  runCommand,
+  pkg-config,
+  meson,
+  ninja,
+  makeWrapper,
+  # build+runtime deps.
+  knot-dns,
+  luajitPackages,
+  libuv,
+  gnutls,
+  lmdb,
+  jemalloc,
+  systemdMinimal,
+  libcap_ng,
+  dns-root-data,
+  nghttp2, # optionals, in principle
+  fstrm,
+  protobufc, # more optionals
+  # test-only deps.
+  cmocka,
+  which,
+  cacert,
+  extraFeatures ? false, # catch-all if defaults aren't enough
+}:
+let
+  result = if extraFeatures then wrapped-full else unwrapped;
+
+  inherit (lib) optional optionals optionalString;
+  lua = luajitPackages;
+
+  unwrapped = stdenv.mkDerivation rec {
+    pname = "knot-resolver_5";
+    version = "5.7.6";
+
+    src = fetchurl {
+      url = "https://secure.nic.cz/files/knot-resolver/${pname}-${version}.tar.xz";
+      sha256 = "500ccd3a560300e547b8dc5aaff322f7c8e2e7d6f0d7ef5f36e59cb60504d674";
+    };
+
+    outputs = [
+      "out"
+      "dev"
+    ];
+
+    # Path fixups for the NixOS service.
+    postPatch = ''
+      patch meson.build <<EOF
+      @@ -50,2 +50,2 @@
+      -systemd_work_dir = prefix / get_option('localstatedir') / 'lib' / 'knot-resolver'
+      -systemd_cache_dir = prefix / get_option('localstatedir') / 'cache' / 'knot-resolver'
+      +systemd_work_dir  = '/var/lib/knot-resolver'
+      +systemd_cache_dir = '/var/cache/knot-resolver'
+      EOF
+
+      # ExecStart can't be overwritten in overrides.
+      # We need that to use wrapped executable and correct config file.
+      sed '/^ExecStart=/d' -i systemd/kresd@.service.in
+
+      # On x86_64-darwin loading by soname fails to find the libs, surprisingly.
+      # Even though they should already be loaded and they're in RPATH, too.
+      for f in daemon/lua/{kres,zonefile}.lua; do
+        substituteInPlace "$f" \
+          --replace-fail "ffi.load(" "ffi.load('${lib.getLib knot-dns}/lib/' .. "
+      done
+    ''
+    # some tests have issues with network sandboxing, apparently
+    + optionalString doInstallCheck ''
+      echo 'os.exit(77)' > daemon/lua/trust_anchors.test/bootstrap.test.lua
+      sed -E '/^[[:blank:]]*test_(dstaddr|headers),?$/d' -i \
+        tests/config/doh2.test.lua modules/http/http_doh.test.lua
+    '';
+
+    preConfigure = ''
+      patchShebangs scripts/
+    '';
+
+    nativeBuildInputs = [
+      pkg-config
+      meson
+      ninja
+    ];
+
+    # http://knot-resolver.readthedocs.io/en/latest/build.html#requirements
+    buildInputs = [
+      knot-dns
+      lua.lua
+      libuv
+      gnutls
+      lmdb
+    ]
+    ## the rest are optional dependencies
+    ++ optionals stdenv.hostPlatform.isLinux [
+      # lib
+      systemdMinimal
+      libcap_ng
+    ]
+    ++ [
+      jemalloc
+      nghttp2
+    ]
+    ++ [
+      fstrm
+      protobufc
+    ] # dnstap support
+    ;
+
+    mesonFlags = [
+      "-Dkeyfile_default=${dns-root-data}/root.ds"
+      "-Droot_hints=${dns-root-data}/root.hints"
+      "-Dinstall_kresd_conf=disabled" # not really useful; examples are inside share/doc/
+      "-Dmalloc=jemalloc"
+      "--default-library=static" # not used by anyone
+    ]
+    ++ optional doInstallCheck "-Dunit_tests=enabled"
+    ++ optional doInstallCheck "-Dconfig_tests=enabled"
+    ++ optional stdenv.hostPlatform.isLinux "-Dsystemd_files=enabled" # used by NixOS service
+    #"-Dextra_tests=enabled" # not suitable as in-distro tests; many deps, too.
+    ;
+
+    postInstall = ''
+      rm "$out"/lib/libkres.a
+      rm "$out"/lib/knot-resolver/upgrade-4-to-5.lua # not meaningful on NixOS
+    ''
+    + optionalString stdenv.hostPlatform.isLinux ''
+      rm -r "$out"/lib/sysusers.d/ # ATM more likely to harm than help
+    '';
+
+    doInstallCheck = with stdenv; hostPlatform == buildPlatform;
+    nativeInstallCheckInputs = [
+      cmocka
+      which
+      cacert
+      lua.cqueues
+      lua.basexx
+      lua.http
+    ];
+    installCheckPhase = ''
+      meson test --print-errorlogs --no-suite snowflake
+    '';
+
+    meta = {
+      description = "Caching validating DNS resolver, from .cz domain registry";
+      homepage = "https://knot-resolver.cz";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.unix;
+      maintainers = [
+        lib.maintainers.vcunat # upstream developer
+      ];
+      mainProgram = "kresd";
+    };
+  };
+
+  wrapped-full =
+    runCommand unwrapped.name
+      {
+        nativeBuildInputs = [ makeWrapper ];
+        buildInputs = with luajitPackages; [
+          # For http module, prefill module, trust anchor bootstrap.
+          # It brings lots of deps; some are useful elsewhere (e.g. cqueues).
+          http
+          # used by policy.slice_randomize_psl()
+          psl
+        ];
+        preferLocalBuild = true;
+        allowSubstitutes = false;
+        inherit (unwrapped) meta;
+      }
+      (
+        ''
+          mkdir -p "$out"/bin
+          makeWrapper '${unwrapped}/bin/kresd' "$out"/bin/kresd \
+            --set LUA_PATH  "$LUA_PATH" \
+            --set LUA_CPATH "$LUA_CPATH"
+
+          ln -sr '${unwrapped}/share' "$out"/
+          ln -sr '${unwrapped}/lib'   "$out"/ # useful in NixOS service
+          ln -sr "$out"/{bin,sbin}
+        ''
+        + lib.optionalString unwrapped.doInstallCheck ''
+          echo "Checking that 'http' module loads, i.e. lua search paths work:"
+          echo "modules.load('http')" > test-http.lua
+          echo -e 'quit()' | env -i "$out"/bin/kresd -a 127.0.0.1#53535 -c test-http.lua
+        ''
+      );
+
+in
+result
diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
deleted file mode 100644
index 71ad879fe456..000000000000
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ /dev/null
@@ -1,192 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  # native deps.
-  runCommand,
-  pkg-config,
-  meson,
-  ninja,
-  makeWrapper,
-  # build+runtime deps.
-  knot-dns,
-  luajitPackages,
-  libuv,
-  gnutls,
-  lmdb,
-  jemalloc,
-  systemd,
-  libcap_ng,
-  dns-root-data,
-  nghttp2, # optionals, in principle
-  fstrm,
-  protobufc, # more optionals
-  # test-only deps.
-  cmocka,
-  which,
-  cacert,
-  extraFeatures ? false, # catch-all if defaults aren't enough
-}:
-let
-  result = if extraFeatures then wrapped-full else unwrapped;
-
-  inherit (lib) optional optionals optionalString;
-  lua = luajitPackages;
-
-  unwrapped = stdenv.mkDerivation rec {
-    pname = "knot-resolver";
-    version = "5.7.6";
-
-    src = fetchurl {
-      url = "https://secure.nic.cz/files/knot-resolver/${pname}-${version}.tar.xz";
-      sha256 = "500ccd3a560300e547b8dc5aaff322f7c8e2e7d6f0d7ef5f36e59cb60504d674";
-    };
-
-    outputs = [
-      "out"
-      "dev"
-    ];
-
-    # Path fixups for the NixOS service.
-    postPatch = ''
-      patch meson.build <<EOF
-      @@ -50,2 +50,2 @@
-      -systemd_work_dir = prefix / get_option('localstatedir') / 'lib' / 'knot-resolver'
-      -systemd_cache_dir = prefix / get_option('localstatedir') / 'cache' / 'knot-resolver'
-      +systemd_work_dir  = '/var/lib/knot-resolver'
-      +systemd_cache_dir = '/var/cache/knot-resolver'
-      EOF
-
-      # ExecStart can't be overwritten in overrides.
-      # We need that to use wrapped executable and correct config file.
-      sed '/^ExecStart=/d' -i systemd/kresd@.service.in
-
-      # On x86_64-darwin loading by soname fails to find the libs, surprisingly.
-      # Even though they should already be loaded and they're in RPATH, too.
-      for f in daemon/lua/{kres,zonefile}.lua; do
-        substituteInPlace "$f" \
-          --replace-fail "ffi.load(" "ffi.load('${lib.getLib knot-dns}/lib/' .. "
-      done
-    ''
-    # some tests have issues with network sandboxing, apparently
-    + optionalString doInstallCheck ''
-      echo 'os.exit(77)' > daemon/lua/trust_anchors.test/bootstrap.test.lua
-      sed -E '/^[[:blank:]]*test_(dstaddr|headers),?$/d' -i \
-        tests/config/doh2.test.lua modules/http/http_doh.test.lua
-    '';
-
-    preConfigure = ''
-      patchShebangs scripts/
-    '';
-
-    nativeBuildInputs = [
-      pkg-config
-      meson
-      ninja
-    ];
-
-    # http://knot-resolver.readthedocs.io/en/latest/build.html#requirements
-    buildInputs = [
-      knot-dns
-      lua.lua
-      libuv
-      gnutls
-      lmdb
-    ]
-    ## the rest are optional dependencies
-    ++ optionals stdenv.hostPlatform.isLinux [
-      # lib
-      systemd
-      libcap_ng
-    ]
-    ++ [
-      jemalloc
-      nghttp2
-    ]
-    ++ [
-      fstrm
-      protobufc
-    ] # dnstap support
-    ;
-
-    mesonFlags = [
-      "-Dkeyfile_default=${dns-root-data}/root.ds"
-      "-Droot_hints=${dns-root-data}/root.hints"
-      "-Dinstall_kresd_conf=disabled" # not really useful; examples are inside share/doc/
-      "-Dmalloc=jemalloc"
-      "--default-library=static" # not used by anyone
-    ]
-    ++ optional doInstallCheck "-Dunit_tests=enabled"
-    ++ optional doInstallCheck "-Dconfig_tests=enabled"
-    ++ optional stdenv.hostPlatform.isLinux "-Dsystemd_files=enabled" # used by NixOS service
-    #"-Dextra_tests=enabled" # not suitable as in-distro tests; many deps, too.
-    ;
-
-    postInstall = ''
-      rm "$out"/lib/libkres.a
-      rm "$out"/lib/knot-resolver/upgrade-4-to-5.lua # not meaningful on NixOS
-    ''
-    + optionalString stdenv.hostPlatform.isLinux ''
-      rm -r "$out"/lib/sysusers.d/ # ATM more likely to harm than help
-    '';
-
-    doInstallCheck = with stdenv; hostPlatform == buildPlatform;
-    nativeInstallCheckInputs = [
-      cmocka
-      which
-      cacert
-      lua.cqueues
-      lua.basexx
-      lua.http
-    ];
-    installCheckPhase = ''
-      meson test --print-errorlogs --no-suite snowflake
-    '';
-
-    meta = {
-      description = "Caching validating DNS resolver, from .cz domain registry";
-      homepage = "https://knot-resolver.cz";
-      license = lib.licenses.gpl3Plus;
-      platforms = lib.platforms.unix;
-      maintainers = [
-        lib.maintainers.vcunat # upstream developer
-      ];
-      mainProgram = "kresd";
-    };
-  };
-
-  wrapped-full =
-    runCommand unwrapped.name
-      {
-        nativeBuildInputs = [ makeWrapper ];
-        buildInputs = with luajitPackages; [
-          # For http module, prefill module, trust anchor bootstrap.
-          # It brings lots of deps; some are useful elsewhere (e.g. cqueues).
-          http
-          # used by policy.slice_randomize_psl()
-          psl
-        ];
-        preferLocalBuild = true;
-        allowSubstitutes = false;
-        inherit (unwrapped) meta;
-      }
-      (
-        ''
-          mkdir -p "$out"/bin
-          makeWrapper '${unwrapped}/bin/kresd' "$out"/bin/kresd \
-            --set LUA_PATH  "$LUA_PATH" \
-            --set LUA_CPATH "$LUA_CPATH"
-
-          ln -sr '${unwrapped}/share' "$out"/
-          ln -sr '${unwrapped}/lib'   "$out"/ # useful in NixOS service
-          ln -sr "$out"/{bin,sbin}
-        ''
-        + lib.optionalString unwrapped.doInstallCheck ''
-          echo "Checking that 'http' module loads, i.e. lua search paths work:"
-          echo "modules.load('http')" > test-http.lua
-          echo -e 'quit()' | env -i "$out"/bin/kresd -a 127.0.0.1#53535 -c test-http.lua
-        ''
-      );
-
-in
-result
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 203a58053aab..1d7bd1bb5575 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -774,6 +774,7 @@ mapAliases {
   kgx = throw "'kgx' has been renamed to/replaced by 'gnome-console'"; # Converted to throw 2025-10-27
   khoj = throw "khoj has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   kmplayer = throw "'kmplayer' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
+  knot-resolver = warnAlias "'knot-resolver' is currently aliased to 'knot-resolver_5'. This will change with the knot-resolver 6 being declared as stable. Please explicitly use the 'knot-resolver_5' or 'knot-resolver_6' package until then." knot-resolver_5; # Added 2025-11-30
   kodiGBM = throw "'kodiGBM' has been renamed to/replaced by 'kodi-gbm'"; # Converted to throw 2025-10-27
   kodiPlain = throw "'kodiPlain' has been renamed to/replaced by 'kodi'"; # Converted to throw 2025-10-27
   kodiPlainWayland = throw "'kodiPlainWayland' has been renamed to/replaced by 'kodi-wayland'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e04486c894d..1731ad148002 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9239,10 +9239,6 @@ with pkgs;
     kanidmWithSecretProvisioning_1_8
     ;
 
-  knot-resolver = callPackage ../servers/dns/knot-resolver {
-    systemd = systemdMinimal; # in closure already anyway
-  };
-
   leafnode = callPackage ../servers/news/leafnode { };
 
   leafnode1 = callPackage ../servers/news/leafnode/1.nix { };
