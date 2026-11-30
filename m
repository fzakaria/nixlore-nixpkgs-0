From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.*: prepare for strictDeps, structuredAttrs
Date: Mon, 30 Nov 2026 11:33:16 +0000
Message-ID: <595519.patch.9cb13b2238a6@nixpkgs.nixlore.dev>
In-Reply-To: <595519@nixpkgs.nixlore.dev>
References: <595519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595519/commits/9cb13b2238a6ca4e3d4548961bb7b140033e9e82
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix       | 209 ++++++++++++++++--
 1 file changed, 194 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 8c074b0f64c0..e8f15b78409d 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -127,6 +127,8 @@
   imlib2,
   autoSignDarwinBinariesHook,
   systemd,
+  bashNonInteractive,
+  gnumake,
 }@args:
 
 let
@@ -167,6 +169,14 @@ in
     ];
   };
 
+  atomos = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  benchmark = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   bundler =
     attrs:
     let
@@ -217,9 +227,15 @@ in
     '';
   };
 
+  cf-uaac = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   charlock_holmes = attrs: {
-    buildInputs = [
+    nativeBuildInputs = [
       which
+    ];
+    buildInputs = [
       icu
       zlib
     ];
@@ -263,12 +279,21 @@ in
   };
 
   curb = attrs: {
-    buildInputs = [ curl ];
+    dontBuild = false;
+    # Fixes reproducibility
+    postPatch = ''
+      sed -i '/flush_constant_checks/a $defs.uniq!;$defs.sort!' ext/extconf.rb
+    '';
+    nativeBuildInputs = [ curl ];
   };
 
   curses = attrs: {
     dontBuild = false;
-    buildInputs = [ ncurses ];
+    buildInputs = [
+      gnumake # for patching shebang of debian/rules
+      bashNonInteractive
+      ncurses
+    ];
     patches = lib.optionals (lib.versionOlder attrs.version "1.4.5") [
       # Fixes incompatible function pointer type error with clang 16. Fixed in 1.4.5 and newer.
       # Upstream issue: https://github.com/ruby/curses/issues/85
@@ -280,6 +305,9 @@ in
   };
 
   dep-selector-libgecode = attrs: {
+    buildInputs = [
+      bashNonInteractive
+    ];
     env = attrs.env or { } // {
       USE_SYSTEM_GECODE = true;
     };
@@ -304,6 +332,10 @@ in
     ];
   };
 
+  erb = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   ethon = attrs: {
     dontBuild = false;
     postPatch = ''
@@ -329,13 +361,20 @@ in
 
   fog-dnsimple =
     attrs:
-    lib.optionalAttrs (lib.versionOlder attrs.version "1.0.1") {
+    {
+      buildInputs = [ bashNonInteractive ];
+    }
+    // lib.optionalAttrs (lib.versionOlder attrs.version "1.0.1") {
       postInstall = ''
         cd $(cat $out/nix-support/gem-meta/install-path)
         rm {$out/bin,bin,../../bin}/{setup,console}
       '';
     };
 
+  fourflusher = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   redis-rack = attrs: {
     dontBuild = false;
     preBuild = ''
@@ -397,7 +436,10 @@ in
 
   ffi = attrs: {
     nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ libffi ];
+    buildInputs = [
+      bashNonInteractive
+      libffi
+    ];
   };
 
   fiddle = attrs: {
@@ -434,7 +476,10 @@ in
   };
 
   gpgme = attrs: {
-    buildInputs = [ gpgme ];
+    buildInputs = [
+      bashNonInteractive
+      gpgme
+    ];
     nativeBuildInputs = [ pkg-config ];
     buildFlags = [ "--use-system-libraries" ];
   };
@@ -446,6 +491,7 @@ in
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ DarwinTools ];
     buildInputs = [
+      bashNonInteractive
       glib
       libsysprof-capture
       pcre2
@@ -457,7 +503,14 @@ in
     ];
   };
 
-  gitlab-markup = attrs: { meta.priority = 1; };
+  github-pages-health-check = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  gitlab-markup = attrs: {
+    buildInputs = [ bashNonInteractive ];
+    meta.priority = 1;
+  };
 
   gitlab-pg_query =
     attrs:
@@ -639,6 +692,14 @@ in
     '';
   };
 
+  haml = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  highline = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   hiredis-client = attrs: {
     buildInputs = [
       openssl
@@ -679,6 +740,10 @@ in
     buildInputs = [ libidn ];
   };
 
+  jbuilder = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   # disable bundle install as it can't install anything in addition to what is
   # specified in pkgs/applications/misc/jekyll/Gemfile anyway. Also do chmod_R
   # to compensate for read-only files in site_template in nix store.
@@ -691,6 +756,38 @@ in
     '';
   };
 
