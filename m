From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tengine: drop
Date: Mon, 03 Aug 2026 15:17:55 +0000
Message-ID: <548850.patch.238c59844045@nixpkgs.nixlore.dev>
In-Reply-To: <548850@nixpkgs.nixlore.dev>
References: <548850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548850/commits/238c598440455653fdf3ff62a760b5df53f9d295
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop due to seriously delayed responses to security vulnerabilities.
---
 doc/release-notes/rl-2611.section.md          |   2 +
 nixos/modules/services/web-apps/akkoma.md     |   3 -
 .../services/web-servers/nginx/default.nix    |   2 +-
 nixos/tests/nginx-variants.nix                |   1 -
 pkgs/servers/http/tengine/default.nix         | 159 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   9 -
 7 files changed, 4 insertions(+), 173 deletions(-)
 delete mode 100644 pkgs/servers/http/tengine/default.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index f6d4cabc93c4..c31c734f27ac 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -78,6 +78,8 @@
 
 - `himalaya` has been updated from `v1.2.0` to `v2.0.0`, which introduces breaking changes. See the [release notes](https://github.com/pimalaya/himalaya/releases/tag/v2.0.0) and the [migration guide](https://github.com/pimalaya/himalaya/blob/master/MIGRATION.md).
 
+- `tengine` has been removed as it has seen seriously delayed responses to security vulnerabilities.
+
 - `nix-serve-ng` (and `haskellPackages.nix-serve-ng`) is now built against Lix instead of CppNix, following upstream which has switched to Lix as its supported Nix implementation.
 
 - Linux kernel configuration has been moved out of the `linux-kernel` field of the platform structure into the kernel builders:
diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
index c8419fe94ecc..1b4cb141a147 100644
--- a/nixos/modules/services/web-apps/akkoma.md
+++ b/nixos/modules/services/web-apps/akkoma.md
@@ -83,9 +83,6 @@ locally, and clients have to fetch them directly from the source server.
 
 ```nix
 {
-  # Enable nginx slice module distributed with Tengine
-  services.nginx.package = pkgs.tengine;
-
   # Enable media proxy
   services.akkoma.config.":pleroma".":media_proxy" = {
     enabled = true;
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 3722e98bec24..0a0ccf403ebc 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -805,7 +805,7 @@ in
           Nginx package to use. This defaults to the stable version. Note
           that the nginx team recommends to use the mainline version which
           available in nixpkgs as `nginxMainline`.
-          Supported Nginx forks include `angie`, `openresty` and `tengine`.
+          Supported Nginx forks include `angie` and `openresty`.
         '';
       };
 
diff --git a/nixos/tests/nginx-variants.nix b/nixos/tests/nginx-variants.nix
index a3994ad83247..482c95e89f0c 100644
--- a/nixos/tests/nginx-variants.nix
+++ b/nixos/tests/nginx-variants.nix
@@ -29,6 +29,5 @@ builtins.listToAttrs (
       "nginxMainline"
       "nginxShibboleth"
       "openresty"
-      "tengine"
     ]
 )
diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
deleted file mode 100644
index c6a7aabab8f3..000000000000
--- a/pkgs/servers/http/tengine/default.nix
+++ /dev/null
@@ -1,159 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openssl,
-  zlib,
-  pcre2,
-  libxcrypt,
-  libxml2,
-  libxslt,
-  replaceVars,
-  gd,
-  geoip,
-  gperftools,
-  jemalloc,
-  nixosTests,
-  withDebug ? false,
-  withMail ? false,
-  withStream ? false,
-  modules ? [ ],
-  ...
-}:
-
-let
-  inherit (lib) optional optionals optionalString;
-in
-stdenv.mkDerivation rec {
-  version = "3.1.0";
-  pname = "tengine";
-
-  src = fetchFromGitHub {
-    owner = "alibaba";
-    repo = pname;
-    rev = version;
-    hash = "sha256-cClSNBlresMHqJrqSFWvUo589TlwJ2tL5FWJG9QBuis=";
-  };
-
-  buildInputs = [
-    openssl
-    zlib
-    pcre2
-    libxcrypt
-    libxml2
-    libxslt
-    gd
-    geoip
-    gperftools
-    jemalloc
-  ]
-  ++ lib.concatMap (mod: mod.buildInputs or [ ]) modules;
-
-  patches = [
-    ../nginx/nix-etag-1.15.4.patch
-    ./check-resolv-conf.patch
-    ../nginx/nix-skip-check-logs-path.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace src/http/ngx_http_core_module.c \
-      --replace-fail '@nixStoreDir@' "$NIX_STORE" \
-      --replace-fail '@nixStoreDirLen@' "''${#NIX_STORE}"
-  '';
-
-  configureFlags = [
-    "--with-http_ssl_module"
-    "--with-http_v2_module"
-    "--with-http_realip_module"
-    "--with-http_addition_module"
-    "--with-http_xslt_module"
-    "--with-http_geoip_module"
-    "--with-http_sub_module"
-    "--with-http_dav_module"
-    "--with-http_flv_module"
-    "--with-http_mp4_module"
-    "--with-http_gunzip_module"
-    "--with-http_gzip_static_module"
-    "--with-http_auth_request_module"
-    "--with-http_random_index_module"
-    "--with-http_secure_link_module"
-    "--with-http_degradation_module"
-    "--with-http_stub_status_module"
-    "--with-threads"
-    "--with-pcre-jit"
-    "--with-http_slice_module"
-    "--with-select_module"
-    "--with-poll_module"
-    "--with-google_perftools_module"
-    "--with-jemalloc"
-    "--http-log-path=/var/log/nginx/access.log"
-    "--error-log-path=/var/log/nginx/error.log"
-    "--pid-path=/var/log/nginx/nginx.pid"
-    "--http-client-body-temp-path=/var/cache/nginx/client_body"
-    "--http-proxy-temp-path=/var/cache/nginx/proxy"
-    "--http-fastcgi-temp-path=/var/cache/nginx/fastcgi"
-    "--http-uwsgi-temp-path=/var/cache/nginx/uwsgi"
-    "--http-scgi-temp-path=/var/cache/nginx/scgi"
-  ]
-  ++ optionals withDebug [
-    "--with-debug"
-  ]
-  ++ optionals withMail [
-    "--with-mail"
-    "--with-mail_ssl_module"
-  ]
-  ++ optionals (!withMail) [
-    "--without-mail_pop3_module"
-    "--without-mail_imap_module"
-    "--without-mail_smtp_module"
-  ]
-  ++ optionals withStream [
-    "--with-stream"
-    "--with-stream_ssl_module"
-    "--with-stream_realip_module"
-    "--with-stream_geoip_module"
-    "--with-stream_ssl_preread_module"
-    "--with-stream_sni"
-  ]
-  ++ optionals (!withStream) [
-    "--without-stream_limit_conn_module"
-    "--without-stream_access_module"
-    "--without-stream_geo_module"
-    "--without-stream_map_module"
-    "--without-stream_split_clients_module"
-    "--without-stream_return_module"
-    "--without-stream_upstream_hash_module"
-    "--without-stream_upstream_least_conn_module"
-    "--without-stream_upstream_random_module"
-    "--without-stream_upstream_zone_module"
-  ]
-  ++ optional (gd != null) "--with-http_image_filter_module"
-  ++ optional (with stdenv.hostPlatform; isLinux || isFreeBSD) "--with-file-aio"
-  ++ map (mod: "--add-module=${mod}") modules;
-
-  env.NIX_CFLAGS_COMPILE =
-    "-I${libxml2.dev}/include/libxml2 -Wno-error=implicit-fallthrough -Wno-unterminated-string-initialization"
-    + optionalString stdenv.hostPlatform.isDarwin " -Wno-error=deprecated-declarations -Wno-unused-but-set-variable";
-
-  preConfigure = (lib.concatMapStringsSep "\n" (mod: mod.preConfigure or "") modules);
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    mv $out/sbin $out/bin
-  '';
-
-  passthru = {
-    inherit modules;
-    tests = nixosTests.nginx-variants.tengine;
-  };
-
-  meta = {
-    description = "Web server based on Nginx and has many advanced features, originated by Taobao";
-    mainProgram = "nginx";
-    homepage = "https://tengine.taobao.org";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ izorkin ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 08d69741489e..2183e24dcf74 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2343,6 +2343,7 @@ mapAliases {
   temurin-bin-24 = throw "Temurin 24 has been removed as it has reached its end of life"; # Added 2025-10-04
   temurin-jre-bin-23 = throw "Temurin 23 has been removed as it has reached its end of life"; # Added 2025-11-04
   temurin-jre-bin-24 = throw "Temurin 24 has been removed as it has reached its end of life"; # Added 2025-10-04
+  tengine = throw "tengine has been removed as it has seen seriously delayed responses to security vulnerabilities. Please switch to another webserver by updating or removing your `services.nginx.package` option."; # Added 2026-08-03
   tepl = throw "'tepl' has been renamed to/replaced by 'libgedit-tepl'"; # Converted to throw 2025-10-27
   termbook = throw "'termbook' has been removed because it is not maintained upstream and has insecure dependencies."; # Added 2025-12-01
   terminus-nerdfont = throw "'terminus-nerdfont' has been renamed to/replaced by 'nerd-fonts.terminess-ttf'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 506c38f1bc91..2337444d6c56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10081,15 +10081,6 @@ with pkgs;
 
   teeworlds-server = teeworlds.override { buildClient = false; };
 
-  tengine = callPackage ../servers/http/tengine {
-    modules = with nginxModules; [
-      rtmp
-      dav
-      moreheaders
-      modsecurity
-    ];
-  };
-
   ultrastar-creator = callPackage ../tools/misc/ultrastar-creator { };
 
   ultrastar-manager = libsForQt5.callPackage ../tools/misc/ultrastar-manager { };
