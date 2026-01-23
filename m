From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: fetchFromGitea -> fetchFromCodeberg
Date: Fri, 23 Jan 2026 23:57:07 +0000
Message-ID: <483216.patch.3562403503f7@nixpkgs.nixlore.dev>
In-Reply-To: <483216@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216/commits/3562403503f705f700bcbd9b1c1bae1c6641f519
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most packages that used fetchFromGitea fetch their sources from Codeberg, so might as well migrate them.

The following command was used for this treewide:
```fish
for i in (rg 'fetchFromGitea \{\n *domain = "codeberg.org";' --multiline --files-with-matches)
    sed -z 's/fetchFromGitea {\n *domain = "codeberg.org";/fetchFromCodeberg {/g' $i > $i.tmp && mv $i.tmp $i
    sed -i 's/fetchFromGitea/fetchFromCodeberg/g' $i
end
```

The following paths were manually edited:

* pkgs/by-name/xr/xrsh/package.nix
* pkgs/applications/networking/browsers/librewolf/src.nix
* pkgs/by-name/go/gotosocial/package.nix
* pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix

Co-authored-by: Gutyina Gergő <gutyina.gergo.2@gmail.com>
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../vim/plugins/non-generated/cmp-async-path/default.nix | 5 ++---
 .../vim/plugins/non-generated/zig-vim/default.nix        | 5 ++---
 pkgs/applications/networking/browsers/librewolf/src.nix  | 5 ++---
 pkgs/by-name/ar/arcan/sources.nix                        | 5 ++---
 pkgs/by-name/bi/bibiman/package.nix                      | 5 ++---
 pkgs/by-name/bi/biboumi/package.nix                      | 5 ++---
 pkgs/by-name/ca/caffeine-ng/package.nix                  | 5 ++---
 pkgs/by-name/ca/calamares/package.nix                    | 5 ++---
 pkgs/by-name/ca/cat9/package.nix                         | 5 ++---
 pkgs/by-name/ce/censor/package.nix                       | 5 ++---
 pkgs/by-name/co/codeberg-cli/package.nix                 | 5 ++---
 pkgs/by-name/co/codeberg-pages/package.nix               | 5 ++---
 pkgs/by-name/co/colorpanes/package.nix                   | 5 ++---
 pkgs/by-name/co/comaps/package.nix                       | 5 ++---
 pkgs/by-name/cu/cunicu/package.nix                       | 5 ++---
 pkgs/by-name/cu/curv/package.nix                         | 5 ++---
 pkgs/by-name/da/dabet/package.nix                        | 5 ++---
 pkgs/by-name/de/delfin/package.nix                       | 5 ++---
 pkgs/by-name/de/deltatouch/package.nix                   | 5 ++---
 pkgs/by-name/de/dev86/package.nix                        | 5 ++---
 pkgs/by-name/di/didu/package.nix                         | 5 ++---
 pkgs/by-name/do/door-knocker/package.nix                 | 5 ++---
 pkgs/by-name/du/durden/package.nix                       | 5 ++---
 pkgs/by-name/du/dut/package.nix                          | 5 ++---
 pkgs/by-name/dw/dwl/package.nix                          | 5 ++---
 pkgs/by-name/ed/eduvpn-client/package.nix                | 5 ++---
 pkgs/by-name/ev/evscript/package.nix                     | 5 ++---
 pkgs/by-name/fa/faircamp/package.nix                     | 5 ++---
 pkgs/by-name/fc/fcft/package.nix                         | 5 ++---
 pkgs/by-name/fe/fehlstart/package.nix                    | 5 ++---
 pkgs/by-name/fi/find-billy/package.nix                   | 5 ++---
 pkgs/by-name/fj/fjo/package.nix                          | 5 ++---
 pkgs/by-name/fn/fnott/package.nix                        | 5 ++---
 pkgs/by-name/fo/foot/package.nix                         | 5 ++---
 pkgs/by-name/fo/forgejo-cli/package.nix                  | 5 ++---
 pkgs/by-name/fo/forgejo/generic.nix                      | 5 ++---
 pkgs/by-name/fu/fuzzel/package.nix                       | 5 ++---
 pkgs/by-name/fy/fyi/package.nix                          | 5 ++---
 pkgs/by-name/ga/game-devices-udev-rules/package.nix      | 5 ++---
 pkgs/by-name/ga/gamja/package.nix                        | 5 ++---
 pkgs/by-name/ge/gex/package.nix                          | 5 ++---
 pkgs/by-name/gi/git-pages-cli/package.nix                | 5 ++---
 pkgs/by-name/gi/git-unroll/package.nix                   | 5 ++---
 pkgs/by-name/gi/gitolite/package.nix                     | 5 ++---
 pkgs/by-name/go/go-errorlint/package.nix                 | 5 ++---
 pkgs/by-name/go/gose/package.nix                         | 5 ++---
 pkgs/by-name/go/gotosocial/package.nix                   | 9 ++++-----
 pkgs/by-name/gu/guile-hoot/package.nix                   | 5 ++---
 pkgs/by-name/gu/guile-json-rpc/package.nix               | 5 ++---
 pkgs/by-name/gu/guile-lsp-server/package.nix             | 5 ++---
 pkgs/by-name/gu/guile-srfi-145/package.nix               | 5 ++---
 pkgs/by-name/gu/guile-srfi-180/package.nix               | 5 ++---
 pkgs/by-name/gu/gumbo/package.nix                        | 5 ++---
 pkgs/by-name/gu/gummy/package.nix                        | 5 ++---
 pkgs/by-name/ha/hail/package.nix                         | 5 ++---
 pkgs/by-name/ha/harmonist/package.nix                    | 5 ++---
 pkgs/by-name/hx/hxtools/package.nix                      | 5 ++---
 pkgs/by-name/if/ifstate/package.nix                      | 5 ++---
 pkgs/by-name/ij/ijq/package.nix                          | 5 ++---
 pkgs/by-name/in/inhibridge/package.nix                   | 5 ++---
 pkgs/by-name/in/inxi/package.nix                         | 5 ++---
 pkgs/by-name/ip/ipam/package.nix                         | 5 ++---
 pkgs/by-name/ip/ipmitool/package.nix                     | 5 ++---
 pkgs/by-name/jd/jdupes/package.nix                       | 5 ++---
 pkgs/by-name/jo/jogger/package.nix                       | 5 ++---
 pkgs/by-name/ka/kabeljau/package.nix                     | 5 ++---
 pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix  | 5 ++---
 pkgs/by-name/ka/kaufkauflist/package.nix                 | 5 ++---
 pkgs/by-name/ke/keyoxide-cli/package.nix                 | 5 ++---
 pkgs/by-name/ki/kitget/package.nix                       | 5 ++---
 pkgs/by-name/ko/komikku/package.nix                      | 5 ++---
 pkgs/by-name/kx/kx-aspe-cli/package.nix                  | 5 ++---
 pkgs/by-name/l8/l8w8jwt/package.nix                      | 5 ++---
 pkgs/by-name/la/lauti/package.nix                        | 5 ++---
 pkgs/by-name/lc/lcagent/package.nix                      | 5 ++---
 pkgs/by-name/lc/lcrq/package.nix                         | 5 ++---
 pkgs/by-name/lc/lcsync/package.nix                       | 5 ++---
 pkgs/by-name/lc/lctime/package.nix                       | 5 ++---
 pkgs/by-name/li/libHX/package.nix                        | 5 ++---
 pkgs/by-name/li/libid3tag/package.nix                    | 5 ++---
 pkgs/by-name/li/libjodycode/package.nix                  | 5 ++---
 pkgs/by-name/li/librecast/package.nix                    | 5 ++---
 pkgs/by-name/li/libssc/package.nix                       | 5 ++---
 pkgs/by-name/li/listenbrainz-mpd/package.nix             | 5 ++---
 pkgs/by-name/li/litemdview/package.nix                   | 5 ++---
 pkgs/by-name/ls/lspmux/package.nix                       | 5 ++---
 pkgs/by-name/lx/lxqt-panel-profiles/package.nix          | 5 ++---
 pkgs/by-name/ly/ly/package.nix                           | 5 ++---
 pkgs/by-name/md/mdhtml/package.nix                       | 5 ++---
 pkgs/by-name/me/meme-bingo-web/package.nix               | 5 ++---
 pkgs/by-name/me/mergiraf/package.nix                     | 5 ++---
 pkgs/by-name/me/mew/package.nix                          | 5 ++---
 pkgs/by-name/mi/mitra/package.nix                        | 5 ++---
 pkgs/by-name/mk/mkvtoolnix/package.nix                   | 5 ++---
 pkgs/by-name/ml/mlmmj/package.nix                        | 5 ++---
 pkgs/by-name/mo/mozhi/package.nix                        | 5 ++---
 pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix     | 5 ++---
 pkgs/by-name/ne/newsraft/package.nix                     | 5 ++---
 pkgs/by-name/ng/ngn-k/package.nix                        | 5 ++---
 pkgs/by-name/ni/nix-web/package.nix                      | 5 ++---
 pkgs/by-name/nm/nm-file-secret-agent/package.nix         | 5 ++---
 pkgs/by-name/no/nodeinfo/package.nix                     | 5 ++---
 pkgs/by-name/ns/nsxiv/package.nix                        | 5 ++---
 pkgs/by-name/nu/nucleus/package.nix                      | 5 ++---
 pkgs/by-name/op/openpgp-card-tools/package.nix           | 5 ++---
 pkgs/by-name/ou/outfly/package.nix                       | 5 ++---
 pkgs/by-name/pa/pam_mount/package.nix                    | 5 ++---
 pkgs/by-name/pa/pay-respects/package.nix                 | 5 ++---
 pkgs/by-name/pc/pcapc/package.nix                        | 5 ++---
 pkgs/by-name/ph/phantom/package.nix                      | 5 ++---
 pkgs/by-name/po/poezio/package.nix                       | 5 ++---
 pkgs/by-name/qi/qiv/package.nix                          | 5 ++---
 pkgs/by-name/ra/ratman/package.nix                       | 5 ++---
 pkgs/by-name/re/readeck/package.nix                      | 5 ++---
 pkgs/by-name/re/recordbox/package.nix                    | 5 ++---
 pkgs/by-name/ri/rimgo/package.nix                        | 5 ++---
 pkgs/by-name/ri/river-classic/package.nix                | 5 ++---
 pkgs/by-name/rp/rpPPPoE/package.nix                      | 5 ++---
 pkgs/by-name/rs/rsop/package.nix                         | 5 ++---
 pkgs/by-name/rw/rwedid/package.nix                       | 5 ++---
 pkgs/by-name/sa/sanctity/package.nix                     | 5 ++---
 pkgs/by-name/sa/satellite/package.nix                    | 5 ++---
 pkgs/by-name/se/seehecht/package.nix                     | 5 ++---
 pkgs/by-name/se/seppo/package.nix                        | 5 ++---
 pkgs/by-name/sn/snac2/package.nix                        | 5 ++---
 pkgs/by-name/sn/snekim/package.nix                       | 5 ++---
 pkgs/by-name/so/soju/package.nix                         | 5 ++---
 pkgs/by-name/so/soundalike/package.nix                   | 8 +++-----
 pkgs/by-name/so/soundtouch/package.nix                   | 5 ++---
 pkgs/by-name/sq/sqlauncher/package.nix                   | 5 ++---
 pkgs/by-name/ss/ssh-openpgp-auth/generic.nix             | 5 ++---
 pkgs/by-name/ss/ssh-tools/package.nix                    | 5 ++---
 pkgs/by-name/st/stockpile/package.nix                    | 5 ++---
 pkgs/by-name/sx/sxcs/package.nix                         | 5 ++---
 pkgs/by-name/sy/synadm/package.nix                       | 5 ++---
 pkgs/by-name/te/tenacity/package.nix                     | 5 ++---
 pkgs/by-name/tl/tllist/package.nix                       | 5 ++---
 pkgs/by-name/tu/turbocase/package.nix                    | 5 ++---
 pkgs/by-name/tu/turnon/package.nix                       | 5 ++---
 pkgs/by-name/tu/turntable/package.nix                    | 5 ++---
 pkgs/by-name/ty/typesetter/package.nix                   | 5 ++---
 pkgs/by-name/ub/ubpm/package.nix                         | 5 ++---
 pkgs/by-name/up/upsies/package.nix                       | 5 ++---
 pkgs/by-name/uw/uwu-colors/package.nix                   | 5 ++---
 pkgs/by-name/wa/wallust/package.nix                      | 5 ++---
 pkgs/by-name/wa/waylock/package.nix                      | 5 ++---
 pkgs/by-name/wb/wbg/package.nix                          | 5 ++---
 pkgs/by-name/wl/wlock/package.nix                        | 5 ++---
 pkgs/by-name/wm/wmenu/package.nix                        | 5 ++---
 .../by-name/wo/woodpecker-pipeline-transform/package.nix | 5 ++---
 pkgs/by-name/wo/wownero/package.nix                      | 8 +++-----
 pkgs/by-name/wx/wxc/package.nix                          | 5 ++---
 pkgs/by-name/x1/x11basic/package.nix                     | 5 ++---
 pkgs/by-name/xa/xarcan/package.nix                       | 5 ++---
 pkgs/by-name/xc/xcalib/package.nix                       | 5 ++---
 pkgs/by-name/xd/xdg-terminal-exec-mkhl/package.nix       | 5 ++---
 pkgs/by-name/xm/xmppc/package.nix                        | 5 ++---
 pkgs/by-name/xr/xrsh/package.nix                         | 5 ++---
 pkgs/by-name/ya/yambar/package.nix                       | 5 ++---
 pkgs/by-name/zi/zig-shell-completions/package.nix        | 5 ++---
 pkgs/development/compilers/zig/generic.nix               | 5 ++---
 pkgs/development/hare-third-party/hare-toml/default.nix  | 5 ++---
 pkgs/development/misc/haskell/changelog-d/default.nix    | 5 ++---
 .../python-modules/aiobtclientapi/default.nix            | 5 ++---
 .../python-modules/aiobtclientrpc/default.nix            | 5 ++---
 pkgs/development/python-modules/aioxmpp/default.nix      | 5 ++---
 pkgs/development/python-modules/clickclick/default.nix   | 5 ++---
 pkgs/development/python-modules/countryguess/default.nix | 5 ++---
 .../python-modules/desktop-entry-lib/default.nix         | 5 ++---
 .../python-modules/django-allauth/default.nix            | 5 ++---
 pkgs/development/python-modules/eheimdigital/default.nix | 5 ++---
 pkgs/development/python-modules/fortune/default.nix      | 5 ++---
 pkgs/development/python-modules/highctidh/default.nix    | 5 ++---
 pkgs/development/python-modules/inflate64/default.nix    | 5 ++---
 .../python-modules/liberty-parser/default.nix            | 5 ++---
 .../python-modules/multivolumefile/default.nix           | 5 ++---
 pkgs/development/python-modules/psnawp/default.nix       | 5 ++---
 pkgs/development/python-modules/pybcj/default.nix        | 5 ++---
 pkgs/development/python-modules/pydle/default.nix        | 5 ++---
 pkgs/development/python-modules/pyimgbox/default.nix     | 5 ++---
 pkgs/development/python-modules/pykakasi/default.nix     | 5 ++---
 pkgs/development/python-modules/pyppmd/default.nix       | 5 ++---
 pkgs/kde/third-party/krohnkite/default.nix               | 5 ++---
 pkgs/os-specific/linux/shufflecake/default.nix           | 5 ++---
 .../home-assistant/custom-components/gpio/package.nix    | 5 ++---
 pkgs/tools/networking/knock/package.nix                  | 5 ++---
 186 files changed, 376 insertions(+), 564 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