+  jekyll-commonmark-ghpages = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  jekyll-favicon = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  jekyll-gist = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  jekyll-paginate = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  jekyll-redirect-from = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  jekyll-seo-tag = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  jekyll-sitemap = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  jekyll-spaceship = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   execjs = attrs: {
     propagatedBuildInputs = [ nodejs-slim.libv8 ];
   };
@@ -782,12 +879,24 @@ in
     ];
   };
 
+  mercenary = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   metasploit-framework = attrs: {
     preInstall = ''
       export HOME=$TMPDIR
     '';
   };
 
+  mini_mime = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  mini_portile2 = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   mysql = attrs: {
     buildInputs = [
       libmysqlclient
@@ -797,13 +906,19 @@ in
   };
 
   mysql2 = attrs: {
-    buildInputs = [
+    nativeBuildInputs = [
       libmysqlclient
+    ];
+    buildInputs = [
       zlib
       openssl
     ];
   };
 
+  nanaimo = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   # nap 1.2.0 dropped its bundled cacert.pem and uses the system CA store
   nap =
     attrs:
@@ -823,6 +938,10 @@ in
     ];
   };
 
+  net-protocol = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   nokogiri =
     attrs:
     (
@@ -854,6 +973,10 @@ in
       }
     );
 
+  observer = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   openssl =
     attrs:
     # https://github.com/ruby/openssl/issues/369
@@ -873,8 +996,12 @@ in
     '';
   };
 
+  ostruct = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   ovirt-engine-sdk = attrs: {
-    buildInputs = [
+    nativeBuildInputs = [
       curl
       libxml2
     ];
@@ -915,6 +1042,7 @@ in
   };
 
   patron = attrs: {
+    strictDeps = true; # order of libraries changes when this is enabled
     buildInputs = [ curl ];
   };
 
@@ -946,12 +1074,19 @@ in
     nativeBuildInputs = [ pkg-config ];
   };
 
+  prettyprint = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   psych = attrs: {
     buildInputs = [ libyaml ];
   };
 
   puma = attrs: {
-    buildInputs = [ openssl ];
+    buildInputs = [
+      bashNonInteractive
+      openssl
+    ];
   };
 
   "pygments.rb" = attrs: {
@@ -963,6 +1098,7 @@ in
   };
 
   railties = attrs: {
+    buildInputs = [ bashNonInteractive ];
     meta.mainProgram = "rails";
   };
 
@@ -1018,8 +1154,8 @@ in
   rmagick = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [
+      bashNonInteractive
       imagemagick
-      which
     ];
   };
 
@@ -1108,6 +1244,14 @@ in
       '';
     };
 
+  safe_yaml = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  sass = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   sassc = attrs: {
     nativeBuildInputs = [ rake ];
     dontBuild = false;
@@ -1132,6 +1276,10 @@ in
     '';
   };
 
+  sawyer = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   scrypt =
     attrs:
     lib.optionalAttrs stdenv.hostPlatform.isDarwin {
@@ -1149,8 +1297,15 @@ in
     buildInputs = [ libpq ];
   };
 
+  singleton = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   snappy = attrs: {
-    buildInputs = [ args.snappy ];
+    buildInputs = [
+      bashNonInteractive
+      args.snappy
+    ];
   };
 
   sqlite3 =
@@ -1175,6 +1330,14 @@ in
         ];
       };
 
+  standard = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
+  syntax_tree-rbs = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   rb-readline = attrs: {
     dontBuild = false;
     postPatch = ''
@@ -1196,7 +1359,14 @@ in
       pkg-config
       openssl
     ];
-    buildInputs = [ freetds ];
+    buildInputs = [
+      bashNonInteractive
+      freetds
+    ];
+  };
+
+  track_open_instances = attrs: {
+    buildInputs = [ bashNonInteractive ];
   };
 
   treetop = attrs: {
@@ -1207,6 +1377,10 @@ in
     buildInputs = [ openssl ];
   };
 
+  tsort = attrs: {
+    buildInputs = [ bashNonInteractive ];
+  };
+
   typhoeus = attrs: {
     buildInputs = [ curl ];
   };
@@ -1230,8 +1404,10 @@ in
     };
 
   uuid4r = attrs: {
-    buildInputs = [
+    nativeBuildInputs = [
       which
+    ];
+    buildInputs = [
       libossp_uuid
     ];
   };
@@ -1265,7 +1441,10 @@ in
   };
 
   zookeeper = attrs: {
-    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
+    buildInputs = [
+      bashNonInteractive
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
     # avoid failing on strchr discarding const
     env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=discarded-qualifiers";
   };
