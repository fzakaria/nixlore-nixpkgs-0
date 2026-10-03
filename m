From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] treewide: stop using lua, lua5 and luaPackages
Date: Sat, 03 Oct 2026 14:06:14 +0000
Message-ID: <569839.patch.5b4b56ec6464@nixpkgs.nixlore.dev>
In-Reply-To: <569839@nixpkgs.nixlore.dev>
References: <569839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569839/commits/5b4b56ec64648830410d636de944b208ce1fb561
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the default Lua interpreter + package set from all-packages.nix.
Packages that depended on them now depend on lua5_2_compat or
lua52Packages directly.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../editors/emacs/elisp-packages/manual-packages.nix  |  2 +-
 .../networking/irc/weechat/scripts/default.nix        |  4 ++--
 pkgs/build-support/writers/scripts.nix                |  2 +-
 pkgs/by-name/as/asc/package.nix                       |  5 ++++-
 pkgs/by-name/aw/awesome/package.nix                   |  5 ++++-
 pkgs/by-name/bo/bozohttpd/package.nix                 |  5 ++++-
 pkgs/by-name/ce/celestia/package.nix                  |  5 ++++-
 pkgs/by-name/co/collectd/plugins.nix                  |  3 ++-
 pkgs/by-name/co/corsix-th/package.nix                 |  5 ++++-
 pkgs/by-name/de/deps-fnl/package.nix                  |  4 ++--
 pkgs/by-name/de/desmume/package.nix                   |  5 ++++-
 pkgs/by-name/di/dit/package.nix                       |  5 ++++-
 pkgs/by-name/dn/dnsdist/package.nix                   |  5 ++++-
 pkgs/by-name/do/domino-chain/package.nix              |  5 ++++-
 pkgs/by-name/du/duckmarines/package.nix               |  5 ++++-
 pkgs/by-name/ei/eiskaltdcpp/package.nix               |  4 ++--
 pkgs/by-name/el/elinks/package.nix                    |  5 ++++-
 pkgs/by-name/fi/fityk/package.nix                     |  5 ++++-
 pkgs/by-name/fl/flycast/package.nix                   |  5 ++++-
 pkgs/by-name/fr/freeswitch/modules.nix                |  3 ++-
 pkgs/by-name/fs/fsuae/package.nix                     |  5 ++++-
 pkgs/by-name/gn/gnuplot/package.nix                   |  3 ++-
 pkgs/by-name/gp/gpick/package.nix                     |  5 ++++-
 pkgs/by-name/gr/grafx2/package.nix                    |  4 ++--
 pkgs/by-name/gr/gravit/package.nix                    |  4 ++--
 pkgs/by-name/hi/highlight/package.nix                 |  3 ++-
 pkgs/by-name/ic/icesl/package.nix                     |  3 ++-
 pkgs/by-name/in/instead/package.nix                   |  3 ++-
 pkgs/by-name/li/libmodsecurity/package.nix            |  5 ++++-
 pkgs/by-name/li/libresprite/package.nix               |  5 ++++-
 pkgs/by-name/li/librime-lua/package.nix               |  5 ++++-
 pkgs/by-name/li/libucl/package.nix                    |  3 ++-
 pkgs/by-name/lu/luastatus/package.nix                 |  4 ++--
 pkgs/by-name/lu/lutok/package.nix                     |  5 ++++-
 pkgs/by-name/lu/lutris/package.nix                    |  2 +-
 pkgs/by-name/lx/lxi-tools/package.nix                 |  5 ++++-
 pkgs/by-name/me/megaglest/package.nix                 |  3 ++-
 pkgs/by-name/mg/mgba/package.nix                      |  3 ++-
 pkgs/by-name/mm/mmex/package.nix                      |  5 ++++-
 pkgs/by-name/mo/monotone/package.nix                  |  3 ++-
 pkgs/by-name/mp/mpv-unwrapped/package.nix             |  3 ++-
 pkgs/by-name/mr/mrrescue/package.nix                  |  3 ++-
 pkgs/by-name/ne/nelua/package.nix                     |  4 ++--
 pkgs/by-name/ne/neomutt/package.nix                   |  5 ++++-
 pkgs/by-name/no/notion/package.nix                    |  5 ++++-
 pkgs/by-name/op/openmw/package.nix                    |  3 ++-
 pkgs/by-name/op/openscenegraph/package.nix            |  5 ++++-
 pkgs/by-name/or/orthanc/package.nix                   |  5 ++++-
 pkgs/by-name/os/osrm-backend/package.nix              |  5 ++++-
 pkgs/by-name/ow/owntracks-recorder/package.nix        |  5 ++++-
 pkgs/by-name/pd/pdns/package.nix                      |  5 ++++-
 pkgs/by-name/pi/pinsel/package.nix                    |  5 ++++-
 pkgs/by-name/pr/prosody/package.nix                   |  5 +++--
 pkgs/by-name/pr/proxmark3/package.nix                 |  5 ++++-
 pkgs/by-name/qo/qosmic/package.nix                    |  5 ++++-
 pkgs/by-name/re/redis/package.nix                     |  5 ++++-
 pkgs/by-name/ro/roccat-tools/package.nix              |  5 ++++-
 pkgs/by-name/rs/rspamd/package.nix                    |  3 ++-
 pkgs/by-name/sl/slurm/package.nix                     |  5 ++++-
 pkgs/by-name/so/sol2/package.nix                      |  5 ++++-
 pkgs/by-name/sw/swiften/package.nix                   |  5 ++++-
 pkgs/by-name/te/texworks/package.nix                  |  5 ++++-
 pkgs/by-name/ti/tio/package.nix                       |  5 ++++-
 pkgs/by-name/un/unvanquished/package.nix              |  4 ++--
 pkgs/by-name/ur/urn/package.nix                       |  3 ++-
 pkgs/by-name/va/valkey/package.nix                    |  5 ++++-
 pkgs/by-name/vi/vis/package.nix                       |  3 ++-
 pkgs/by-name/vl/vlc/package.nix                       |  6 +++---
 pkgs/by-name/wi/widelands/package.nix                 |  5 ++++-
 pkgs/by-name/xm/xmoto/package.nix                     |  5 ++++-
 pkgs/desktops/enlightenment/efl/default.nix           |  3 ++-
 pkgs/development/rocq-modules/mathcomp/default.nix    |  3 ++-
 pkgs/os-specific/bsd/freebsd/pkgs/libifconfig.nix     |  2 +-
 pkgs/servers/asterisk/default.nix                     |  3 ++-
 pkgs/servers/http/apache-httpd/2.4.nix                |  5 ++++-
 .../ibus-engines/ibus-libpinyin/default.nix           |  5 ++++-
 pkgs/top-level/all-packages.nix                       | 11 +++--------
 77 files changed, 239 insertions(+), 95 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 32210ac7497e..588971c4aa8e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -35,7 +35,7 @@ lib.packagesFromDirectoryRecursive {
       ;
   };
 