index be06a8fb9b08..182f170c34db 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   vimUtils,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
   vimPlugins,
 }:
@@ -9,8 +9,7 @@ vimUtils.buildVimPlugin {
   pname = "cmp-async-path";
   version = "0-unstable-2026-01-09";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "FelipeLema";
     repo = "cmp-async-path";
     rev = "9c2374deb32c2bec8b27e928c6f57090e9a875d2";
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix
index 53186307e380..2b8769c381b7 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix
@@ -1,15 +1,14 @@
 {
   lib,
   vimUtils,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
 }:
 vimUtils.buildVimPlugin {
   pname = "zig.vim";
   version = "0-unstable-2026-01-16";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "ziglang";
     repo = "zig.vim";
     rev = "fc01f73ce0636723a03b784b63a7a89f2f9a84ae";
diff --git a/pkgs/applications/networking/browsers/librewolf/src.nix b/pkgs/applications/networking/browsers/librewolf/src.nix
index da05c980e09b..fd8e8a7656bc 100644
--- a/pkgs/applications/networking/browsers/librewolf/src.nix
+++ b/pkgs/applications/networking/browsers/librewolf/src.nix
@@ -1,17 +1,16 @@
 {
   lib,
   fetchurl,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 let
   src = lib.importJSON ./src.json;
 in
 {
   inherit (src) packageVersion;
-  source = fetchFromGitea (
+  source = fetchFromCodeberg (
     src.source
     // {
-      domain = "codeberg.org";
       owner = "librewolf";
       repo = "source";
       fetchSubmodules = true;
diff --git a/pkgs/by-name/ar/arcan/sources.nix b/pkgs/by-name/ar/arcan/sources.nix
index 2296acf66870..6a6ad741753a 100644
--- a/pkgs/by-name/ar/arcan/sources.nix
+++ b/pkgs/by-name/ar/arcan/sources.nix
@@ -1,6 +1,6 @@
 {
   fetchFromGitHub,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 {
@@ -10,8 +10,7 @@
         pname = "arcan";
         version = "0.7.1";
 
-        src = fetchFromGitea {
-          domain = "codeberg.org";
+        src = fetchFromCodeberg {
           owner = "letoram";
           repo = "arcan";
           tag = self.version;
diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
index a6c049d37067..335a55c26b47 100644
--- a/pkgs/by-name/bi/bibiman/package.nix
+++ b/pkgs/by-name/bi/bibiman/package.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
   nix-update-script,
   rustPlatform,
@@ -10,8 +10,7 @@ rustPlatform.buildRustPackage rec {
   pname = "bibiman";
   version = "0.15.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "lukeflo";
     repo = "bibiman";
     tag = "v${version}";
diff --git a/pkgs/by-name/bi/biboumi/package.nix b/pkgs/by-name/bi/biboumi/package.nix
index ccf3d25dd507..5f6794d43965 100644
--- a/pkgs/by-name/bi/biboumi/package.nix
+++ b/pkgs/by-name/bi/biboumi/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
   libuuid,
   expat,
@@ -28,8 +28,7 @@ stdenv.mkDerivation {
   pname = "biboumi";
   version = "9.0-unstable-2025-10-27";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "poezio";
     repo = "biboumi";
     rev = "61242c35bc825d58c9db4301b5696bc17428bf98";
diff --git a/pkgs/by-name/ca/caffeine-ng/package.nix b/pkgs/by-name/ca/caffeine-ng/package.nix
index 4033294abba9..823ed674c67d 100644
--- a/pkgs/by-name/ca/caffeine-ng/package.nix
+++ b/pkgs/by-name/ca/caffeine-ng/package.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitea,
+  fetchFromCodeberg,
   meson,
   ninja,
   pkg-config,
@@ -22,8 +22,7 @@ python3Packages.buildPythonApplication rec {
   version = "4.2.0";
   pyproject = false;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "WhyNotHugo";
     repo = "caffeine-ng";
     rev = "v${version}";
diff --git a/pkgs/by-name/ca/calamares/package.nix b/pkgs/by-name/ca/calamares/package.nix
index 7c55735d5acb..18f4fc3034f0 100644
--- a/pkgs/by-name/ca/calamares/package.nix
+++ b/pkgs/by-name/ca/calamares/package.nix
@@ -5,7 +5,7 @@
   writeShellScriptBin,
   xdg-utils,
 
-  fetchFromGitea,
+  fetchFromCodeberg,
 
   cmake,
   ninja,
@@ -38,8 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "calamares";
   version = "3.4.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Calamares";
     repo = "calamares";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ca/cat9/package.nix b/pkgs/by-name/ca/cat9/package.nix
index 47d105555b55..a06a11131ab4 100644
--- a/pkgs/by-name/ca/cat9/package.nix
+++ b/pkgs/by-name/ca/cat9/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   stdenvNoCC,
 }:
 
@@ -8,8 +8,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cat9";
   version = "0-unstable-2025-12-26";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "letoram";
     repo = "cat9";
     rev = "8d2b30545c3e87c8f2e161d755b53c23a48bcf05";
diff --git a/pkgs/by-name/ce/censor/package.nix b/pkgs/by-name/ce/censor/package.nix
index 6aa4cebf3ac0..1017f43d0b42 100644
--- a/pkgs/by-name/ce/censor/package.nix
+++ b/pkgs/by-name/ce/censor/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   python3Packages,
   wrapGAppsHook4,
   gobject-introspection,
@@ -16,8 +16,7 @@ python3Packages.buildPythonApplication rec {
   version = "0.3.0";
   pyproject = false;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "censor";
     repo = "Censor";
     tag = "v${version}";
diff --git a/pkgs/by-name/co/codeberg-cli/package.nix b/pkgs/by-name/co/codeberg-cli/package.nix
index cc5dbc5a705f..68fc1cc1d00c 100644
--- a/pkgs/by-name/co/codeberg-cli/package.nix
+++ b/pkgs/by-name/co/codeberg-cli/package.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
   lib,
   openssl,
@@ -11,8 +11,7 @@ rustPlatform.buildRustPackage rec {
   pname = "codeberg-cli";
   version = "0.5.4";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Aviac";
     repo = "codeberg-cli";
     rev = "v${version}";
diff --git a/pkgs/by-name/co/codeberg-pages/package.nix b/pkgs/by-name/co/codeberg-pages/package.nix
index 0c64b41bb0fa..9834beececbc 100644
--- a/pkgs/by-name/co/codeberg-pages/package.nix
+++ b/pkgs/by-name/co/codeberg-pages/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   buildGoModule,
   nix-update-script,
 }:
@@ -9,8 +9,7 @@ buildGoModule rec {
   pname = "codeberg-pages";
   version = "6.4";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Codeberg";
     repo = "pages-server";
     rev = "v${version}";
diff --git a/pkgs/by-name/co/colorpanes/package.nix b/pkgs/by-name/co/colorpanes/package.nix
index c7888967acdc..234bc0a88b2c 100644
--- a/pkgs/by-name/co/colorpanes/package.nix
+++ b/pkgs/by-name/co/colorpanes/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "colorpanes";
   version = "3.0.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "colorpanes";
     rev = "v${version}";
diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
index dadb09e62f0a..14eeda4a94bb 100644
--- a/pkgs/by-name/co/comaps/package.nix
+++ b/pkgs/by-name/co/comaps/package.nix
@@ -2,7 +2,7 @@
   lib,
   organicmaps,
   fetchurl,
-  fetchFromGitea,
+  fetchFromCodeberg,
   boost,
   gtest,
   glm,
@@ -38,8 +38,7 @@ organicmaps.overrideAttrs (oldAttrs: rec {
   pname = "comaps";
   version = "2025.11.07-2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "comaps";
     repo = "comaps";
     tag = "v${version}";
diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
index 75bb5851609a..00b496de837e 100644
--- a/pkgs/by-name/cu/cunicu/package.nix
+++ b/pkgs/by-name/cu/cunicu/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
   versionCheckHook,
   protobuf,
@@ -14,8 +14,7 @@ buildGoModule rec {
   pname = "cunicu";
   version = "0.12.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "cunicu";
     repo = "cunicu";
     rev = "v${version}";
diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index 4d445fa00c80..f69186b22704 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
   git,
   pkg-config,
@@ -29,8 +29,7 @@ stdenv.mkDerivation {
   pname = "curv";
   version = "0.5-unstable-2026-01-23";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "doug-moen";
     repo = "curv";
     rev = "17d03b534c69976ed60936beb8b7cc38e8c12c13";
diff --git a/pkgs/by-name/da/dabet/package.nix b/pkgs/by-name/da/dabet/package.nix
index 87cf7ea12a35..fbbc7856fcaf 100644
--- a/pkgs/by-name/da/dabet/package.nix
+++ b/pkgs/by-name/da/dabet/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "dabet";
   version = "3.0.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "dabet";
     rev = "v${version}";
diff --git a/pkgs/by-name/de/delfin/package.nix b/pkgs/by-name/de/delfin/package.nix
index 9575d4f96bcf..c4e32fa7d3a0 100644
--- a/pkgs/by-name/de/delfin/package.nix
+++ b/pkgs/by-name/de/delfin/package.nix
@@ -4,7 +4,7 @@
   appstream,
   cargo,
   desktop-file-utils,
-  fetchFromGitea,
+  fetchFromCodeberg,
   gitUpdater,
   gtk4,
   libadwaita,
@@ -24,8 +24,7 @@ stdenv.mkDerivation rec {
   pname = "delfin";
   version = "0.4.8";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "avery42";
     repo = "delfin";
     rev = "v${version}";
diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
index 5ba82a4515ad..97d579abf41e 100644
--- a/pkgs/by-name/de/deltatouch/package.nix
+++ b/pkgs/by-name/de/deltatouch/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   fetchFromGitHub,
   cmake,
   intltool,
@@ -32,8 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "deltatouch";
   version = "2.25.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "lk108";
     repo = "deltatouch";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/de/dev86/package.nix b/pkgs/by-name/de/dev86/package.nix
index 9b19da1d43e8..ba075a1d7418 100644
--- a/pkgs/by-name/de/dev86/package.nix
+++ b/pkgs/by-name/de/dev86/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dev86";
   version = "1.0.1-unstable-2025-02-12";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "jbruchon";
     repo = "dev86";
     rev = "0332db1ceb238fa7f98603cdf4223a1d839d4b31";
diff --git a/pkgs/by-name/di/didu/package.nix b/pkgs/by-name/di/didu/package.nix
index 6a63d9095dc8..bc574cbcb6cc 100644
--- a/pkgs/by-name/di/didu/package.nix
+++ b/pkgs/by-name/di/didu/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "didu";
   version = "2.5.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "didu";
     rev = "v${version}";
diff --git a/pkgs/by-name/do/door-knocker/package.nix b/pkgs/by-name/do/door-knocker/package.nix
index 658560673848..8f6e4442a1f4 100644
--- a/pkgs/by-name/do/door-knocker/package.nix
+++ b/pkgs/by-name/do/door-knocker/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   blueprint-compiler,
   desktop-file-utils,
   glib,
@@ -17,8 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "door-knocker";
   version = "0.8.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "tytan652";
     repo = "door-knocker";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/du/durden/package.nix b/pkgs/by-name/du/durden/package.nix
index add016690ff1..57ec7ed07277 100644
--- a/pkgs/by-name/du/durden/package.nix
+++ b/pkgs/by-name/du/durden/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "durden";
   version = "0.6.3";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "letoram";
     repo = "durden";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/du/dut/package.nix b/pkgs/by-name/du/dut/package.nix
index 3185cbc763ea..24e445433530 100644
--- a/pkgs/by-name/du/dut/package.nix
+++ b/pkgs/by-name/du/dut/package.nix
@@ -1,15 +1,14 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 stdenv.mkDerivation {
   pname = "dut";
   version = "0-unstable-2024-07-31";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "201984";
     repo = "dut";
     rev = "041c6f26162c2286776fac246ddbda312da1563d";
diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
index ae12368f19e1..0c28d18fa496 100644
--- a/pkgs/by-name/dw/dwl/package.nix
+++ b/pkgs/by-name/dw/dwl/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
   libX11,
   libinput,
@@ -41,8 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dwl";
   version = "0.7";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dwl";
     repo = "dwl";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index 63c57085ef8a..47bcfbda3928 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   gdk-pixbuf,
   gobject-introspection,
   gtk3,
@@ -16,8 +16,7 @@ python3Packages.buildPythonApplication rec {
   version = "4.6.0";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "eduVPN";
     repo = "linux-app";
     rev = version;
diff --git a/pkgs/by-name/ev/evscript/package.nix b/pkgs/by-name/ev/evscript/package.nix
index 675cad69b85e..81e347269928 100644
--- a/pkgs/by-name/ev/evscript/package.nix
+++ b/pkgs/by-name/ev/evscript/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "evscript";
   version = "0.1.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "valpackett";
     repo = "evscript";
     rev = version;
diff --git a/pkgs/by-name/fa/faircamp/package.nix b/pkgs/by-name/fa/faircamp/package.nix
index 16788fb7e169..831deab64748 100644
--- a/pkgs/by-name/fa/faircamp/package.nix
+++ b/pkgs/by-name/fa/faircamp/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   makeWrapper,
   pkg-config,
   glib,
@@ -17,8 +17,7 @@ rustPlatform.buildRustPackage rec {
   pname = "faircamp";
   version = "1.7.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "simonrepp";
     repo = "faircamp";
     rev = version;
diff --git a/pkgs/by-name/fc/fcft/package.nix b/pkgs/by-name/fc/fcft/package.nix
index a59b2da9f9a2..71a3e443499d 100644
--- a/pkgs/by-name/fc/fcft/package.nix
+++ b/pkgs/by-name/fc/fcft/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   meson,
   ninja,
@@ -35,8 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fcft";
   version = "3.3.3";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "fcft";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/fe/fehlstart/package.nix b/pkgs/by-name/fe/fehlstart/package.nix
index 730d8155ab28..93ea50e75891 100644
--- a/pkgs/by-name/fe/fehlstart/package.nix
+++ b/pkgs/by-name/fe/fehlstart/package.nix
@@ -5,15 +5,14 @@
   gtk3,
   glib,
   keybinder3,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 stdenv.mkDerivation {
   pname = "fehlstart";
   version = "0.5-unstable-2025-01-12";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "chuvok";
     repo = "fehlstart";
     rev = "cf08d6c3964da9abc8d1af0725894fef62352064";
diff --git a/pkgs/by-name/fi/find-billy/package.nix b/pkgs/by-name/fi/find-billy/package.nix
index 7cdb6dfd7a40..5ae0bddf5b23 100644
--- a/pkgs/by-name/fi/find-billy/package.nix
+++ b/pkgs/by-name/fi/find-billy/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   godot_4,
   makeWrapper,
   just,
@@ -14,8 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "find-billy";
   version = "1.1.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "Find-Billy";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/fj/fjo/package.nix b/pkgs/by-name/fj/fjo/package.nix
index 6d73be045dce..a82ca86af011 100644
--- a/pkgs/by-name/fj/fjo/package.nix
+++ b/pkgs/by-name/fj/fjo/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   openssl,
   pkg-config,
@@ -11,8 +11,7 @@ rustPlatform.buildRustPackage rec {
   pname = "fjo";
   version = "0.3.5";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "VoiDD";
     repo = "fjo";
     rev = "v${version}";
diff --git a/pkgs/by-name/fn/fnott/package.nix b/pkgs/by-name/fn/fnott/package.nix
index ff0a1cd1259d..e185e4b33ce7 100644
--- a/pkgs/by-name/fn/fnott/package.nix
+++ b/pkgs/by-name/fn/fnott/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   gitUpdater,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   meson,
   ninja,
@@ -23,8 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fnott";
   version = "1.8.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "fnott";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
index bafdde217258..f8119264478a 100644
--- a/pkgs/by-name/fo/foot/package.nix
+++ b/pkgs/by-name/fo/foot/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   fetchurl,
   runCommand,
   fcft,
@@ -99,8 +99,7 @@ stdenv.mkDerivation {
   pname = "foot";
   inherit version;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "foot";
     tag = version;
diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index 0cba165ee615..c3fb383b9465 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   installShellFiles,
   writableTmpDirAsHomeHook,
@@ -15,8 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "forgejo-cli";
   version = "0.4.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "forgejo-contrib";
     repo = "forgejo-cli";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index c11dd55225ca..7941ab8de3b5 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -24,14 +24,13 @@
   lndir,
   runCommand,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   buildNpmPackage,
   writableTmpDirAsHomeHook,
 }:
 
 let
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "forgejo";
     repo = "forgejo";
     inherit rev hash;
diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
index c627c93f5fa9..535feedcc4b7 100644
--- a/pkgs/by-name/fu/fuzzel/package.nix
+++ b/pkgs/by-name/fu/fuzzel/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   meson,
   ninja,
@@ -29,8 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fuzzel";
   version = "1.13.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "fuzzel";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/fy/fyi/package.nix b/pkgs/by-name/fy/fyi/package.nix
index cf6cc59ddc40..c8218a4e8c19 100644
--- a/pkgs/by-name/fy/fyi/package.nix
+++ b/pkgs/by-name/fy/fyi/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   meson,
   ninja,
@@ -12,8 +12,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "fyi";
   version = "1.0.4";
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "fyi";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/ga/game-devices-udev-rules/package.nix b/pkgs/by-name/ga/game-devices-udev-rules/package.nix
index 57e74e370bd5..dc8dd8e0ac96 100644
--- a/pkgs/by-name/ga/game-devices-udev-rules/package.nix
+++ b/pkgs/by-name/ga/game-devices-udev-rules/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   bash,
   udevCheckHook,
 }:
@@ -10,8 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "game-devices-udev-rules";
   version = "0.25";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "fabiscafe";
     repo = "game-devices-udev";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/ga/gamja/package.nix b/pkgs/by-name/ga/gamja/package.nix
index 891fa8a9a613..063f6ce8b5a8 100644
--- a/pkgs/by-name/ga/gamja/package.nix
+++ b/pkgs/by-name/ga/gamja/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   buildNpmPackage,
   writeText,
   # https://codeberg.org/emersion/gamja/src/branch/master/doc/config-file.md
@@ -10,8 +10,7 @@ buildNpmPackage rec {
   pname = "gamja";
   version = "1.0.0-beta.11";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "emersion";
     repo = "gamja";
     rev = "v${version}";
diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
index ad822106807e..28c4827df3b8 100644
--- a/pkgs/by-name/ge/gex/package.nix
+++ b/pkgs/by-name/ge/gex/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   libgit2,
   nix-update-script,
@@ -13,8 +13,7 @@ rustPlatform.buildRustPackage rec {
   pname = "gex";
   version = "0.6.4";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Piturnah";
     repo = "gex";
     tag = "v${version}";
diff --git a/pkgs/by-name/gi/git-pages-cli/package.nix b/pkgs/by-name/gi/git-pages-cli/package.nix
index 73dab6b04fe8..acdb89c84e52 100644
--- a/pkgs/by-name/gi/git-pages-cli/package.nix
+++ b/pkgs/by-name/gi/git-pages-cli/package.nix
@@ -1,6 +1,6 @@
 {
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
   nix-update-script,
   versionCheckHook,
@@ -10,8 +10,7 @@ buildGoModule (finalAttrs: {
   pname = "git-pages-cli";
   version = "1.5.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "git-pages";
     repo = "git-pages-cli";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/gi/git-unroll/package.nix b/pkgs/by-name/gi/git-unroll/package.nix
index 42595efc14b8..0a526fc5839a 100644
--- a/pkgs/by-name/gi/git-unroll/package.nix
+++ b/pkgs/by-name/gi/git-unroll/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   makeWrapper,
   bash,
 
@@ -17,8 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "git-unroll";
   version = "0-unstable-2025-08-14";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "gm6k";
     repo = "git-unroll";
     rev = "a66aad56af0440e1d6e807518af298264861b2c7";
diff --git a/pkgs/by-name/gi/gitolite/package.nix b/pkgs/by-name/gi/gitolite/package.nix
index 3c4789cd8f0a..5d3e72420666 100644
--- a/pkgs/by-name/gi/gitolite/package.nix
+++ b/pkgs/by-name/gi/gitolite/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   coreutils,
-  fetchFromGitea,
+  fetchFromCodeberg,
   git,
   lib,
   makeWrapper,
@@ -14,8 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gitolite";
   version = "3.6.14";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "sitaramc";
     repo = "gitolite";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/go/go-errorlint/package.nix b/pkgs/by-name/go/go-errorlint/package.nix
index 8353d8f6d9cb..10a0fff9c1f6 100644
--- a/pkgs/by-name/go/go-errorlint/package.nix
+++ b/pkgs/by-name/go/go-errorlint/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
 }:
 
@@ -9,8 +9,7 @@ buildGoModule rec {
   pname = "go-errorlint";
   version = "1.9.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "polyfloyd";
     repo = "go-errorlint";
     rev = "v${version}";
diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
index a17f88eb2008..969ae059488c 100644
--- a/pkgs/by-name/go/gose/package.nix
+++ b/pkgs/by-name/go/gose/package.nix
@@ -3,14 +3,13 @@
   buildNpmPackage,
   nix-update-script,
   versionCheckHook,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
 }:
 let
   version = "0.11.4";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     repo = "gose";
     owner = "stv0g";
     tag = "v${version}";
diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 601f7ec23270..5188263f0652 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -1,19 +1,18 @@
 {
   lib,
   fetchurl,
-  fetchFromGitea,
+  fetchFromCodeberg,
   buildGo124Module,
   nixosTests,
 }:
 let
-  domain = "codeberg.org";
   owner = "superseriousbusiness";
   repo = "gotosocial";
 
   version = "0.20.3";
 
   web-assets = fetchurl {
-    url = "https://${domain}/${owner}/${repo}/releases/download/v${version}/${repo}_${version}_web-assets.tar.gz";
+    url = "https://codeberg.org/${owner}/${repo}/releases/download/v${version}/${repo}_${version}_web-assets.tar.gz";
     hash = "sha256-Xh4SgzBG2Cm4SaMb9lebW/gBv94HuVXNSjd8L+bowUg=";
   };
 in
@@ -21,8 +20,8 @@ buildGo124Module rec {
   inherit version;
   pname = repo;
 
-  src = fetchFromGitea {
-    inherit domain owner repo;
+  src = fetchFromCodeberg {
+    inherit owner repo;
     tag = "v${version}";
     hash = "sha256-tWICsPN9r3mJqcs0EHE1+QFhQCzI1pD1eXZXSi2Peo4=";
   };
diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
index 9851d8a192b2..f0369e8521da 100644
--- a/pkgs/by-name/gu/guile-hoot/package.nix
+++ b/pkgs/by-name/gu/guile-hoot/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoreconfHook,
   guile,
   pkg-config,
@@ -13,8 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "guile-hoot";
   version = "0.7.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "spritely";
     repo = "hoot";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/gu/guile-json-rpc/package.nix b/pkgs/by-name/gu/guile-json-rpc/package.nix
index 60022c2dedfa..6fb0522f4474 100644
--- a/pkgs/by-name/gu/guile-json-rpc/package.nix
+++ b/pkgs/by-name/gu/guile-json-rpc/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   guile,
   pkg-config,
   guile-srfi-145,
@@ -11,8 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "guile-json-rpc";
   version = "0.5.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "rgherdt";
     repo = "scheme-json-rpc";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/gu/guile-lsp-server/package.nix b/pkgs/by-name/gu/guile-lsp-server/package.nix
index ca4df00a636f..08d03d1654fe 100644
--- a/pkgs/by-name/gu/guile-lsp-server/package.nix
+++ b/pkgs/by-name/gu/guile-lsp-server/package.nix
@@ -2,7 +2,7 @@
   lib,
   guile,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   bash,
   makeWrapper,
@@ -12,8 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "guile-lsp-server";
   version = "0.4.8";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "rgherdt";
     repo = "scheme-lsp-server";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/gu/guile-srfi-145/package.nix b/pkgs/by-name/gu/guile-srfi-145/package.nix
index c3c57783d6cb..c8b48bbb2bb4 100644
--- a/pkgs/by-name/gu/guile-srfi-145/package.nix
+++ b/pkgs/by-name/gu/guile-srfi-145/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   guile,
   guile-irregex,
 }:
@@ -9,8 +9,7 @@ stdenv.mkDerivation {
   pname = "guile-srfi-145";
   version = "0-unstable-2023-06-04";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "rgherdt";
     repo = "srfi";
     rev = "e598c28eb78e9c3e44f5c3c3d997ef28abb6f32e";
diff --git a/pkgs/by-name/gu/guile-srfi-180/package.nix b/pkgs/by-name/gu/guile-srfi-180/package.nix
index fc38e935bfbf..b54e95958d69 100644
--- a/pkgs/by-name/gu/guile-srfi-180/package.nix
+++ b/pkgs/by-name/gu/guile-srfi-180/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   guile,
   guile-irregex,
 }:
@@ -9,8 +9,7 @@ stdenv.mkDerivation {
   pname = "guile-srfi-180";
   version = "0-unstable-2023-06-04";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "rgherdt";
     repo = "srfi";
     rev = "e598c28eb78e9c3e44f5c3c3d997ef28abb6f32e";
diff --git a/pkgs/by-name/gu/gumbo/package.nix b/pkgs/by-name/gu/gumbo/package.nix
index 6c8524460ec7..82c8adf62351 100644
--- a/pkgs/by-name/gu/gumbo/package.nix
+++ b/pkgs/by-name/gu/gumbo/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoreconfHook,
 }:
 
@@ -9,8 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gumbo";
   version = "0.13.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "gumbo-parser";
     repo = "gumbo-parser";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/gu/gummy/package.nix b/pkgs/by-name/gu/gummy/package.nix
index 362cda104db9..eb272661ea7a 100644
--- a/pkgs/by-name/gu/gummy/package.nix
+++ b/pkgs/by-name/gu/gummy/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   testers,
   cmake,
   libX11,
@@ -23,8 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gummy";
   version = "0.6.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "fusco";
     repo = "gummy";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/ha/hail/package.nix b/pkgs/by-name/ha/hail/package.nix
index 5c66ab427658..1d40d4440f6d 100644
--- a/pkgs/by-name/ha/hail/package.nix
+++ b/pkgs/by-name/ha/hail/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   fontconfig,
   freetype,
@@ -17,8 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hail";
   version = "0.3.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "periwinkle";
     repo = "hail";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/ha/harmonist/package.nix b/pkgs/by-name/ha/harmonist/package.nix
index 9617b6abf07b..1123b3aaef0d 100644
--- a/pkgs/by-name/ha/harmonist/package.nix
+++ b/pkgs/by-name/ha/harmonist/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "harmonist";
   version = "0.6.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "anaseto";
     repo = "harmonist";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
index d8ec121244d6..deef21e399f1 100644
--- a/pkgs/by-name/hx/hxtools/package.nix
+++ b/pkgs/by-name/hx/hxtools/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   autoreconfHook,
   bash,
@@ -15,8 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hxtools";
   version = "20251011";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     tag = "rel-${finalAttrs.version}";
     owner = "jengelh";
     repo = "hxtools";
diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index 49c858bceb08..37237c75a1f9 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   yq,
   python3Packages,
-  fetchFromGitea,
+  fetchFromCodeberg,
   iproute2,
   libbpf,
   nixosTests,
@@ -14,8 +14,7 @@
 
 let
   version = "2.2.3";
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "liske";
     repo = "ifstate";
     tag = version;
diff --git a/pkgs/by-name/ij/ijq/package.nix b/pkgs/by-name/ij/ijq/package.nix
index e5219eae7cc2..22d4d85de852 100644
--- a/pkgs/by-name/ij/ijq/package.nix
+++ b/pkgs/by-name/ij/ijq/package.nix
@@ -1,6 +1,6 @@
 {
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
   jq,
   installShellFiles,
@@ -13,8 +13,7 @@ buildGoModule rec {
   pname = "ijq";
   version = "1.2.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "gpanders";
     repo = "ijq";
     rev = "v${version}";
diff --git a/pkgs/by-name/in/inhibridge/package.nix b/pkgs/by-name/in/inhibridge/package.nix
index 22c1a372c585..334159ecc294 100644
--- a/pkgs/by-name/in/inhibridge/package.nix
+++ b/pkgs/by-name/in/inhibridge/package.nix
@@ -1,14 +1,13 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "inhibridge";
   version = "0.3.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Scrumplex";
     repo = "inhibridge";
     rev = version;
diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index 1ca7af8652f9..76ff658989c7 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   perl,
   perlPackages,
   makeWrapper,
@@ -65,8 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "inxi";
   version = "3.3.39-1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "smxi";
     repo = "inxi";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/ip/ipam/package.nix b/pkgs/by-name/ip/ipam/package.nix
index aca7c99b477a..93be98debc32 100644
--- a/pkgs/by-name/ip/ipam/package.nix
+++ b/pkgs/by-name/ip/ipam/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
 }:
 
@@ -10,8 +10,7 @@ buildGoModule rec {
   pname = "ipam";
   version = "0.3.0-1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "lauralani";
     repo = "ipam";
     rev = "v${version}";
diff --git a/pkgs/by-name/ip/ipmitool/package.nix b/pkgs/by-name/ip/ipmitool/package.nix
index 565b815874fa..525cccfc2a8f 100644
--- a/pkgs/by-name/ip/ipmitool/package.nix
+++ b/pkgs/by-name/ip/ipmitool/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoreconfHook,
   pkg-config,
   openssl,
@@ -19,8 +19,7 @@ stdenv.mkDerivation {
   pname = "ipmitool";
   version = "1.8.19-unstable-2025-02-18";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "IPMITool";
     repo = "ipmitool";
     rev = "3c91e6d91ec6090fe548c55ef301c33ff20c8ed8";
diff --git a/pkgs/by-name/jd/jdupes/package.nix b/pkgs/by-name/jd/jdupes/package.nix
index 226e316306ad..767ba5ac7527 100644
--- a/pkgs/by-name/jd/jdupes/package.nix
+++ b/pkgs/by-name/jd/jdupes/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   libjodycode,
 }:
 
@@ -9,8 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "jdupes";
   version = "1.31.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "jbruchon";
     repo = "jdupes";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/jo/jogger/package.nix b/pkgs/by-name/jo/jogger/package.nix
index 3c67a0fafb9a..dd938e52d4ad 100644
--- a/pkgs/by-name/jo/jogger/package.nix
+++ b/pkgs/by-name/jo/jogger/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   meson,
   ninja,
@@ -23,8 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "jogger";
   version = "1.2.5";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "baarkerlounger";
     repo = "jogger";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/ka/kabeljau/package.nix b/pkgs/by-name/ka/kabeljau/package.nix
index 6937a9bafe18..ac951fddccfb 100644
--- a/pkgs/by-name/ka/kabeljau/package.nix
+++ b/pkgs/by-name/ka/kabeljau/package.nix
@@ -1,7 +1,7 @@
 {
   stdenvNoCC,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   just,
   imagemagick,
   makeWrapper,
@@ -13,8 +13,7 @@ stdenvNoCC.mkDerivation rec {
   pname = "kabeljau";
   version = "2.1.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "kabeljau";
     rev = "v${version}";
diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
index 6545ac693b3d..7b1568e69aca 100644
--- a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
+++ b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromGitea,
+  fetchFromCodeberg,
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
@@ -12,9 +12,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "katawa-shoujo-re-engineered";
   version = "2.0.3";
 
-  src = fetchFromGitea {
+  src = fetchFromCodeberg {
     # GitHub mirror at fleetingheart/ksre
-    domain = "codeberg.org";
     owner = "fhs";
     repo = "katawa-shoujo-re-engineered";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ka/kaufkauflist/package.nix b/pkgs/by-name/ka/kaufkauflist/package.nix
index 5ff7103e7da9..8e4ad879104a 100644
--- a/pkgs/by-name/ka/kaufkauflist/package.nix
+++ b/pkgs/by-name/ka/kaufkauflist/package.nix
@@ -3,7 +3,7 @@
   buildPackages,
   fetchFromGitHub,
   buildNpmPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
 }:
 
@@ -30,8 +30,7 @@ buildNpmPackage rec {
   pname = "kaufkauflist";
   version = "4.0.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "kaufkauflist";
     rev = "v${version}";
diff --git a/pkgs/by-name/ke/keyoxide-cli/package.nix b/pkgs/by-name/ke/keyoxide-cli/package.nix
index fc658b7c4525..d7836b3ff99e 100644
--- a/pkgs/by-name/ke/keyoxide-cli/package.nix
+++ b/pkgs/by-name/ke/keyoxide-cli/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   fetchYarnDeps,
   yarnConfigHook,
   yarnBuildHook,
@@ -14,8 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "keyoxide-cli";
   version = "0.4.4";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "keyoxide";
     repo = "keyoxide-cli";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/ki/kitget/package.nix b/pkgs/by-name/ki/kitget/package.nix
index 6dc995e5de14..580315f0ca0a 100644
--- a/pkgs/by-name/ki/kitget/package.nix
+++ b/pkgs/by-name/ki/kitget/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   openssl,
   pkg-config,
@@ -10,8 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kitget";
   version = "0.0.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "koibtw";
     repo = "kitget";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index c3900db56c88..b5e9c7720267 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   desktop-file-utils,
   gettext,
   glib,
@@ -27,8 +27,7 @@ python3.pkgs.buildPythonApplication rec {
   version = "1.101.0";
   pyproject = false;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "valos";
     repo = "Komikku";
     tag = "v${version}";
diff --git a/pkgs/by-name/kx/kx-aspe-cli/package.nix b/pkgs/by-name/kx/kx-aspe-cli/package.nix
index cc96385d3a03..8fed9502499c 100644
--- a/pkgs/by-name/kx/kx-aspe-cli/package.nix
+++ b/pkgs/by-name/kx/kx-aspe-cli/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   openssl,
 }:
@@ -10,8 +10,7 @@ rustPlatform.buildRustPackage rec {
   pname = "kx-aspe-cli";
   version = "0-unstable-2024-04-06";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "keyoxide";
     repo = "kx-aspe-cli";
     rev = "492df7edae95a8636bb59c4e5c1607053dab2c78";
diff --git a/pkgs/by-name/l8/l8w8jwt/package.nix b/pkgs/by-name/l8/l8w8jwt/package.nix
index 1f6765e9cc0e..e632841710de 100644
--- a/pkgs/by-name/l8/l8w8jwt/package.nix
+++ b/pkgs/by-name/l8/l8w8jwt/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
 }:
 
@@ -9,8 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "l8w8jwt";
   version = "2.5.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "GlitchedPolygons";
     repo = "l8w8jwt";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/la/lauti/package.nix b/pkgs/by-name/la/lauti/package.nix
index 59be0ae01f92..bc25d3f0f0c8 100644
--- a/pkgs/by-name/la/lauti/package.nix
+++ b/pkgs/by-name/la/lauti/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   callPackage,
   nixosTests,
 }:
 
 let
   version = "1.1.0";
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Klasse-Methode";
     repo = "lauti";
     tag = "v${version}";
diff --git a/pkgs/by-name/lc/lcagent/package.nix b/pkgs/by-name/lc/lcagent/package.nix
index 47e2b02d263f..47791c21d271 100644
--- a/pkgs/by-name/lc/lcagent/package.nix
+++ b/pkgs/by-name/lc/lcagent/package.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
   stdenv,
   flex,
@@ -12,8 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lcagent";
   version = "0.1.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "librecast";
     repo = "lcagent";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/lc/lcrq/package.nix b/pkgs/by-name/lc/lcrq/package.nix
index 8ce9de456942..981b7a915f89 100644
--- a/pkgs/by-name/lc/lcrq/package.nix
+++ b/pkgs/by-name/lc/lcrq/package.nix
@@ -1,14 +1,13 @@
 {
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "lcrq";
   version = "0.3.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "librecast";
     repo = "lcrq";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/lc/lcsync/package.nix b/pkgs/by-name/lc/lcsync/package.nix
index cc4746c77ddc..aceffbec5de7 100644
--- a/pkgs/by-name/lc/lcsync/package.nix
+++ b/pkgs/by-name/lc/lcsync/package.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitea,
+  fetchFromCodeberg,
   lcrq,
   lib,
   librecast,
@@ -10,8 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lcsync";
   version = "0.3.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "librecast";
     repo = "lcsync";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/lc/lctime/package.nix b/pkgs/by-name/lc/lctime/package.nix
index daed70c1792e..b3b6240f4241 100644
--- a/pkgs/by-name/lc/lctime/package.nix
+++ b/pkgs/by-name/lc/lctime/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   python3Packages,
-  fetchFromGitea,
+  fetchFromCodeberg,
   runCommand,
   lctime,
   ngspice,
@@ -14,8 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.0.28";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "librecell";
     repo = "lctime";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/li/libHX/package.nix b/pkgs/by-name/li/libHX/package.nix
index 42a9ce958f86..ef813680172c 100644
--- a/pkgs/by-name/li/libHX/package.nix
+++ b/pkgs/by-name/li/libHX/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoreconfHook,
   nix-update-script,
 }:
@@ -10,8 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libHX";
   version = "5.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     tag = "v${finalAttrs.version}";
     owner = "jengelh";
     repo = "libhx";
diff --git a/pkgs/by-name/li/libid3tag/package.nix b/pkgs/by-name/li/libid3tag/package.nix
index c0402216d408..97e9f1a76e70 100644
--- a/pkgs/by-name/li/libid3tag/package.nix
+++ b/pkgs/by-name/li/libid3tag/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   fetchpatch,
   cmake,
   gperf,
@@ -17,8 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "tenacityteam";
     repo = "libid3tag";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/li/libjodycode/package.nix b/pkgs/by-name/li/libjodycode/package.nix
index 4d936184afb0..c170bc447118 100644
--- a/pkgs/by-name/li/libjodycode/package.nix
+++ b/pkgs/by-name/li/libjodycode/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   jdupes,
   fixDarwinDylibNames,
 }:
@@ -16,8 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "jbruchon";
     repo = "libjodycode";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/li/librecast/package.nix b/pkgs/by-name/li/librecast/package.nix
index 09788ebe8f46..9c817ca2534c 100644
--- a/pkgs/by-name/li/librecast/package.nix
+++ b/pkgs/by-name/li/librecast/package.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lcrq,
   lib,
   libsodium,
@@ -10,8 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "librecast";
   version = "0.11.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "librecast";
     repo = "librecast";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/li/libssc/package.nix b/pkgs/by-name/li/libssc/package.nix
index 7eba4d22b9d2..a0bed1bc8a3b 100644
--- a/pkgs/by-name/li/libssc/package.nix
+++ b/pkgs/by-name/li/libssc/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   meson,
   ninja,
   glib,
@@ -15,8 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libssc";
   version = "0.2.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "DylanVanAssche";
     repo = "libssc";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/li/listenbrainz-mpd/package.nix b/pkgs/by-name/li/listenbrainz-mpd/package.nix
index dfba0edbbb44..d35f933bac25 100644
--- a/pkgs/by-name/li/listenbrainz-mpd/package.nix
+++ b/pkgs/by-name/li/listenbrainz-mpd/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   stdenv,
   openssl,
@@ -15,8 +15,7 @@ rustPlatform.buildRustPackage rec {
   pname = "listenbrainz-mpd";
   version = "2.3.9";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "elomatreb";
     repo = "listenbrainz-mpd";
     rev = "v${version}";
diff --git a/pkgs/by-name/li/litemdview/package.nix b/pkgs/by-name/li/litemdview/package.nix
index 63f08fb7fd8f..ec6cb70175ee 100644
--- a/pkgs/by-name/li/litemdview/package.nix
+++ b/pkgs/by-name/li/litemdview/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   gtkmm3,
   autoreconfHook,
   pkg-config,
@@ -12,8 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "litemdview";
   version = "0.0.32";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "g0tsu";
     repo = "litemdview";
     rev = "litemdview-${finalAttrs.version}";
diff --git a/pkgs/by-name/ls/lspmux/package.nix b/pkgs/by-name/ls/lspmux/package.nix
index 70e7d119d7ff..5e3fce8ce39d 100644
--- a/pkgs/by-name/ls/lspmux/package.nix
+++ b/pkgs/by-name/ls/lspmux/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
 }:
 
@@ -8,8 +8,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lspmux";
   version = "0.3.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "p2502";
     repo = "lspmux";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
index 341188ab873a..0d1e2e73693e 100644
--- a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
+++ b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   python3Packages,
   qt6,
   bash,
@@ -15,8 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lxqt-panel-profiles";
   version = "1.3";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "MrReplikant";
     repo = "lxqt-panel-profiles";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index 5119ca1660ad..7b937ad12d5e 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -1,6 +1,6 @@
 {
   callPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
   libxcb,
   linux-pam,
@@ -19,8 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ly";
   version = "1.3.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "fairyglade";
     repo = "ly";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/md/mdhtml/package.nix b/pkgs/by-name/md/mdhtml/package.nix
index 46ea013e620f..a88caaeddf01 100644
--- a/pkgs/by-name/md/mdhtml/package.nix
+++ b/pkgs/by-name/md/mdhtml/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 buildGoModule rec {
   pname = "mdhtml";
   version = "1.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Tomkoid";
     repo = "mdhtml";
     rev = version;
diff --git a/pkgs/by-name/me/meme-bingo-web/package.nix b/pkgs/by-name/me/meme-bingo-web/package.nix
index 16588bf0af74..b1563ff8ab44 100644
--- a/pkgs/by-name/me/meme-bingo-web/package.nix
+++ b/pkgs/by-name/me/meme-bingo-web/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   makeWrapper,
   nix-update-script,
@@ -10,8 +10,7 @@ rustPlatform.buildRustPackage rec {
   pname = "meme-bingo-web";
   version = "1.2.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "meme-bingo-web";
     rev = "v${version}";
diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
index 8945328f808b..33bf9bfb0761 100644
--- a/pkgs/by-name/me/mergiraf/package.nix
+++ b/pkgs/by-name/me/mergiraf/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   nix-update-script,
 
@@ -13,8 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mergiraf";
   version = "0.16.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "mergiraf";
     repo = "mergiraf";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
index ea7345ccfa51..ff3911fde990 100644
--- a/pkgs/by-name/me/mew/package.nix
+++ b/pkgs/by-name/me/mew/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
 
   # nativeBuildInputs
   pkg-config,
@@ -18,8 +18,7 @@ stdenv.mkDerivation {
   pname = "mew";
   version = "1.0-unstable-2025-06-20";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "sewn";
     repo = "mew";
     rev = "af6440da8fe6683cf0b873e0a98c293bf02c3447";
diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
index bea392cf666a..bc056858f50d 100644
--- a/pkgs/by-name/mi/mitra/package.nix
+++ b/pkgs/by-name/mi/mitra/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
 }:
 
@@ -10,8 +10,7 @@ rustPlatform.buildRustPackage rec {
   pname = "mitra";
   version = "4.16.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "silverpill";
     repo = "mitra";
     rev = "v${version}";
diff --git a/pkgs/by-name/mk/mkvtoolnix/package.nix b/pkgs/by-name/mk/mkvtoolnix/package.nix
index 1fd01afbdbf5..4ecf155ba97b 100644
--- a/pkgs/by-name/mk/mkvtoolnix/package.nix
+++ b/pkgs/by-name/mk/mkvtoolnix/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   autoreconfHook,
   rake,
@@ -54,8 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "mkvtoolnix";
   version = "96.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "mbunkus";
     repo = "mkvtoolnix";
     tag = "release-${finalAttrs.version}";
diff --git a/pkgs/by-name/ml/mlmmj/package.nix b/pkgs/by-name/ml/mlmmj/package.nix
index aeedb8f1c644..756e3766e935 100644
--- a/pkgs/by-name/ml/mlmmj/package.nix
+++ b/pkgs/by-name/ml/mlmmj/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoreconfHook,
   atf,
   pkg-config,
@@ -11,8 +11,7 @@ stdenv.mkDerivation rec {
   pname = "mlmmj";
   version = "1.5.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "mlmmj";
     repo = "mlmmj";
     tag = "RELEASE_" + lib.replaceStrings [ "." ] [ "_" ] version;
diff --git a/pkgs/by-name/mo/mozhi/package.nix b/pkgs/by-name/mo/mozhi/package.nix
index a47bf73ce67f..be9f50027abb 100644
--- a/pkgs/by-name/mo/mozhi/package.nix
+++ b/pkgs/by-name/mo/mozhi/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   unstableGitUpdater,
 }:
 buildGoModule {
   pname = "mozhi";
   version = "0-unstable-2026-01-10";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "aryak";
     repo = "mozhi";
     rev = "6b3f675b8d4c8fb852e88f0696d0c4d72516e618";
diff --git a/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix b/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
index 6bbc22cd4cd6..81357dcd98a6 100644
--- a/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
+++ b/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildLua,
-  fetchFromGitea,
+  fetchFromCodeberg,
   unstableGitUpdater,
   curl,
   coreutils,
@@ -12,8 +12,7 @@ buildLua {
   version = "0-unstable-2025-12-21";
   scriptPath = "sponsorblock_minimal.lua";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "jouni";
     repo = "mpv_sponsorblock_minimal";
     rev = "8f4b186d6ea46e6fe0e5e94a53dda2f50dceb576";
diff --git a/pkgs/by-name/ne/newsraft/package.nix b/pkgs/by-name/ne/newsraft/package.nix
index 8afd52549f36..5107418dbdc2 100644
--- a/pkgs/by-name/ne/newsraft/package.nix
+++ b/pkgs/by-name/ne/newsraft/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   curl,
   expat,
@@ -14,8 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "newsraft";
   version = "0.35";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "newsraft";
     repo = "newsraft";
     rev = "newsraft-${finalAttrs.version}";
diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index f6121650c7f9..ae038879e230 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   runtimeShell,
 }:
 
@@ -9,8 +9,7 @@ stdenv.mkDerivation {
   pname = "ngn-k";
   version = "0-unstable-2025-01-04";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "ngn";
     repo = "k";
     rev = "feb51a61443dac03213c4e97edd8df679a4a3aaa";
diff --git a/pkgs/by-name/ni/nix-web/package.nix b/pkgs/by-name/ni/nix-web/package.nix
index bc6b243339e7..f916c1c57825 100644
--- a/pkgs/by-name/ni/nix-web/package.nix
+++ b/pkgs/by-name/ni/nix-web/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   openssl,
   nixVersions,
@@ -19,8 +19,7 @@ rustPlatform.buildRustPackage rec {
   pname = "nix-web";
   version = "0.4.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "gorgon";
     repo = "gorgon";
     rev = "nix-web-v${version}";
diff --git a/pkgs/by-name/nm/nm-file-secret-agent/package.nix b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
index 0e7aa6054298..172f4b42840f 100644
--- a/pkgs/by-name/nm/nm-file-secret-agent/package.nix
+++ b/pkgs/by-name/nm/nm-file-secret-agent/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   dbus,
   networkmanager,
@@ -11,8 +11,7 @@ rustPlatform.buildRustPackage rec {
   pname = "nm-file-secret-agent";
   version = "1.2.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "lilly";
     repo = "nm-file-secret-agent";
     rev = "v${version}";
diff --git a/pkgs/by-name/no/nodeinfo/package.nix b/pkgs/by-name/no/nodeinfo/package.nix
index 8f975cc5b37b..17b2154ec6fc 100644
--- a/pkgs/by-name/no/nodeinfo/package.nix
+++ b/pkgs/by-name/no/nodeinfo/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   buildGoModule,
 }:
 buildGoModule rec {
@@ -8,8 +8,7 @@ buildGoModule rec {
   version = "1.0.0";
   vendorHash = "sha256-P0klk3YWa2qprCUNUjiuF+Akxh246WCu4vwUAZmSDCw=";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "thefederationinfo";
     repo = "nodeinfo-go";
     tag = "v${version}";
diff --git a/pkgs/by-name/ns/nsxiv/package.nix b/pkgs/by-name/ns/nsxiv/package.nix
index 5c7f46292a33..6cfd8644b8af 100644
--- a/pkgs/by-name/ns/nsxiv/package.nix
+++ b/pkgs/by-name/ns/nsxiv/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   giflib,
   imlib2Full,
   libXft,
@@ -15,8 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "nsxiv";
   version = "33";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "nsxiv";
     repo = "nsxiv";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/nu/nucleus/package.nix b/pkgs/by-name/nu/nucleus/package.nix
index 219dd6b953b4..0f1987f1f10c 100644
--- a/pkgs/by-name/nu/nucleus/package.nix
+++ b/pkgs/by-name/nu/nucleus/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   python3Packages,
-  fetchFromGitea,
+  fetchFromCodeberg,
   ninja,
   meson,
   pkg-config,
@@ -21,8 +21,7 @@ python3Packages.buildPythonApplication {
   inherit version;
   pyproject = false;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "lo-vely";
     repo = "nucleus";
     tag = "v${version}";
diff --git a/pkgs/by-name/op/openpgp-card-tools/package.nix b/pkgs/by-name/op/openpgp-card-tools/package.nix
index c0e800712df2..6f1b10535ba9 100644
--- a/pkgs/by-name/op/openpgp-card-tools/package.nix
+++ b/pkgs/by-name/op/openpgp-card-tools/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
   pkg-config,
   pcsclite,
@@ -15,8 +15,7 @@ rustPlatform.buildRustPackage rec {
   pname = "openpgp-card-tools";
   version = "0.11.10";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "openpgp-card";
     repo = "openpgp-card-tools";
     rev = "v${version}";
diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
index a57e4438b9a8..527f94a2dbc4 100644
--- a/pkgs/by-name/ou/outfly/package.nix
+++ b/pkgs/by-name/ou/outfly/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   makeDesktopItem,
   pkg-config,
@@ -18,8 +18,7 @@
 rustPlatform.buildRustPackage rec {
   pname = "outfly";
   version = "0.14.0";
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "outfly";
     repo = "outfly";
     tag = "v${version}";
diff --git a/pkgs/by-name/pa/pam_mount/package.nix b/pkgs/by-name/pa/pam_mount/package.nix
index a3c9ff0712db..3906ea4f1980 100644
--- a/pkgs/by-name/pa/pam_mount/package.nix
+++ b/pkgs/by-name/pa/pam_mount/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoreconfHook,
   perl,
   pkg-config,
@@ -19,8 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "pam_mount";
   version = "2.22";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     tag = "v${finalAttrs.version}";
     owner = "jengelh";
     repo = "pam_mount";
diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
index f2b82e49b3ff..fae20d3bebf9 100644
--- a/pkgs/by-name/pa/pay-respects/package.nix
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   versionCheckHook,
 }:
@@ -8,8 +8,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pay-respects";
   version = "0.7.9";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "iff";
     repo = "pay-respects";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/pc/pcapc/package.nix b/pkgs/by-name/pc/pcapc/package.nix
index 8bfeac8926a3..fc8d80fdd94e 100644
--- a/pkgs/by-name/pc/pcapc/package.nix
+++ b/pkgs/by-name/pc/pcapc/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   libpcap,
 }:
 
@@ -9,8 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "pcapc";
   version = "1.0.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "post-factum";
     repo = "pcapc";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ph/phantom/package.nix b/pkgs/by-name/ph/phantom/package.nix
index 48c1909604c0..75325e55c0dd 100644
--- a/pkgs/by-name/ph/phantom/package.nix
+++ b/pkgs/by-name/ph/phantom/package.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   qt6,
   cmark-gfm,
   cmake,
@@ -12,8 +12,7 @@ stdenv.mkDerivation {
   pname = "phantom";
   version = "0.0.0-unstable-2025-12-22";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "ItsZariep";
     repo = "Phantom";
     rev = "7bba1e0a2d9b33d881fb999bb543324d14355505";
diff --git a/pkgs/by-name/po/poezio/package.nix b/pkgs/by-name/po/poezio/package.nix
index 846af28d28db..88cbb15a9bc8 100644
--- a/pkgs/by-name/po/poezio/package.nix
+++ b/pkgs/by-name/po/poezio/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   python3,
 }:
@@ -10,8 +10,7 @@ python3.pkgs.buildPythonApplication rec {
   version = "0.14";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "poezio";
     repo = "poezio";
     rev = "v${version}";
diff --git a/pkgs/by-name/qi/qiv/package.nix b/pkgs/by-name/qi/qiv/package.nix
index 03615b74947d..910ff960d594 100644
--- a/pkgs/by-name/qi/qiv/package.nix
+++ b/pkgs/by-name/qi/qiv/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   gtk3,
   file,
@@ -13,8 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "qiv";
   version = "3.0.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "ciberandy";
     repo = "qiv";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ra/ratman/package.nix b/pkgs/by-name/ra/ratman/package.nix
index ba755fa1e2ac..0c7e2422d2a7 100644
--- a/pkgs/by-name/ra/ratman/package.nix
+++ b/pkgs/by-name/ra/ratman/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   fetchNpmDeps,
   installShellFiles,
   pkg-config,
@@ -15,8 +15,7 @@ rustPlatform.buildRustPackage rec {
   pname = "ratman";
   version = "0.7.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "irdest";
     repo = "irdest";
     tag = version;
diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
index 92fe8d79ac89..50541cb17818 100644
--- a/pkgs/by-name/re/readeck/package.nix
+++ b/pkgs/by-name/re/readeck/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   fetchNpmDeps,
   buildGoModule,
   nodejs_22,
@@ -12,8 +12,7 @@ buildGoModule rec {
   pname = "readeck";
   version = "0.21.5";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "readeck";
     repo = "readeck";
     tag = version;
diff --git a/pkgs/by-name/re/recordbox/package.nix b/pkgs/by-name/re/recordbox/package.nix
index 0678773dacd5..0b01223eaf60 100644
--- a/pkgs/by-name/re/recordbox/package.nix
+++ b/pkgs/by-name/re/recordbox/package.nix
@@ -6,7 +6,7 @@
   cargo,
   dbus,
   desktop-file-utils,
-  fetchFromGitea,
+  fetchFromCodeberg,
   glib,
   libglycin,
   glycin-loaders,
@@ -31,8 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "recordbox";
   version = "0.10.4";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "edestcroix";
     repo = "Recordbox";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
index e153ee5ee582..8a5281c6c75d 100644
--- a/pkgs/by-name/ri/rimgo/package.nix
+++ b/pkgs/by-name/ri/rimgo/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   buildGoModule,
   tailwindcss_3,
 }:
@@ -8,8 +8,7 @@ buildGoModule rec {
   pname = "rimgo";
   version = "1.2.6";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "rimgo";
     repo = "rimgo";
     rev = "v${version}";
diff --git a/pkgs/by-name/ri/river-classic/package.nix b/pkgs/by-name/ri/river-classic/package.nix
index 4a2960157a7f..989d07331e18 100644
--- a/pkgs/by-name/ri/river-classic/package.nix
+++ b/pkgs/by-name/ri/river-classic/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   callPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   libGL,
   libX11,
   libevdev,
@@ -29,8 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" ] ++ lib.optionals withManpages [ "man" ];
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "river";
     repo = "river-classic";
     hash = "sha256-UhWA7jmBDhktHqHds06C0GY+xzlQZZezYopsLmIAGgI=";
diff --git a/pkgs/by-name/rp/rpPPPoE/package.nix b/pkgs/by-name/rp/rpPPPoE/package.nix
index 04be5ad93585..74aa68d07526 100644
--- a/pkgs/by-name/rp/rpPPPoE/package.nix
+++ b/pkgs/by-name/rp/rpPPPoE/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   ppp,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rp-pppoe";
   version = "4.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dskoll";
     repo = "rp-pppoe";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/rs/rsop/package.nix b/pkgs/by-name/rs/rsop/package.nix
index 6ff92c7fe5ba..3aa7976e1215 100644
--- a/pkgs/by-name/rs/rsop/package.nix
+++ b/pkgs/by-name/rs/rsop/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   pcsclite,
   nix-update-script,
@@ -13,8 +13,7 @@ rustPlatform.buildRustPackage rec {
   pname = "rsop";
   version = "0.9.3";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "heiko";
     repo = "rsop";
     rev = "rsop/v${version}";
diff --git a/pkgs/by-name/rw/rwedid/package.nix b/pkgs/by-name/rw/rwedid/package.nix
index fff8bdfb429c..b891fb03e045 100644
--- a/pkgs/by-name/rw/rwedid/package.nix
+++ b/pkgs/by-name/rw/rwedid/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   udevCheckHook,
   xz,
@@ -11,8 +11,7 @@ rustPlatform.buildRustPackage rec {
   pname = "rwedid";
   version = "0.3.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "ral";
     repo = "rwedid";
     rev = version;
diff --git a/pkgs/by-name/sa/sanctity/package.nix b/pkgs/by-name/sa/sanctity/package.nix
index 2e822be03a07..0142fe13efc7 100644
--- a/pkgs/by-name/sa/sanctity/package.nix
+++ b/pkgs/by-name/sa/sanctity/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "sanctity";
   version = "1.3.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "sanctity";
     rev = "v${version}";
diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
index ace84e0a9681..df13d174641c 100644
--- a/pkgs/by-name/sa/satellite/package.nix
+++ b/pkgs/by-name/sa/satellite/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   python3,
-  fetchFromGitea,
+  fetchFromCodeberg,
   gobject-introspection,
   libadwaita,
   modemmanager,
@@ -15,8 +15,7 @@ python3.pkgs.buildPythonApplication rec {
 
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "tpikonen";
     repo = "satellite";
     tag = version;
diff --git a/pkgs/by-name/se/seehecht/package.nix b/pkgs/by-name/se/seehecht/package.nix
index c68d29816bfd..aa1dce7a9761 100644
--- a/pkgs/by-name/se/seehecht/package.nix
+++ b/pkgs/by-name/se/seehecht/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "seehecht";
   version = "3.0.3";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "seehecht";
     rev = "v${version}";
diff --git a/pkgs/by-name/se/seppo/package.nix b/pkgs/by-name/se/seppo/package.nix
index 0c5488c639ff..de64312ee235 100644
--- a/pkgs/by-name/se/seppo/package.nix
+++ b/pkgs/by-name/se/seppo/package.nix
@@ -1,6 +1,6 @@
 {
   ocamlPackages,
-  fetchFromGitea,
+  fetchFromCodeberg,
   ocaml-crunch,
   seppo,
   lib,
@@ -14,8 +14,7 @@ ocamlPackages.buildDunePackage {
   pname = "seppo";
   version = "0-unstable-2025-08-07";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "seppo";
     repo = "seppo";
     rev = "d927311cae64883fe2b88f5a1c7e17c8cc525bad";
diff --git a/pkgs/by-name/sn/snac2/package.nix b/pkgs/by-name/sn/snac2/package.nix
index a8a1fca0fdb4..2a508fd337d7 100644
--- a/pkgs/by-name/sn/snac2/package.nix
+++ b/pkgs/by-name/sn/snac2/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   curl,
   openssl,
   nix-update-script,
@@ -12,8 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "snac2";
   version = "2.89";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "grunfink";
     repo = "snac2";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/sn/snekim/package.nix b/pkgs/by-name/sn/snekim/package.nix
index 5591b97234ba..8deefd7515d2 100644
--- a/pkgs/by-name/sn/snekim/package.nix
+++ b/pkgs/by-name/sn/snekim/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
   buildNimPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 buildNimPackage (finalAttrs: {
   pname = "snekim";
   version = "1.2.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "annaaurora";
     repo = "snekim";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/so/soju/package.nix b/pkgs/by-name/so/soju/package.nix
index 70dbabad2119..a7135d57f745 100644
--- a/pkgs/by-name/so/soju/package.nix
+++ b/pkgs/by-name/so/soju/package.nix
@@ -1,6 +1,6 @@
 {
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
   lib,
   nixosTests,
@@ -14,8 +14,7 @@ buildGoModule (finalAttrs: {
   pname = "soju";
   version = "0.10.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "emersion";
     repo = "soju";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
index 66a7ab3fad45..7e73238d6717 100644
--- a/pkgs/by-name/so/soundalike/package.nix
+++ b/pkgs/by-name/so/soundalike/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   chromaprint,
   makeWrapper,
   versionCheckHook,
@@ -11,8 +11,7 @@ buildGoModule rec {
   pname = "soundalike";
   version = "0.1.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "derat";
     repo = "soundalike";
     tag = "v${version}";
@@ -36,8 +35,7 @@ buildGoModule rec {
   doCheck = true;
   # need to grab another repo for music test data
   testDataVersion = "0.0.1";
-  testData = fetchFromGitea {
-    domain = "codeberg.org";
+  testData = fetchFromCodeberg {
     owner = "derat";
     repo = "soundalike-testdata";
     tag = "v${testDataVersion}";
diff --git a/pkgs/by-name/so/soundtouch/package.nix b/pkgs/by-name/so/soundtouch/package.nix
index 8bb777fe0b9c..911006b124db 100644
--- a/pkgs/by-name/so/soundtouch/package.nix
+++ b/pkgs/by-name/so/soundtouch/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoconf,
   automake,
   libtool,
@@ -11,8 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "soundtouch";
   version = "2.4.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "soundtouch";
     repo = "soundtouch";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/sq/sqlauncher/package.nix b/pkgs/by-name/sq/sqlauncher/package.nix
index 0a5ad1f68f5a..fc514e4c048f 100644
--- a/pkgs/by-name/sq/sqlauncher/package.nix
+++ b/pkgs/by-name/sq/sqlauncher/package.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
   ninja,
   qt6,
@@ -11,8 +11,7 @@ stdenv.mkDerivation {
   pname = "sqlauncher";
   version = "0.0.0-unstable-2025-12-30";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "ItsZariep";
     repo = "SQLauncher";
     rev = "4a82d0f5d1394f3ff850297939b62357f7f3ce0f";
diff --git a/pkgs/by-name/ss/ssh-openpgp-auth/generic.nix b/pkgs/by-name/ss/ssh-openpgp-auth/generic.nix
index 6b6aeacbbf05..f94b99a4037d 100644
--- a/pkgs/by-name/ss/ssh-openpgp-auth/generic.nix
+++ b/pkgs/by-name/ss/ssh-openpgp-auth/generic.nix
@@ -3,7 +3,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   just,
   rust-script,
@@ -23,8 +23,7 @@
 rustPlatform.buildRustPackage {
   inherit pname version;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "wiktor";
     repo = "ssh-openpgp-auth";
     # See also: https://codeberg.org/wiktor/ssh-openpgp-auth/pulls/92#issuecomment-1635274
diff --git a/pkgs/by-name/ss/ssh-tools/package.nix b/pkgs/by-name/ss/ssh-tools/package.nix
index e8fc72f3d4e4..d84226b87566 100644
--- a/pkgs/by-name/ss/ssh-tools/package.nix
+++ b/pkgs/by-name/ss/ssh-tools/package.nix
@@ -2,7 +2,7 @@
   lib,
   bash,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
   perl,
 }:
@@ -11,8 +11,7 @@ buildGoModule rec {
   pname = "ssh-tools";
   version = "1.9";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "vaporup";
     repo = "ssh-tools";
     tag = "v${version}";
diff --git a/pkgs/by-name/st/stockpile/package.nix b/pkgs/by-name/st/stockpile/package.nix
index 7b5151806943..7860c3378ea8 100644
--- a/pkgs/by-name/st/stockpile/package.nix
+++ b/pkgs/by-name/st/stockpile/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   meson,
   ninja,
   pkg-config,
@@ -17,8 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "stockpile";
   version = "0.5.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "turtle";
     repo = "stockpile";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/sx/sxcs/package.nix b/pkgs/by-name/sx/sxcs/package.nix
index e85531c41077..18373029078f 100644
--- a/pkgs/by-name/sx/sxcs/package.nix
+++ b/pkgs/by-name/sx/sxcs/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   libxcursor,
   libx11,
   installShellFiles,
@@ -11,8 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "sxcs";
   version = "1.1.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "NRK";
     repo = "sxcs";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/sy/synadm/package.nix b/pkgs/by-name/sy/synadm/package.nix
index 5a3cede9f356..6dfbd9bbb397 100644
--- a/pkgs/by-name/sy/synadm/package.nix
+++ b/pkgs/by-name/sy/synadm/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   python3Packages,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
 }:
 
@@ -10,8 +10,7 @@ python3Packages.buildPythonApplication rec {
   version = "0.49.2";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "synadm";
     repo = "synadm";
     tag = "v${version}";
diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index 4af8231506fb..4f9fbbc5348a 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
   ninja,
   wxGTK32,
@@ -52,8 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "tenacity";
   version = "1.3.4";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "tenacityteam";
     repo = "tenacity";
     fetchSubmodules = true;
diff --git a/pkgs/by-name/tl/tllist/package.nix b/pkgs/by-name/tl/tllist/package.nix
index e55db46383f0..d81811cbc55b 100644
--- a/pkgs/by-name/tl/tllist/package.nix
+++ b/pkgs/by-name/tl/tllist/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   meson,
   ninja,
 }:
@@ -10,8 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "tllist";
   version = "1.1.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "tllist";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/tu/turbocase/package.nix b/pkgs/by-name/tu/turbocase/package.nix
index cfc46e3c5a27..38a5cd6d73cc 100644
--- a/pkgs/by-name/tu/turbocase/package.nix
+++ b/pkgs/by-name/tu/turbocase/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   python3,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -9,8 +9,7 @@ python3.pkgs.buildPythonApplication rec {
   version = "1.8.0";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "MartijnBraam";
     repo = "TurboCase";
     rev = version;
diff --git a/pkgs/by-name/tu/turnon/package.nix b/pkgs/by-name/tu/turnon/package.nix
index 1fa81fb30e80..117d223342b9 100644
--- a/pkgs/by-name/tu/turnon/package.nix
+++ b/pkgs/by-name/tu/turnon/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   cairo,
   pango,
@@ -20,8 +20,7 @@ rustPlatform.buildRustPackage {
   pname = "turnon";
   version = version;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "swsnr";
     repo = "turnon";
     rev = "v${version}";
diff --git a/pkgs/by-name/tu/turntable/package.nix b/pkgs/by-name/tu/turntable/package.nix
index 078190806a3c..c7a83d50e297 100644
--- a/pkgs/by-name/tu/turntable/package.nix
+++ b/pkgs/by-name/tu/turntable/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   meson,
   ninja,
   pkg-config,
@@ -25,8 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "turntable";
   version = "0.4.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "GeopJr";
     repo = "Turntable";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
index d2ac1c6f34d1..cdba9151e29c 100644
--- a/pkgs/by-name/ty/typesetter/package.nix
+++ b/pkgs/by-name/ty/typesetter/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
 
   # nativeBuildInputs
@@ -32,8 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "typesetter";
   version = "0.9.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "haydn";
     repo = "typesetter";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ub/ubpm/package.nix b/pkgs/by-name/ub/ubpm/package.nix
index 7ed89497bee4..4a6f1b928b4c 100644
--- a/pkgs/by-name/ub/ubpm/package.nix
+++ b/pkgs/by-name/ub/ubpm/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   qt6,
   udev,
   pkg-config,
@@ -12,8 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.13.0-unstable-2025-10-18";
   baseVersion = lib.head (lib.splitString "-" finalAttrs.version);
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "LazyT";
     repo = "ubpm";
     rev = "748ce8504185ae96dbdbd1cff5352d1eef2c046d";
diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index e210cc4253db..c7218760da58 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   fetchpatch,
   ffmpeg-headless,
   mediainfo,
@@ -21,8 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "2026.01.03";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "plotski";
     repo = "upsies";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/uw/uwu-colors/package.nix b/pkgs/by-name/uw/uwu-colors/package.nix
index 4ee85a766f2d..e07d12e355b1 100644
--- a/pkgs/by-name/uw/uwu-colors/package.nix
+++ b/pkgs/by-name/uw/uwu-colors/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
 }:
 
@@ -8,8 +8,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uwu-colors";
   version = "0.4.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "q60";
     repo = "uwu_colors";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/wa/wallust/package.nix b/pkgs/by-name/wa/wallust/package.nix
index 33d95f29d367..59768f6008f2 100644
--- a/pkgs/by-name/wa/wallust/package.nix
+++ b/pkgs/by-name/wa/wallust/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   rustPlatform,
   nix-update-script,
   imagemagick,
@@ -11,8 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wallust";
   version = "3.5.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "explosion-mental";
     repo = "wallust";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/wa/waylock/package.nix b/pkgs/by-name/wa/waylock/package.nix
index 3c5e8ccdafe1..465014f33b40 100644
--- a/pkgs/by-name/wa/waylock/package.nix
+++ b/pkgs/by-name/wa/waylock/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   callPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   libxkbcommon,
   pam,
   pkg-config,
@@ -17,8 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "waylock";
   version = "1.5.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "ifreund";
     repo = "waylock";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/wb/wbg/package.nix b/pkgs/by-name/wb/wbg/package.nix
index c387f186611a..f00ec38f63e8 100644
--- a/pkgs/by-name/wb/wbg/package.nix
+++ b/pkgs/by-name/wb/wbg/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   meson,
   ninja,
@@ -24,8 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "wbg";
   version = "1.3.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "wbg";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/wl/wlock/package.nix b/pkgs/by-name/wl/wlock/package.nix
index d6273ae934cf..2b1617bc8192 100644
--- a/pkgs/by-name/wl/wlock/package.nix
+++ b/pkgs/by-name/wl/wlock/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   wayland-scanner,
   wayland,
@@ -16,8 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "wlock";
   version = "1.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "sewn";
     repo = "wlock";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/wm/wmenu/package.nix b/pkgs/by-name/wm/wmenu/package.nix
index 3ae64c334677..0c426b0b155c 100644
--- a/pkgs/by-name/wm/wmenu/package.nix
+++ b/pkgs/by-name/wm/wmenu/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   meson,
   ninja,
@@ -20,8 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "adnano";
     repo = "wmenu";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/wo/woodpecker-pipeline-transform/package.nix b/pkgs/by-name/wo/woodpecker-pipeline-transform/package.nix
index 9df34f995c53..f9224f901694 100644
--- a/pkgs/by-name/wo/woodpecker-pipeline-transform/package.nix
+++ b/pkgs/by-name/wo/woodpecker-pipeline-transform/package.nix
@@ -1,14 +1,13 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 buildGoModule rec {
   pname = "woodpecker-pipeline-transform";
   version = "0.2.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "lafriks";
     repo = "woodpecker-pipeline-transform";
     rev = "v${version}";
diff --git a/pkgs/by-name/wo/wownero/package.nix b/pkgs/by-name/wo/wownero/package.nix
index 47664be5cfcc..325a794cfe0e 100644
--- a/pkgs/by-name/wo/wownero/package.nix
+++ b/pkgs/by-name/wo/wownero/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchFromGitea,
+  fetchFromCodeberg,
   fetchpatch,
   cmake,
   python3,
@@ -29,8 +29,7 @@ let
     rev = "633500ad8c8759995049ccd022107d1fa8a1bbc9";
     hash = "sha256-26UmESotSWnQ21VbAYEappLpkEMyl0jiuCaezRYd/sE=";
   };
-  randomwow = fetchFromGitea {
-    domain = "codeberg.org";
+  randomwow = fetchFromCodeberg {
     owner = "wownero";
     repo = "RandomWOW";
     rev = "27b099b6dd6fef6e17f58c6dfe00009e9c5df587";
@@ -41,8 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "wownero";
   version = "0.11.3.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "wownero";
     repo = "wownero";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/wx/wxc/package.nix b/pkgs/by-name/wx/wxc/package.nix
index 7fd72baa53b0..9628cc8ed501 100644
--- a/pkgs/by-name/wx/wxc/package.nix
+++ b/pkgs/by-name/wx/wxc/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
   libGL,
   wxGTK32,
@@ -11,8 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "wxc";
   version = "1.0.0.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "wxHaskell";
     repo = "wxHaskell";
     rev = "wxc-${finalAttrs.version}";
diff --git a/pkgs/by-name/x1/x11basic/package.nix b/pkgs/by-name/x1/x11basic/package.nix
index a0756b46a437..5a9f4acfb32a 100644
--- a/pkgs/by-name/x1/x11basic/package.nix
+++ b/pkgs/by-name/x1/x11basic/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoreconfHook,
   fig2dev,
   readline,
@@ -14,8 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "x11basic";
   version = "1.28-65";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "kollo";
     repo = "X11Basic";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index a1449a8f6d47..b67513d0cc9e 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   arcan,
   audit,
   dbus,
@@ -44,8 +44,7 @@ stdenv.mkDerivation (finalPackages: rec {
   pname = "xarcan";
   version = "0.7.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "letoram";
     repo = "xarcan";
     tag = version;
diff --git a/pkgs/by-name/xc/xcalib/package.nix b/pkgs/by-name/xc/xcalib/package.nix
index 0ad51f9ee12f..196a54bcc1d6 100644
--- a/pkgs/by-name/xc/xcalib/package.nix
+++ b/pkgs/by-name/xc/xcalib/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
   ninja,
   libX11,
@@ -15,8 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xcalib";
   version = "0.11";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "OpenICC";
     repo = "xcalib";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/xd/xdg-terminal-exec-mkhl/package.nix b/pkgs/by-name/xd/xdg-terminal-exec-mkhl/package.nix
index 1a31fd7b524c..f0c1c5b31db6 100644
--- a/pkgs/by-name/xd/xdg-terminal-exec-mkhl/package.nix
+++ b/pkgs/by-name/xd/xdg-terminal-exec-mkhl/package.nix
@@ -1,14 +1,13 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "xdg-terminal-exec-mkhl";
   version = "0.2.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "mkhl";
     repo = "xdg-terminal-exec";
     rev = "v${version}";
diff --git a/pkgs/by-name/xm/xmppc/package.nix b/pkgs/by-name/xm/xmppc/package.nix
index 95ec0f3e21fe..5778b311e236 100644
--- a/pkgs/by-name/xm/xmppc/package.nix
+++ b/pkgs/by-name/xm/xmppc/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoconf-archive,
   autoreconfHook,
   pkg-config,
@@ -14,8 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xmppc";
   version = "0.1.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Anoxinon_e.V.";
     repo = "xmppc";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
index 863e2e579853..7c488702a22b 100644
--- a/pkgs/by-name/xr/xrsh/package.nix
+++ b/pkgs/by-name/xr/xrsh/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   makeWrapper,
   unstableGitUpdater,
   writeShellApplication,
@@ -12,9 +12,8 @@ stdenv.mkDerivation {
   pname = "xrsh";
   version = "0-unstable-2025-05-23";
 
-  src = fetchFromGitea {
+  src = fetchFromCodeberg {
     fetchSubmodules = true;
-    domain = "codeberg.org";
     owner = "xrsh";
     repo = "xrsh";
     rev = "ab5efe4a337459886394b9c13550a543c4c4ae25";
diff --git a/pkgs/by-name/ya/yambar/package.nix b/pkgs/by-name/ya/yambar/package.nix
index f25a80b9205d..aba3516e2259 100644
--- a/pkgs/by-name/ya/yambar/package.nix
+++ b/pkgs/by-name/ya/yambar/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   alsa-lib,
   bison,
   fcft,
@@ -34,8 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "yambar";
   version = "1.11.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "yambar";
     rev = finalAttrs.version;
diff --git a/pkgs/by-name/zi/zig-shell-completions/package.nix b/pkgs/by-name/zi/zig-shell-completions/package.nix
index 08a21f7bd948..334532de5ae5 100644
--- a/pkgs/by-name/zi/zig-shell-completions/package.nix
+++ b/pkgs/by-name/zi/zig-shell-completions/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
   unstableGitUpdater,
 }:
@@ -10,8 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "zig-shell-completions";
   version = "0-unstable-2025-11-25";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "ziglang";
     repo = "shell-completions";
     rev = "c2983a75dcbcaf3a1df74ab563a9bd3c8e7f448e";
diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index 98a331a32fbd..3a64173a8521 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
   llvmPackages,
   xcbuild,
@@ -22,8 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "zig";
   inherit version;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "ziglang";
     repo = "zig";
     rev = finalAttrs.version;
diff --git a/pkgs/development/hare-third-party/hare-toml/default.nix b/pkgs/development/hare-third-party/hare-toml/default.nix
index 0002db4c2fc2..2194b6595c9b 100644
--- a/pkgs/development/hare-third-party/hare-toml/default.nix
+++ b/pkgs/development/hare-third-party/hare-toml/default.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitea,
+  fetchFromCodeberg,
   fetchpatch,
   hareHook,
   lib,
@@ -11,8 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hare-toml";
   version = "0.1.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "lunacb";
     repo = "hare-toml";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/development/misc/haskell/changelog-d/default.nix b/pkgs/development/misc/haskell/changelog-d/default.nix
index 06a5e7960980..c13a69bcdb19 100644
--- a/pkgs/development/misc/haskell/changelog-d/default.nix
+++ b/pkgs/development/misc/haskell/changelog-d/default.nix
@@ -6,7 +6,7 @@
   Cabal-syntax,
   containers,
   directory,
-  fetchFromGitea,
+  fetchFromCodeberg,
   filepath,
   generic-lens-lite,
   lib,
@@ -20,8 +20,7 @@
 mkDerivation rec {
   pname = "changelog-d";
   version = "1.0.2";
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "fgaz";
     repo = "changelog-d";
     rev = "v${version}";
diff --git a/pkgs/development/python-modules/aiobtclientapi/default.nix b/pkgs/development/python-modules/aiobtclientapi/default.nix
index 0bd027871905..68b95bd79d98 100644
--- a/pkgs/development/python-modules/aiobtclientapi/default.nix
+++ b/pkgs/development/python-modules/aiobtclientapi/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   aiobtclientrpc,
   async-timeout,
   httpx,
@@ -17,8 +17,7 @@ buildPythonPackage (finalAttrs: {
   version = "1.1.4";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "plotski";
     repo = "aiobtclientapi";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/development/python-modules/aiobtclientrpc/default.nix b/pkgs/development/python-modules/aiobtclientrpc/default.nix
index b206e8912923..c0fcd7472142 100644
--- a/pkgs/development/python-modules/aiobtclientrpc/default.nix
+++ b/pkgs/development/python-modules/aiobtclientrpc/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   async-timeout,
   httpx,
   httpx-socks,
@@ -20,8 +20,7 @@ buildPythonPackage (finalAttrs: {
   version = "5.0.1";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "plotski";
     repo = "aiobtclientrpc";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/development/python-modules/aioxmpp/default.nix b/pkgs/development/python-modules/aioxmpp/default.nix
index b1c5ae9e8d3a..1e0184d6a365 100644
--- a/pkgs/development/python-modules/aioxmpp/default.nix
+++ b/pkgs/development/python-modules/aioxmpp/default.nix
@@ -5,7 +5,7 @@
   babel,
   buildPythonPackage,
   dnspython,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lxml,
   multidict,
   pyasn1-modules,
@@ -24,8 +24,7 @@ buildPythonPackage rec {
   version = "0.13.3";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "jssfr";
     repo = "aioxmpp";
     tag = "v${version}";
diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
index baf60a69af7c..59c5afddccf3 100644
--- a/pkgs/development/python-modules/clickclick/default.nix
+++ b/pkgs/development/python-modules/clickclick/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   click,
-  fetchFromGitea,
+  fetchFromCodeberg,
   flake8,
   pytest-cov-stub,
   pytestCheckHook,
@@ -16,8 +16,7 @@ buildPythonPackage rec {
   version = "20.10.2";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "hjacobs";
     repo = "python-clickclick";
     rev = version;
diff --git a/pkgs/development/python-modules/countryguess/default.nix b/pkgs/development/python-modules/countryguess/default.nix
index 21df86b448a9..2f6d64371d7d 100644
--- a/pkgs/development/python-modules/countryguess/default.nix
+++ b/pkgs/development/python-modules/countryguess/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pytest-mock,
   pytestCheckHook,
   setuptools,
@@ -12,8 +12,7 @@ buildPythonPackage (finalAttrs: {
   version = "0.4.9";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "plotski";
     repo = "countryguess";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/development/python-modules/desktop-entry-lib/default.nix b/pkgs/development/python-modules/desktop-entry-lib/default.nix
index d02e65868763..17f3a3cae32a 100644
--- a/pkgs/development/python-modules/desktop-entry-lib/default.nix
+++ b/pkgs/development/python-modules/desktop-entry-lib/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   pytestCheckHook,
-  fetchFromGitea,
+  fetchFromCodeberg,
   setuptools,
 }:
 
@@ -12,8 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   # We could use fetchPypi, but then the tests won't run
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "JakobDev";
     repo = "desktop-entry-lib";
     rev = version;
diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index ac796630d53c..033982391633 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   python,
 
   # build-system
@@ -44,8 +44,7 @@ buildPythonPackage rec {
   version = "65.14.0";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "allauth";
     repo = "django-allauth";
     tag = version;
diff --git a/pkgs/development/python-modules/eheimdigital/default.nix b/pkgs/development/python-modules/eheimdigital/default.nix
index 87e7eae541b0..95d038fc66ba 100644
--- a/pkgs/development/python-modules/eheimdigital/default.nix
+++ b/pkgs/development/python-modules/eheimdigital/default.nix
@@ -1,7 +1,7 @@
 {
   aiohttp,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   hatchling,
   lib,
   yarl,
@@ -12,8 +12,7 @@ buildPythonPackage rec {
   version = "1.5.0";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "autinerd";
     repo = "eheimdigital";
     tag = version;
diff --git a/pkgs/development/python-modules/fortune/default.nix b/pkgs/development/python-modules/fortune/default.nix
index 10f858de1330..f0976920e138 100644
--- a/pkgs/development/python-modules/fortune/default.nix
+++ b/pkgs/development/python-modules/fortune/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   setuptools,
 }:
 let
@@ -12,8 +12,7 @@ buildPythonPackage {
   inherit version;
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "jamesansley";
     repo = "fortune";
     tag = "v${version}";
diff --git a/pkgs/development/python-modules/highctidh/default.nix b/pkgs/development/python-modules/highctidh/default.nix
index e93de00b4c3a..4763e41f3cb2 100644
--- a/pkgs/development/python-modules/highctidh/default.nix
+++ b/pkgs/development/python-modules/highctidh/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   setuptools,
   pytestCheckHook,
-  fetchFromGitea,
+  fetchFromCodeberg,
   gitUpdater,
 }:
 buildPythonPackage rec {
@@ -11,8 +11,7 @@ buildPythonPackage rec {
   version = "1.0.2025051200";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "vula";
     repo = "highctidh";
     tag = "v${version}";
diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
index e844b2367110..163da02a4022 100644
--- a/pkgs/development/python-modules/inflate64/default.nix
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
   setuptools,
   setuptools-scm,
@@ -13,8 +13,7 @@ buildPythonPackage rec {
   version = "1.0.2";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "miurahr";
     repo = "inflate64";
     tag = "v${version}";
diff --git a/pkgs/development/python-modules/liberty-parser/default.nix b/pkgs/development/python-modules/liberty-parser/default.nix
index 84e60242771f..e3e330253759 100644
--- a/pkgs/development/python-modules/liberty-parser/default.nix
+++ b/pkgs/development/python-modules/liberty-parser/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   setuptools,
   lark,
   numpy,
@@ -14,8 +14,7 @@ buildPythonPackage rec {
   version = "0.0.29";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "tok";
     repo = "liberty-parser";
     tag = version;
diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
index 5ae5bacb33f4..9609a11567de 100644
--- a/pkgs/development/python-modules/multivolumefile/default.nix
+++ b/pkgs/development/python-modules/multivolumefile/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   setuptools,
   setuptools-scm,
   hypothesis,
@@ -14,8 +14,7 @@ buildPythonPackage rec {
   version = "0.2.3";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "miurahr";
     repo = "multivolume";
     tag = "v${version}";
diff --git a/pkgs/development/python-modules/psnawp/default.nix b/pkgs/development/python-modules/psnawp/default.nix
index d40c39ee4cc2..253641d2634d 100644
--- a/pkgs/development/python-modules/psnawp/default.nix
+++ b/pkgs/development/python-modules/psnawp/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
   poetry-core,
   pycountry,
@@ -14,8 +14,7 @@ buildPythonPackage rec {
   version = "3.0.1";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "YoshikageKira";
     repo = "psnawp";
     tag = "v${version}";
diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
index c82a9bff2a95..6de3621a9b70 100644
--- a/pkgs/development/python-modules/pybcj/default.nix
+++ b/pkgs/development/python-modules/pybcj/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   setuptools,
   setuptools-scm,
   hypothesis,
@@ -13,8 +13,7 @@ buildPythonPackage rec {
   version = "1.0.3";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "miurahr";
     repo = "pybcj";
     tag = "v${version}";
diff --git a/pkgs/development/python-modules/pydle/default.nix b/pkgs/development/python-modules/pydle/default.nix
index 50597296374f..da06f1deb953 100644
--- a/pkgs/development/python-modules/pydle/default.nix
+++ b/pkgs/development/python-modules/pydle/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
   nix-update-script,
   poetry-core,
@@ -13,8 +13,7 @@ buildPythonPackage rec {
   pname = "pydle";
   version = "1.1.0";
   pyproject = true;
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "shiz";
     repo = "pydle";
     tag = "v${version}";
diff --git a/pkgs/development/python-modules/pyimgbox/default.nix b/pkgs/development/python-modules/pyimgbox/default.nix
index 225ed464998d..1dca15949264 100644
--- a/pkgs/development/python-modules/pyimgbox/default.nix
+++ b/pkgs/development/python-modules/pyimgbox/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   beautifulsoup4,
   httpx,
   pytest-asyncio,
@@ -16,8 +16,7 @@ buildPythonPackage (finalAttrs: {
   version = "1.0.7";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "plotski";
     repo = "pyimgbox";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/development/python-modules/pykakasi/default.nix b/pkgs/development/python-modules/pykakasi/default.nix
index cbb3d467ec26..d76f1326eecb 100644
--- a/pkgs/development/python-modules/pykakasi/default.nix
+++ b/pkgs/development/python-modules/pykakasi/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   deprecated,
-  fetchFromGitea,
+  fetchFromCodeberg,
   jaconv,
   py-cpuinfo,
   pytest-benchmark,
@@ -15,8 +15,7 @@ buildPythonPackage rec {
   version = "2.3.0";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "miurahr";
     repo = "pykakasi";
     tag = "v${version}";
diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
index ba57dd3faa0d..477e27afa854 100644
--- a/pkgs/development/python-modules/pyppmd/default.nix
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   setuptools,
   setuptools-scm,
   hypothesis,
@@ -15,8 +15,7 @@ buildPythonPackage rec {
   version = "1.1.1";
   pyproject = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "miurahr";
     repo = "pyppmd";
     tag = "v${version}";
diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
index 8b05e374a0ea..3de2916e8017 100644
--- a/pkgs/kde/third-party/krohnkite/default.nix
+++ b/pkgs/kde/third-party/krohnkite/default.nix
@@ -2,7 +2,7 @@
   lib,
   nix-update-script,
   buildNpmPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nodejs_22,
   kwin,
   kpackage,
@@ -12,8 +12,7 @@ buildNpmPackage (finalAttrs: {
   pname = "krohnkite";
   version = "0.9.9.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "anametologin";
     repo = "Krohnkite";
     rev = finalAttrs.version;
diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
index c087b0c55382..6d18f4cf89e2 100644
--- a/pkgs/os-specific/linux/shufflecake/default.nix
+++ b/pkgs/os-specific/linux/shufflecake/default.nix
@@ -3,7 +3,7 @@
   kernel,
   kernelModuleMakeFlags,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   libgcrypt,
   lvm2,
 }:
@@ -11,8 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   name = "shufflecake";
   version = "0.5.5";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "shufflecake";
     repo = "shufflecake-c";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/servers/home-assistant/custom-components/gpio/package.nix b/pkgs/servers/home-assistant/custom-components/gpio/package.nix
index 9ace56873262..9c53c94e7ee8 100644
--- a/pkgs/servers/home-assistant/custom-components/gpio/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/gpio/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildHomeAssistantComponent,
-  fetchFromGitea,
+  fetchFromCodeberg,
   libgpiod,
 }:
 
@@ -10,8 +10,7 @@ buildHomeAssistantComponent rec {
   domain = "gpio";
   version = "0.0.4";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "raboof";
     repo = "ha-gpio";
     rev = "v${version}";
diff --git a/pkgs/tools/networking/knock/package.nix b/pkgs/tools/networking/knock/package.nix
index 26fc0dbcee8c..2ac33f93294f 100644
--- a/pkgs/tools/networking/knock/package.nix
+++ b/pkgs/tools/networking/knock/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitea,
+  fetchFromCodeberg,
   installShellFiles,
 }:
 
@@ -9,8 +9,7 @@ buildGoModule rec {
   pname = "knock";
   version = "0.0.2";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "nat-418";
     repo = "knock";
     rev = "v${version}";
