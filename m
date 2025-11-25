From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nginxQuic, angieQuic: retire
Date: Tue, 25 Nov 2025 18:12:26 +0000
Message-ID: <465011.patch.c4206c398022@nixpkgs.nixlore.dev>
In-Reply-To: <465011@nixpkgs.nixlore.dev>
References: <465011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465011/commits/c4206c398022254b26b3fddd08c72165f5c39296
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ngx_http_v3_module module (1.25.0) provides experimental support
> for HTTP/3.

Yes, still experimental, at least in nginx. No mention in angie.

> 0-RTT support requires the OpenSSL library version 3.5.1 or higher.
> Alternatively, BoringSSL, LibreSSL, or QuicTLS libraries can be used to
>  build and run this module.

But OpenSSL gets the first mention and our OpenSSL version right now is
3.6.0.

That means we don't need two more packages to ship nginx built with
QuicTLS which does not yet support PQ crypto right.

(cherry picked from commit 6d95c0c8b69e9cbc24f437e2d5da672ec9c0ef6d)
---
 .../manual/release-notes/rl-2511.section.md   |  2 ++
 .../services/web-servers/nginx/default.nix    | 27 +----------------
 nixos/tests/nginx-http3.nix                   |  4 +--
 nixos/tests/nginx-variants.nix                |  2 --
 pkgs/servers/http/angie/default.nix           | 17 ++++-------
 pkgs/servers/http/nginx/generic.nix           |  1 +
 pkgs/servers/http/nginx/quic.nix              | 15 ----------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               | 29 -------------------
 9 files changed, 13 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/servers/http/nginx/quic.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 91cb788a4c53..4b0b58028e7b 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -290,6 +290,8 @@
   - The `mime_types_file` setting is now set to `"${pkgs.mailcap}/etc/mime.types"` to prevent errors.
   For a complete list of changes, please see [their announcement](https://blog.prosody.im/prosody-13.0.0-released/).
 
+- HTTP3 support has been enabled in in `nginx`, `openresty`, `angie` and `tengine`. The `nginxQuic` and `angieQuic` package flavors have been removed.
+
 - The `yeahwm` package and `services.xserver.windowManager.yeahwm` module were removed due to the package being broken and unmaintained upstream.
 
 - `services.nixseparatedebuginfod.enable = true;` has been replaced by `services.nixseparatedebuginfod2.enable = true`. If you only use the official binary cache `https://cache.nixos.org` then no further configuration should be needed. If you have other https substituters, you can add them to `services.nixseparatedebuginfod2.subsituters`. SSH substituters are not supported by nixseparatedebuginfod2. Consider running nixseparatedebuginfod2 on the substituter instead, and pointing to it with the new option `environment.debuginfodServers`.
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 54cf523f4df0..2ade07b09eca 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -573,10 +573,7 @@ let
 
   mkCertOwnershipAssertion = import ../../../security/acme/mk-cert-ownership-assertion.nix lib;
 
-  oldHTTP2 = (
-    versionOlder cfg.package.version "1.25.1"
-    && !(cfg.package.pname == "angie" || cfg.package.pname == "angieQuic")
-  );
+  oldHTTP2 = (versionOlder cfg.package.version "1.25.1" && !(cfg.package.pname == "angie"));
 in
 
 {
@@ -778,7 +775,6 @@ in
           that the nginx team recommends to use the mainline version which
           available in nixpkgs as `nginxMainline`.
           Supported Nginx forks include `angie`, `openresty` and `tengine`.
-          For HTTP/3 support use `nginxQuic` or `angieQuic`.
         '';
       };
 
@@ -1374,27 +1370,6 @@ in
           '';
         }
 
-        {
-          assertion =
-            cfg.package.pname != "nginxQuic" && cfg.package.pname != "angieQuic" -> !(cfg.enableQuicBPF);
-          message = ''
-            services.nginx.enableQuicBPF requires using nginxQuic package,
-            which can be achieved by setting `services.nginx.package = pkgs.nginxQuic;` or
-            `services.nginx.package = pkgs.angieQuic;`.
-          '';
-        }
-
-        {
-          assertion =
-            cfg.package.pname != "nginxQuic" && cfg.package.pname != "angieQuic"
-            -> all (host: !host.quic) (attrValues virtualHosts);
-          message = ''
-            services.nginx.service.virtualHosts.<name>.quic requires using nginxQuic or angie packages,
-            which can be achieved by setting `services.nginx.package = pkgs.nginxQuic;` or
-            `services.nginx.package = pkgs.angieQuic;`.
-          '';
-        }
-
         {
           # The idea is to understand whether there is a virtual host with a listen configuration
           # that requires ACME configuration but has no HTTP listener which will make deterministically fail
diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
index cd321d43d2e1..4545c77b293c 100644
--- a/nixos/tests/nginx-http3.nix
+++ b/nixos/tests/nginx-http3.nix
@@ -114,7 +114,7 @@ builtins.listToAttrs (
       };
     })
     [
-      pkgs.angieQuic
-      pkgs.nginxQuic
+      pkgs.angie
+      pkgs.nginx
     ]
 )