-  lua = callPackage ./manual-packages/lua { inherit (pkgs) lua; };
+  lua = callPackage ./manual-packages/lua { lua = pkgs.lua5_2_compat; };
 
   straight = callPackage ./manual-packages/straight { inherit (pkgs) git; };
 
diff --git a/pkgs/applications/networking/irc/weechat/scripts/default.nix b/pkgs/applications/networking/irc/weechat/scripts/default.nix
index 0d3805b366dc..6898a56a6357 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/default.nix
@@ -1,6 +1,6 @@
 {
   callPackage,
-  luaPackages,
+  lua52Packages,
   perlPackages,
   python3Packages,
 }:
@@ -21,7 +21,7 @@
   weechat-grep = callPackage ./weechat-grep { };
 
   weechat-matrix-bridge = callPackage ./weechat-matrix-bridge {
-    inherit (luaPackages) cjson luaffi;
+    inherit (lua52Packages) cjson luaffi;
   };
 
   weechat-matrix = python3Packages.callPackage ./weechat-matrix { };
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 9f2bbd7a8076..489bb63be53f 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1019,7 +1019,7 @@ rec {
 
     :::
   */
-  writeLua = makeLuaWriter pkgs.lua pkgs.luaPackages buildPackages.luaPackages;
+  writeLua = makeLuaWriter pkgs.lua5_2_compat pkgs.lua52Packages buildPackages.lua52Packages;
 
   writeLuaBin = name: writeLua "/bin/${name}";
 
diff --git a/pkgs/by-name/as/asc/package.nix b/pkgs/by-name/as/asc/package.nix
index 2d1bc8b33a84..12e9763b844c 100644
--- a/pkgs/by-name/as/asc/package.nix
+++ b/pkgs/by-name/as/asc/package.nix
@@ -13,7 +13,7 @@
   freetype,
   libjpeg,
   wxwidgets_3_2,
-  lua,
+  lua5_2_compat,
   perl,
   pkg-config,
   zlib,
@@ -27,6 +27,9 @@
   flac,
   libogg,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation {
   pname = "asc";
diff --git a/pkgs/by-name/aw/awesome/package.nix b/pkgs/by-name/aw/awesome/package.nix
index ee838e6c236e..7b986576c001 100644
--- a/pkgs/by-name/aw/awesome/package.nix
+++ b/pkgs/by-name/aw/awesome/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  lua,
+  lua5_2_compat,
   cairo,
   librsvg,
   cmake,
@@ -42,6 +42,9 @@
   gtk3Support ? false,
   gtk3 ? null,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 # needed for beautiful.gtk to work
 assert gtk3Support -> gtk3 != null;
diff --git a/pkgs/by-name/bo/bozohttpd/package.nix b/pkgs/by-name/bo/bozohttpd/package.nix
index b1b3c5407233..6531f5135426 100644
--- a/pkgs/by-name/bo/bozohttpd/package.nix
+++ b/pkgs/by-name/bo/bozohttpd/package.nix
@@ -5,7 +5,7 @@
   groff,
   inetutils,
   libxcrypt,
-  lua,
+  lua5_2_compat,
   openssl,
   stdenv,
   wget,
@@ -19,6 +19,9 @@
   luaSupport ? !minimal,
   htpasswdSupport ? !minimal,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bozohttpd";
diff --git a/pkgs/by-name/ce/celestia/package.nix b/pkgs/by-name/ce/celestia/package.nix
index 0c7c379628a8..44797ee6a3c4 100644
--- a/pkgs/by-name/ce/celestia/package.nix
+++ b/pkgs/by-name/ce/celestia/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libglut,
   libjpeg_turbo,
-  lua,
+  lua5_2_compat,
   libGLU,
   libGL,
   perl,
@@ -24,6 +24,9 @@
   callPackage,
   celestia-content ? callPackage ./content.nix { },
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "celestia";
diff --git a/pkgs/by-name/co/collectd/plugins.nix b/pkgs/by-name/co/collectd/plugins.nix
index b871112d14bf..691076d40c52 100644
--- a/pkgs/by-name/co/collectd/plugins.nix
+++ b/pkgs/by-name/co/collectd/plugins.nix
@@ -23,7 +23,7 @@
   libsigrok,
   libvirt,
   libxml2,
-  lua,
+  lua5_2_compat,
   lvm2,
   lm_sensors,
   mongoc,
@@ -48,6 +48,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   # Plugins that have dependencies.
   # Please help to extend these!
   plugins = {
diff --git a/pkgs/by-name/co/corsix-th/package.nix b/pkgs/by-name/co/corsix-th/package.nix
index 0296281edf25..3e8a1ee8607e 100644
--- a/pkgs/by-name/co/corsix-th/package.nix
+++ b/pkgs/by-name/co/corsix-th/package.nix
@@ -7,7 +7,7 @@
   doxygen,
   ffmpeg,
   freetype,
-  lua,
+  lua5_2_compat,
   makeWrapper,
   SDL2,
   SDL2_mixer,
@@ -15,6 +15,9 @@
   # Update
   nix-update-script,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "corsix-th";
diff --git a/pkgs/by-name/de/deps-fnl/package.nix b/pkgs/by-name/de/deps-fnl/package.nix
index 82aeae7a2a6a..10c8ea77d7e8 100644
--- a/pkgs/by-name/de/deps-fnl/package.nix
+++ b/pkgs/by-name/de/deps-fnl/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitLab,
   stdenv,
-  luaPackages,
+  lua52Packages,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     # deps requires argv0 to be fennel as an executable lua script
     # skipping the luarocks wrapper is fine here
-    fennelLua=$(echo ${luaPackages.fennel}/fennel*/fennel/*/bin/fennel)
+    fennelLua=$(echo ${lua52Packages.fennel}/fennel*/fennel/*/bin/fennel)
     substitute deps $out/bin/deps \
       --replace-fail '#!/usr/bin/env fennel' "#!$fennelLua"
     chmod +x $out/bin/deps
diff --git a/pkgs/by-name/de/desmume/package.nix b/pkgs/by-name/de/desmume/package.nix
index 11292e32d42f..b45559c0a789 100644
--- a/pkgs/by-name/de/desmume/package.nix
+++ b/pkgs/by-name/de/desmume/package.nix
@@ -14,7 +14,7 @@
   libxmu,
   libpcap,
   libtool,
-  lua,
+  lua5_2_compat,
   meson,
   ninja,
   openal,
@@ -23,6 +23,9 @@
   tinyxml,
   zlib,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "desmume";
diff --git a/pkgs/by-name/di/dit/package.nix b/pkgs/by-name/di/dit/package.nix
index d858dbc7eeb6..206062ce4a8f 100644
--- a/pkgs/by-name/di/dit/package.nix
+++ b/pkgs/by-name/di/dit/package.nix
@@ -4,8 +4,11 @@
   stdenv,
   libiconv,
   ncurses,
-  lua,
+  lua5_2_compat,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dit";
diff --git a/pkgs/by-name/dn/dnsdist/package.nix b/pkgs/by-name/dn/dnsdist/package.nix
index eb4b2dabd680..fdc13c162daf 100644
--- a/pkgs/by-name/dn/dnsdist/package.nix
+++ b/pkgs/by-name/dn/dnsdist/package.nix
@@ -8,7 +8,7 @@
   libcap,
   libedit,
   libsodium,
-  lua,
+  lua5_2_compat,
   net-snmp,
   nghttp2,
   nixosTests,
@@ -23,6 +23,9 @@
   xdp-tools,
   zlib,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dnsdist";
diff --git a/pkgs/by-name/do/domino-chain/package.nix b/pkgs/by-name/do/domino-chain/package.nix
index d3398b782f39..0b9680ff5fdc 100644
--- a/pkgs/by-name/do/domino-chain/package.nix
+++ b/pkgs/by-name/do/domino-chain/package.nix
@@ -8,7 +8,7 @@
   gettext,
   imagemagick,
   libpng,
-  lua,
+  lua5_2_compat,
   pkg-config,
   povray,
   SDL2,
@@ -17,6 +17,9 @@
   SDL2_ttf,
   zlib,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "domino-chain";
diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
index 436023074cce..6dc33196c296 100644
--- a/pkgs/by-name/du/duckmarines/package.nix
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -4,12 +4,15 @@
   fetchFromGitHub,
   fetchurl,
   love,
-  lua,
+  lua5_2_compat,
   makeWrapper,
   makeDesktopItem,
   strip-nondeterminism,
   zip,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation rec {
   pname = "duckmarines";
diff --git a/pkgs/by-name/ei/eiskaltdcpp/package.nix b/pkgs/by-name/ei/eiskaltdcpp/package.nix
index f2d18858c0f1..2ad7093b1981 100644
--- a/pkgs/by-name/ei/eiskaltdcpp/package.nix
+++ b/pkgs/by-name/ei/eiskaltdcpp/package.nix
@@ -11,7 +11,7 @@
   pcre2,
   libidn2,
   libidn,
-  lua5,
+  lua5_2_compat,
   miniupnpc,
   aspell,
   gettext,
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     pcre2
     libidn2
     libidn
-    lua5
+    lua5_2_compat
     miniupnpc
     aspell
     gettext
diff --git a/pkgs/by-name/el/elinks/package.nix b/pkgs/by-name/el/elinks/package.nix
index 1710ddacccb3..5f24438ac799 100644
--- a/pkgs/by-name/el/elinks/package.nix
+++ b/pkgs/by-name/el/elinks/package.nix
@@ -20,7 +20,7 @@
   libidn2,
   tre,
   expat,
-  lua,
+  lua5_2_compat,
   curl,
   libcss,
   libdom,
@@ -34,6 +34,9 @@
   perl ? null,
   # re-add javascript support when upstream supports modern spidermonkey
 }:
+let
+  lua = lua5_2_compat;
+in
 
 assert enableGuile -> guile != null;
 assert enablePython -> python != null;
diff --git a/pkgs/by-name/fi/fityk/package.nix b/pkgs/by-name/fi/fityk/package.nix
index 49eaf2911318..115f23fedc6a 100644
--- a/pkgs/by-name/fi/fityk/package.nix
+++ b/pkgs/by-name/fi/fityk/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   wxwidgets_3_2,
   boost186,
-  lua,
+  lua5_2_compat,
   zlib,
   bzip2,
   xylib,
@@ -13,6 +13,9 @@
   gnuplot,
   swig,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fityk";
diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
index 6cd6a50a6e0c..dec2782dbfb1 100644
--- a/pkgs/by-name/fl/flycast/package.nix
+++ b/pkgs/by-name/fl/flycast/package.nix
@@ -10,13 +10,16 @@
   libao,
   libpulseaudio,
   libzip,
-  lua,
+  lua5_2_compat,
   miniupnpc,
   SDL2,
   systemdLibs,
   vulkan-loader,
   moltenvk,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flycast";
diff --git a/pkgs/by-name/fr/freeswitch/modules.nix b/pkgs/by-name/fr/freeswitch/modules.nix
index 88c44adeeabe..d7497d812ea0 100644
--- a/pkgs/by-name/fr/freeswitch/modules.nix
+++ b/pkgs/by-name/fr/freeswitch/modules.nix
@@ -5,7 +5,7 @@
   libogg,
   libctb,
   gsmlib,
-  lua,
+  lua5_2_compat,
   curl,
   ffmpeg,
   libmysqlclient,
@@ -16,6 +16,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
 
   mk = path: inputs: { inherit path inputs; };
 
diff --git a/pkgs/by-name/fs/fsuae/package.nix b/pkgs/by-name/fs/fsuae/package.nix
index 7854c414d357..8ede69e01818 100644
--- a/pkgs/by-name/fs/fsuae/package.nix
+++ b/pkgs/by-name/fs/fsuae/package.nix
@@ -11,7 +11,7 @@
   libmpeg2,
   libx11,
   libxi,
-  lua,
+  lua5_2_compat,
   openal,
   pkg-config,
   strip-nondeterminism,
@@ -20,6 +20,9 @@
   zlib,
   nix-update-script,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fsuae";
diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
index 5722934e0cb2..80e87532a592 100644
--- a/pkgs/by-name/gn/gnuplot/package.nix
+++ b/pkgs/by-name/gn/gnuplot/package.nix
@@ -14,7 +14,7 @@
   withTeXLive ? false,
   texliveSmall,
   withLua ? false,
-  lua,
+  lua5_2_compat,
   withCaca ? false,
   libcaca,
   libx11,
@@ -32,6 +32,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   withX = !aquaterm && !stdenv.hostPlatform.isDarwin;
 in
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/gp/gpick/package.nix b/pkgs/by-name/gp/gpick/package.nix
index 967aae905238..c48fbfc3d865 100644
--- a/pkgs/by-name/gp/gpick/package.nix
+++ b/pkgs/by-name/gp/gpick/package.nix
@@ -6,10 +6,13 @@
   ragel,
   pkg-config,
   wrapGAppsHook3,
-  lua,
+  lua5_2_compat,
   fetchpatch,
   lib,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpick";
diff --git a/pkgs/by-name/gr/grafx2/package.nix b/pkgs/by-name/gr/grafx2/package.nix
index 83dfd7878094..9b145738d5d6 100644
--- a/pkgs/by-name/gr/grafx2/package.nix
+++ b/pkgs/by-name/gr/grafx2/package.nix
@@ -10,7 +10,7 @@
   libpng,
   libtiff,
   libx11,
-  lua5,
+  lua5_2_compat,
   pkg-config,
   zlib,
 }:
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libtiff
     libx11
-    lua5
+    lua5_2_compat
     zlib
   ];
 
diff --git a/pkgs/by-name/gr/gravit/package.nix b/pkgs/by-name/gr/gravit/package.nix
index 7b04fa94285a..9f96fb30e3fc 100644
--- a/pkgs/by-name/gr/gravit/package.nix
+++ b/pkgs/by-name/gr/gravit/package.nix
@@ -11,7 +11,7 @@
   libGLU,
   libGL,
   libpng,
-  lua5,
+  lua5_2_compat,
   autoconf,
   automake,
   mesa,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL
     SDL_ttf
     SDL_image
-    lua5
+    lua5_2_compat
     libpng
     libsm
     libice
diff --git a/pkgs/by-name/hi/highlight/package.nix b/pkgs/by-name/hi/highlight/package.nix
index 65109bbd4281..efc5d403670a 100644
--- a/pkgs/by-name/hi/highlight/package.nix
+++ b/pkgs/by-name/hi/highlight/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   getopt,
-  lua,
+  lua5_2_compat,
   boost,
   libxcrypt,
   pkg-config,
@@ -13,6 +13,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   self = stdenv.mkDerivation (finalAttrs: {
     pname = "highlight";
     version = "4.21";
diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index b319368f0247..9fa59b944257 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -12,7 +12,7 @@
   libsm,
   libxext,
   glibc,
-  lua,
+  lua5_2_compat,
   luabind,
   glfw,
   libgccjit,
@@ -20,6 +20,7 @@
   makeWrapper,
 }:
 let
+  lua = lua5_2_compat;
   lpath = lib.makeLibraryPath [
     libxmu
     libxi
diff --git a/pkgs/by-name/in/instead/package.nix b/pkgs/by-name/in/instead/package.nix
index 312d04704c3f..cc82efbb821a 100644
--- a/pkgs/by-name/in/instead/package.nix
+++ b/pkgs/by-name/in/instead/package.nix
@@ -7,12 +7,13 @@
   SDL2_image,
   SDL2_mixer,
   pkg-config,
-  lua,
+  lua5_2_compat,
   zlib,
   unzip,
 }:
 
 let
+  lua = lua5_2_compat;
   # I took several games at random from https://instead.syscall.ru/games/
   games = [
     (fetchurl {
diff --git a/pkgs/by-name/li/libmodsecurity/package.nix b/pkgs/by-name/li/libmodsecurity/package.nix
index 6baec57daee1..923680e29320 100644
--- a/pkgs/by-name/li/libmodsecurity/package.nix
+++ b/pkgs/by-name/li/libmodsecurity/package.nix
@@ -11,12 +11,15 @@
   libmaxminddb,
   libxml2,
   lmdb,
-  lua,
+  lua5_2_compat,
   pcre2,
   ssdeep,
   yajl,
   nixosTests,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmodsecurity";
diff --git a/pkgs/by-name/li/libresprite/package.nix b/pkgs/by-name/li/libresprite/package.nix
index 5e9898612924..c6081747647a 100644
--- a/pkgs/by-name/li/libresprite/package.nix
+++ b/pkgs/by-name/li/libresprite/package.nix
@@ -21,10 +21,13 @@
   zlib,
   SDL2,
   SDL2_image,
-  lua,
+  lua5_2_compat,
 
   nixosTests,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libresprite";
diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index ba0ff5cb9553..c86f82f8f7ac 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -3,8 +3,11 @@
   stdenvNoCC,
   fetchFromGitHub,
   unstableGitUpdater,
-  lua,
+  lua5_2_compat,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
diff --git a/pkgs/by-name/li/libucl/package.nix b/pkgs/by-name/li/libucl/package.nix
index 65350dc3d778..c8986a9b59c3 100644
--- a/pkgs/by-name/li/libucl/package.nix
+++ b/pkgs/by-name/li/libucl/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   autoreconfHook,
   curl,
-  lua,
+  lua5_2_compat,
   openssl,
   features ? {
     urls = false;
@@ -19,6 +19,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   featureDeps = {
     urls = [ curl ];
     signatures = [ openssl ];
diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
index b92aaa6a742f..3eee0074b3b8 100644
--- a/pkgs/by-name/lu/luastatus/package.nix
+++ b/pkgs/by-name/lu/luastatus/package.nix
@@ -19,7 +19,7 @@
   util-linux,
   libselinux,
   libsepol,
-  lua5,
+  lua5_2_compat,
   docutils,
   libxcb,
   libx11,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     pcre2
     util-linux
-    lua5
+    lua5_2_compat
     docutils
   ];
 
diff --git a/pkgs/by-name/lu/lutok/package.nix b/pkgs/by-name/lu/lutok/package.nix
index 144854abb9e4..d112e086fc47 100644
--- a/pkgs/by-name/lu/lutok/package.nix
+++ b/pkgs/by-name/lu/lutok/package.nix
@@ -5,10 +5,13 @@
   atf,
   autoreconfHook,
   kyua,
-  lua,
+  lua5_2_compat,
   pkg-config,
   gitUpdater,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 lib.fix (
   drv:
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 2ec975da987d..bb2b351b3c3c 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -87,7 +87,7 @@ buildFHSEnv {
       libnghttp2
 
       # Desmume
-      lua
+      lua5_2_compat
       agg
       soundtouch
       openal
diff --git a/pkgs/by-name/lx/lxi-tools/package.nix b/pkgs/by-name/lx/lxi-tools/package.nix
index 100d34c13075..61bda691eca9 100644
--- a/pkgs/by-name/lx/lxi-tools/package.nix
+++ b/pkgs/by-name/lx/lxi-tools/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   liblxi,
   readline,
-  lua,
+  lua5_2_compat,
   bash-completion,
   wrapGAppsHook4,
   glib,
@@ -21,6 +21,9 @@
   gsettings-desktop-schemas,
   withGui ? false,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation rec {
   pname = "lxi-tools";
diff --git a/pkgs/by-name/me/megaglest/package.nix b/pkgs/by-name/me/megaglest/package.nix
index 27ed4c25f9f4..e875c0c086fc 100644
--- a/pkgs/by-name/me/megaglest/package.nix
+++ b/pkgs/by-name/me/megaglest/package.nix
@@ -8,7 +8,7 @@
   SDL2,
   xercesc,
   openal,
-  lua,
+  lua5_2_compat,
   libvlc,
   libjpeg,
   wxwidgets_3_2,
@@ -35,6 +35,7 @@
   fetchpatch,
 }:
 let
+  lua = lua5_2_compat;
   version = "3.13.0";
   lib-env = buildEnv {
     name = "megaglest-lib-env";
diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
index 651badb289a7..6834c5243eee 100644
--- a/pkgs/by-name/mg/mgba/package.nix
+++ b/pkgs/by-name/mg/mgba/package.nix
@@ -10,7 +10,7 @@
   libepoxy,
   libsForQt5,
   libzip,
-  lua,
+  lua5_2_compat,
   minizip,
   pkg-config,
   stdenv,
@@ -19,6 +19,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   inherit (libsForQt5)
     qtbase
     qtmultimedia
diff --git a/pkgs/by-name/mm/mmex/package.nix b/pkgs/by-name/mm/mmex/package.nix
index 5dde256cfdb9..eef5198f537b 100644
--- a/pkgs/by-name/mm/mmex/package.nix
+++ b/pkgs/by-name/mm/mmex/package.nix
@@ -14,9 +14,12 @@
   sqlite,
   wxwidgets_3_2,
   gtk3,
-  lua,
+  lua5_2_compat,
   wxsqlite3,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "money-manager-ex";
diff --git a/pkgs/by-name/mo/monotone/package.nix b/pkgs/by-name/mo/monotone/package.nix
index 46f8117c6b4f..853ab4aae017 100644
--- a/pkgs/by-name/mo/monotone/package.nix
+++ b/pkgs/by-name/mo/monotone/package.nix
@@ -6,7 +6,7 @@
   boost,
   zlib,
   libidn,
-  lua,
+  lua5_2_compat,
   pcre2,
   sqlite,
   perl,
@@ -24,6 +24,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   perlVersion = lib.getVersion perl;
 in
 
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 51eeefb9a040..ffa66bb6174d 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -36,7 +36,7 @@
   libva,
   libvdpau,
   libxkbcommon,
-  lua,
+  lua5_2_compat,
   makeBinaryWrapper,
   libgbm,
   meson,
@@ -90,6 +90,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   luaEnv = lua.withPackages (ps: with ps; [ luasocket ]);
 in
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index f765f4c6c75f..d6d83862ce86 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchurl,
   love,
-  lua,
+  lua5_2_compat,
   makeWrapper,
   makeDesktopItem,
   strip-nondeterminism,
@@ -12,6 +12,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/mrrescue.png";
     sha256 = "1y5ahf0m01i1ch03axhvp2kqc6lc1yvh59zgvgxw4w7y3jryw20k";
diff --git a/pkgs/by-name/ne/nelua/package.nix b/pkgs/by-name/ne/nelua/package.nix
index 864c0b710eae..a9e251d0dbc2 100644
--- a/pkgs/by-name/ne/nelua/package.nix
+++ b/pkgs/by-name/ne/nelua/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  luaPackages,
+  lua52Packages,
   unstableGitUpdater,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  nativeCheckInputs = [ luaPackages.luacheck ];
+  nativeCheckInputs = [ lua52Packages.luacheck ];
 
   doCheck = true;
 
diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
index ff97c41d134d..5ec643742391 100644
--- a/pkgs/by-name/ne/neomutt/package.nix
+++ b/pkgs/by-name/ne/neomutt/package.nix
@@ -17,7 +17,7 @@
   libxml2,
   notmuch,
   openssl,
-  lua,
+  lua5_2_compat,
   lmdb,
   libxslt,
   docbook_xsl,
@@ -36,6 +36,9 @@
   withContrib ? true,
   withNotmuch ? true,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 assert lib.warnIf enableMixmaster
   "Support for mixmaster has been removed from neomutt since the 20241002 release"
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index 46142ce9937b..75f97dd58235 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -12,7 +12,7 @@
   libxft,
   libxinerama,
   libxrandr,
-  lua,
+  lua5_2_compat,
   makeWrapper,
   pkg-config,
   readline,
@@ -20,6 +20,9 @@
   xmessage,
   xterm,
 }:
+let
+  lua = lua5_2_compat;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "notion";
   version = "4.0.4";
diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
index db2eac9f4c96..bee4d32a30a4 100644
--- a/pkgs/by-name/op/openmw/package.nix
+++ b/pkgs/by-name/op/openmw/package.nix
@@ -12,7 +12,7 @@
   collada-dom,
   ffmpeg,
   libxt,
-  lua,
+  lua5_2_compat,
   luajit,
   lz4,
   mygui,
@@ -27,6 +27,7 @@
   GLPreference ? "GLVND",
 }:
 let
+  lua = lua5_2_compat;
   inherit (stdenv.hostPlatform) isDarwin isLinux isAarch64;
   isAarch64Linux = isLinux && isAarch64;
 in
diff --git a/pkgs/by-name/op/openscenegraph/package.nix b/pkgs/by-name/op/openscenegraph/package.nix
index 36717494c811..6d62d3778d93 100644
--- a/pkgs/by-name/op/openscenegraph/package.nix
+++ b/pkgs/by-name/op/openscenegraph/package.nix
@@ -49,7 +49,7 @@
   lasSupport ? false,
   liblas,
   luaSupport ? false,
-  lua,
+  lua5_2_compat,
   sdlSupport ? false,
   SDL2,
   restSupport ? false,
@@ -58,6 +58,9 @@
   withExamples ? false,
   fltk,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openscenegraph";
diff --git a/pkgs/by-name/or/orthanc/package.nix b/pkgs/by-name/or/orthanc/package.nix
index 5bb7cc92fe88..081e560246d3 100644
--- a/pkgs/by-name/or/orthanc/package.nix
+++ b/pkgs/by-name/or/orthanc/package.nix
@@ -14,7 +14,7 @@
   libpng,
   libuuid,
   log4cplus,
-  lua,
+  lua5_2_compat,
   openssl,
   protobuf,
   pugixml,
@@ -25,6 +25,9 @@
   nixosTests,
   orthanc-framework,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "orthanc";
diff --git a/pkgs/by-name/os/osrm-backend/package.nix b/pkgs/by-name/os/osrm-backend/package.nix
index d7ec50185862..cc49ba975216 100644
--- a/pkgs/by-name/os/osrm-backend/package.nix
+++ b/pkgs/by-name/os/osrm-backend/package.nix
@@ -8,12 +8,15 @@
   libxml2,
   libzip,
   boost,
-  lua,
+  lua5_2_compat,
   luabind,
   onetbb,
   expat,
   nixosTests,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osrm-backend";
diff --git a/pkgs/by-name/ow/owntracks-recorder/package.nix b/pkgs/by-name/ow/owntracks-recorder/package.nix
index f51552a24125..8f88f22977ca 100644
--- a/pkgs/by-name/ow/owntracks-recorder/package.nix
+++ b/pkgs/by-name/ow/owntracks-recorder/package.nix
@@ -7,13 +7,16 @@
   curl,
   openssl,
   lmdb,
-  lua,
+  lua5_2_compat,
   libsodium,
   libuuid,
   libconfig,
   testers,
   owntracks-recorder,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "owntracks-recorder";
diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
index ab8584a90694..5372e01f8b9c 100644
--- a/pkgs/by-name/pd/pdns/package.nix
+++ b/pkgs/by-name/pd/pdns/package.nix
@@ -13,7 +13,7 @@
   systemd,
   mariadb-connector-c,
   libpq,
-  lua,
+  lua5_2_compat,
   openldap,
   geoip,
   curl,
@@ -21,6 +21,9 @@
   lmdb,
   tinycdb,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns";
diff --git a/pkgs/by-name/pi/pinsel/package.nix b/pkgs/by-name/pi/pinsel/package.nix
index c463ed8d91ac..443693783315 100644
--- a/pkgs/by-name/pi/pinsel/package.nix
+++ b/pkgs/by-name/pi/pinsel/package.nix
@@ -4,9 +4,12 @@
   fetchFromGitHub,
   pkg-config,
   gtk3,
-  lua,
+  lua5_2_compat,
   glib,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation {
   pname = "pinsel";
diff --git a/pkgs/by-name/pr/prosody/package.nix b/pkgs/by-name/pr/prosody/package.nix
index 9f613accd815..8faba0f153be 100644
--- a/pkgs/by-name/pr/prosody/package.nix
+++ b/pkgs/by-name/pr/prosody/package.nix
@@ -8,7 +8,7 @@
   fetchhg,
   buildPackages,
   icu,
-  lua,
+  lua5_2_compat,
   nixosTests,
   withDBI ? true,
   # use withExtraLibs to add additional dependencies of community modules
@@ -19,6 +19,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   luaEnv = lua.withPackages (
     p:
     with p;
@@ -72,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--ostype=linux"
-    "--with-lua-bin=${lib.getBin buildPackages.lua}/bin"
+    "--with-lua-bin=${lib.getBin buildPackages.lua5_2_compat}/bin"
     "--with-lua-include=${luaEnv}/include"
     "--with-lua=${luaEnv}"
     "--c-compiler=${stdenv.cc.targetPrefix}cc"
diff --git a/pkgs/by-name/pr/proxmark3/package.nix b/pkgs/by-name/pr/proxmark3/package.nix
index b5dc7d338c39..31deb35a281d 100644
--- a/pkgs/by-name/pr/proxmark3/package.nix
+++ b/pkgs/by-name/pr/proxmark3/package.nix
@@ -10,7 +10,7 @@
   jansson,
   gd,
   whereami,
-  lua,
+  lua5_2_compat,
   lz4,
   udevCheckHook,
   nix-update-script,
@@ -27,6 +27,9 @@
   hardwarePlatformExtras ? lib.optionalString withBlueshark "BTADDON",
   standalone ? "LF_SAMYRUN",
 }:
+let
+  lua = lua5_2_compat;
+in
 assert withBlueshark -> stdenv.hostPlatform.isLinux;
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxmark3";
diff --git a/pkgs/by-name/qo/qosmic/package.nix b/pkgs/by-name/qo/qosmic/package.nix
index 0a88fe0ae549..c3197267c76f 100644
--- a/pkgs/by-name/qo/qosmic/package.nix
+++ b/pkgs/by-name/qo/qosmic/package.nix
@@ -4,13 +4,16 @@
   fetchpatch,
   libsForQt5,
   pkg-config,
-  lua,
+  lua5_2_compat,
   flam3,
   libxml2,
   libpng,
   libjpeg,
   lib,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qosmic";
diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 89dc58763bd0..e6e63c0b9477 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch2,
   apple-sdk,
-  lua,
+  lua5_2_compat,
   jemalloc,
   pkg-config,
   nixosTests,
@@ -24,6 +24,9 @@
   # their custom patched version of jemalloc.
   useSystemJemalloc ? true,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
diff --git a/pkgs/by-name/ro/roccat-tools/package.nix b/pkgs/by-name/ro/roccat-tools/package.nix
index 52490fd76c06..7c7fa8025a2e 100644
--- a/pkgs/by-name/ro/roccat-tools/package.nix
+++ b/pkgs/by-name/ro/roccat-tools/package.nix
@@ -9,13 +9,16 @@
   dbus-glib,
   libgaminggear,
   libgudev,
-  lua,
+  lua5_2_compat,
   harfbuzz,
   runtimeShell,
   coreutils,
   kmod,
   udevCheckHook,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation rec {
   pname = "roccat-tools";
diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 3e28da90dc4b..72daa47029e2 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -18,7 +18,7 @@
   lapack,
   libarchive,
   libsodium,
-  lua,
+  lua5_2_compat,
   luajit,
   openssl,
   pcre2,
@@ -36,6 +36,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   inherit (lib)
     cmakeFeature
     ;
diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
index fd752adb4267..da8744b94ec6 100644
--- a/pkgs/by-name/sl/slurm/package.nix
+++ b/pkgs/by-name/sl/slurm/package.nix
@@ -17,7 +17,7 @@
   libbpf,
   ncurses,
   libmysqlclient,
-  lua,
+  lua5_2_compat,
   hwloc,
   numactl,
   readline,
@@ -39,6 +39,9 @@
   symlinkJoin,
   s2n-tls,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slurm";
diff --git a/pkgs/by-name/so/sol2/package.nix b/pkgs/by-name/so/sol2/package.nix
index 4f25786ce367..bcee5009a4e8 100644
--- a/pkgs/by-name/so/sol2/package.nix
+++ b/pkgs/by-name/so/sol2/package.nix
@@ -3,8 +3,11 @@
   lib,
   stdenv,
   cmake,
-  lua,
+  lua5_2_compat,
 }:
+let
+  lua = lua5_2_compat;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sol2";
   version = "3.5.0";
diff --git a/pkgs/by-name/sw/swiften/package.nix b/pkgs/by-name/sw/swiften/package.nix
index b3ccb17599ee..6c34a095b95f 100644
--- a/pkgs/by-name/sw/swiften/package.nix
+++ b/pkgs/by-name/sw/swiften/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   libidn,
-  lua,
+  lua5_2_compat,
   miniupnpc,
   expat,
   zlib,
@@ -14,6 +14,9 @@
   boost186,
   scons,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swiften";
diff --git a/pkgs/by-name/te/texworks/package.nix b/pkgs/by-name/te/texworks/package.nix
index 404248b63936..3f474841dc8e 100644
--- a/pkgs/by-name/te/texworks/package.nix
+++ b/pkgs/by-name/te/texworks/package.nix
@@ -8,10 +8,13 @@
   qt6Packages,
   hunspell,
   withLua ? true,
-  lua,
+  lua5_2_compat,
   withPython ? true,
   python3,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "texworks";
diff --git a/pkgs/by-name/ti/tio/package.nix b/pkgs/by-name/ti/tio/package.nix
index b8bfd1fbd08f..c88e09a2e43e 100644
--- a/pkgs/by-name/ti/tio/package.nix
+++ b/pkgs/by-name/ti/tio/package.nix
@@ -7,9 +7,12 @@
   pkg-config,
   glib,
   inih,
-  lua,
+  lua5_2_compat,
   bash-completion,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tio";
diff --git a/pkgs/by-name/un/unvanquished/package.nix b/pkgs/by-name/un/unvanquished/package.nix
index bf1133275743..e907c722d4cb 100644
--- a/pkgs/by-name/un/unvanquished/package.nix
+++ b/pkgs/by-name/un/unvanquished/package.nix
@@ -21,7 +21,7 @@
   libvorbis,
   libwebp,
   libx11,
-  lua5,
+  lua5_2_compat,
   makeDesktopItem,
   ncurses,
   nettle,
@@ -158,7 +158,7 @@ stdenv.mkDerivation rec {
     zlib
     ncurses
     geoip
-    lua5
+    lua5_2_compat
     nettle
     curl
     sdl3
diff --git a/pkgs/by-name/ur/urn/package.nix b/pkgs/by-name/ur/urn/package.nix
index e8240a44650c..b9617f07b9df 100644
--- a/pkgs/by-name/ur/urn/package.nix
+++ b/pkgs/by-name/ur/urn/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
   buildEnv,
   makeWrapper,
-  lua,
+  lua5_2_compat,
   luajit,
   readline,
   useLuaJit ? false,
@@ -12,6 +12,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   version = "0.7.2";
   # Build a sort of "union package" with all the native dependencies we
   # have: Lua (or LuaJIT), readline, etc. Then, we can depend on this
diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index b6cfce9139d4..00984ee2d82f 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  lua,
+  lua5_2_compat,
   jemalloc,
   pkg-config,
   nixosTests,
@@ -22,6 +22,9 @@
   # their custom patched version of jemalloc.
   useSystemJemalloc ? true,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
diff --git a/pkgs/by-name/vi/vis/package.nix b/pkgs/by-name/vi/vis/package.nix
index ec242273647b..3623a49026ba 100644
--- a/pkgs/by-name/vi/vis/package.nix
+++ b/pkgs/by-name/vi/vis/package.nix
@@ -8,13 +8,14 @@
   makeDesktopItem,
   ncurses,
   libtermkey,
-  lua,
+  lua5_2_compat,
   tre,
   acl,
   libselinux,
 }:
 
 let
+  lua = lua5_2_compat;
   luaEnv = lua.withPackages (ps: [ ps.lpeg ]);
 in
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 3148af6652b2..85270f9b69b6 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -62,7 +62,7 @@
   libvorbis,
   libxml2,
   live555,
-  lua5,
+  lua5_2_compat,
   ncurses,
   nix-update-script,
   perl,
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     bison
     flex
-    lua5
+    lua5_2_compat
     perl
     pkg-config
     removeReferencesTo
@@ -184,7 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
     libva
     libvorbis
     libxml2
-    lua5
+    lua5_2_compat
     ncurses
     samba
     schroedinger
diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index ccc9bc3bb6f1..6593fb4c56ae 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -18,7 +18,7 @@
   icu,
   installShellFiles,
   libpng,
-  lua,
+  lua5_2_compat,
   python3,
   zlib,
   minizip,
@@ -28,6 +28,9 @@
   libxext,
   libx11,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation rec {
   pname = "widelands";
diff --git a/pkgs/by-name/xm/xmoto/package.nix b/pkgs/by-name/xm/xmoto/package.nix
index 05f4b59b70e9..47c4dea7dc9c 100644
--- a/pkgs/by-name/xm/xmoto/package.nix
+++ b/pkgs/by-name/xm/xmoto/package.nix
@@ -10,7 +10,7 @@
   libjpeg,
   libxml2,
   xz,
-  lua,
+  lua5_2_compat,
   ode,
   libGL,
   libGLU,
@@ -24,6 +24,9 @@
   libxdg_basedir,
   zlib,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation rec {
   pname = "xmoto";
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 5bde39c8e2eb..78d7e04fc19e 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -39,7 +39,7 @@
   libtiff,
   libwebp,
   libxkbcommon,
-  lua,
+  lua5_2_compat,
   lz4,
   mesa-gl-headers,
   mint-x-icons,
@@ -71,6 +71,7 @@
   directoryListingUpdater,
 }:
 let
+  lua = lua5_2_compat;
   inherit (lib)
     mesonBool
     mesonOption
diff --git a/pkgs/development/rocq-modules/mathcomp/default.nix b/pkgs/development/rocq-modules/mathcomp/default.nix
index e08e3878d562..cb4c64c88139 100644
--- a/pkgs/development/rocq-modules/mathcomp/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp/default.nix
@@ -14,7 +14,7 @@
   lib,
   ncurses,
   graphviz,
-  lua,
+  lua5_2_compat,
   fetchzip,
   mkRocqDerivation,
   withDoc ? false,
@@ -27,6 +27,7 @@
 }@args:
 
 let
+  lua = lua5_2_compat;
   repo = "mathcomp";
   owner = "math-comp";
   withDoc = single && (args.withDoc or false);
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libifconfig.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libifconfig.nix
index 4d7ab09b0c00..7f142211d0e7 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libifconfig.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libifconfig.nix
@@ -5,5 +5,5 @@ mkDerivation {
     "tools/lua"
     "lib/libc/Versions.def"
   ];
-  LUA = "${buildPackages.lua}/bin/lua";
+  LUA = "${buildPackages.lua5_2_compat}/bin/lua";
 }
diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index efb9949e2cdc..2d06c943eaf1 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -15,7 +15,7 @@
   dmidecode,
   libuuid,
   newt,
-  lua,
+  lua5_2_compat,
   speex,
   libopus,
   opusfile,
@@ -36,6 +36,7 @@
 }:
 
 let
+  lua = lua5_2_compat;
   common =
     {
       version,
diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 0579881d2421..e449ce70cf56 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -31,10 +31,13 @@
   brotliSupport ? true,
   brotli,
   luaSupport ? false,
-  lua5,
+  lua5_2_compat,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   systemdLibs,
 }:
+let
+  lua5 = lua5_2_compat;
+in
 
 stdenv.mkDerivation rec {
   pname = "apache-httpd";
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
index 4c4e7b813dff..68ec32c5fb7d 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
@@ -15,12 +15,15 @@
   glib,
   gtk3,
   python3,
-  lua,
+  lua5_2_compat,
   opencc,
   libsoup_3,
   json-glib,
   libnotify,
 }:
+let
+  lua = lua5_2_compat;
+in
 
 stdenv.mkDerivation rec {
   pname = "ibus-libpinyin";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7ffa660db8c..2365d6f1aadd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4341,9 +4341,6 @@ with pkgs;
     luajit_openresty
     ;
 
-  lua5 = lua5_2_compat;
-  lua = lua5;
-
   lua51Packages = recurseIntoAttrs lua5_1.pkgs;
   lua52Packages = recurseIntoAttrs lua5_2.pkgs;
   lua53Packages = recurseIntoAttrs lua5_3.pkgs;
@@ -4351,12 +4348,10 @@ with pkgs;
   lua55Packages = recurseIntoAttrs lua5_5.pkgs;
   luajitPackages = recurseIntoAttrs luajit.pkgs;
 
-  luaPackages = lua52Packages;
-
   luajit = if stdenv.hostPlatform.isRiscV64 then luajit_openresty else luajit_2_1;
 
-  luarocks = luaPackages.luarocks;
-  luarocks-nix = luaPackages.luarocks-nix;
+  luarocks = lua52Packages.luarocks;
+  luarocks-nix = lua52Packages.luarocks-nix;
 
   ### END OF LUA
 
@@ -5167,7 +5162,7 @@ with pkgs;
 
   radare2 = callPackage ../development/tools/analysis/radare2 (
     {
-      lua = lua5;
+      lua = lua5_2_compat;
     }
     // (config.radare or { })
   );