diff --git a/nixos/tests/nginx-variants.nix b/nixos/tests/nginx-variants.nix
index 0e845b3414d4..6e43abae920b 100644
--- a/nixos/tests/nginx-variants.nix
+++ b/nixos/tests/nginx-variants.nix
@@ -25,10 +25,8 @@ builtins.listToAttrs (
     })
     [
       "angie"
-      "angieQuic"
       "nginxStable"
       "nginxMainline"
-      "nginxQuic"
       "nginxShibboleth"
       "openresty"
       "tengine"
diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 6c0fb856ecb8..4fab1346b188 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -4,27 +4,22 @@
   fetchurl,
   nixosTests,
   withAcme ? false,
-  withQuic ? false,
   ...
 }@args:
 
 callPackage ../nginx/generic.nix args rec {
   version = "1.10.2";
-  pname = if withQuic then "angieQuic" else "angie";
+  pname = "angie";
 
   src = fetchurl {
     url = "https://download.angie.software/files/angie-${version}.tar.gz";
     hash = "sha256-pcKrk33ySoDnhq9WOJIvRuqKc9FhQYPIyQKYrocwlLg=";
   };
 
-  configureFlags =
-    lib.optionals withAcme [
-      "--with-http_acme_module"
-      "--http-acme-client-path=/var/lib/nginx/acme"
-    ]
-    ++ lib.optionals withQuic [
-      "--with-http_v3_module"
-    ];
+  configureFlags = lib.optionals withAcme [
+    "--with-http_acme_module"
+    "--http-acme-client-path=/var/lib/nginx/acme"
+  ];
 
   preInstall = ''
     if [[ -e man/angie.8 ]]; then
@@ -39,7 +34,7 @@ callPackage ../nginx/generic.nix args rec {
   passthru.tests = {
     angie = nixosTests.nginx-variants.angie;
     angie-api = nixosTests.angie-api;
-    angie-http3 = nixosTests.nginx-http3.angieQuic;
+    angie-http3 = nixosTests.nginx-http3.angie;
   };
 
   meta = {
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index e3964c40f03d..ca8d9fb15ada 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -117,6 +117,7 @@ stdenv.mkDerivation {
     "--sbin-path=bin/nginx"
     "--with-http_ssl_module"
     "--with-http_v2_module"
+    "--with-http_v3_module"
     "--with-http_realip_module"
     "--with-http_addition_module"
     "--with-http_xslt_module"
diff --git a/pkgs/servers/http/nginx/quic.nix b/pkgs/servers/http/nginx/quic.nix
deleted file mode 100644
index a3db09f16bb8..000000000000
--- a/pkgs/servers/http/nginx/quic.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  callPackage,
-  nginxMainline,
-  ...
-}@args:
-
-callPackage ./generic.nix args {
-  pname = "nginxQuic";
-
-  inherit (nginxMainline) src version;
-
-  configureFlags = [
-    "--with-http_v3_module"
-  ];
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4c04fe4c3211..f59e7aef6aa2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1129,6 +1129,7 @@ mapAliases {
   "; # Added 2025-09-25
   nextcloud30Packages = throw "Nextcloud 30 is EOL!"; # Added 2025-09-25
   nfstrace = throw "nfstrace has been removed, as it was broken"; # Added 2025-08-25
+  nginxQuic = throw "'nginxQuic' has been removed. QUIC support is now available in the default nginx builds.";
   ngrid = throw "'ngrid' has been removed as it has been unmaintained upstream and broken"; # Added 2025-11-15
   nix-direnv-flakes = throw "'nix-direnv-flakes' has been renamed to/replaced by 'nix-direnv'"; # Converted to throw 2025-10-27
   nix-ld-rs = throw "'nix-ld-rs' has been renamed to/replaced by 'nix-ld'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22ae8800e998..0b72edc8c117 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1477,21 +1477,6 @@ with pkgs;
     ];
   };
 
-  angieQuic = callPackage ../servers/http/angie {
-    zlib-ng = zlib-ng.override { withZlibCompat = true; };
-    withPerl = false;
-    withQuic = true;
-    # We don't use `with` statement here on purpose!
-    # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334
-    modules = [
-      nginxModules.rtmp
-      nginxModules.dav
-      nginxModules.moreheaders
-    ];
-    # Use latest quictls to allow http3 support
-    openssl = quictls;
-  };
-
   angie-console-light = callPackage ../servers/http/angie/console-light.nix { };
 
   apk-tools = callPackage ../tools/package-management/apk-tools {
@@ -9326,20 +9311,6 @@ with pkgs;
 
   nginx = nginxStable;
 
-  nginxQuic = callPackage ../servers/http/nginx/quic.nix {
-    zlib-ng = zlib-ng.override { withZlibCompat = true; };
-    withPerl = false;
-    # We don't use `with` statement here on purpose!
-    # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334
-    modules = [
-      nginxModules.rtmp
-      nginxModules.dav
-      nginxModules.moreheaders
-    ];
-    # Use latest boringssl to allow http3 support
-    openssl = quictls;
-  };
-
   nginxStable = callPackage ../servers/http/nginx/stable.nix {
     zlib-ng = zlib-ng.override { withZlibCompat = true; };
     withPerl = false;
