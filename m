From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: reduce maintenance by globin
Date: Sun, 07 Dec 2025 11:39:22 +0000
Message-ID: <468656.patch.e57c6f852e2e@nixpkgs.nixlore.dev>
In-Reply-To: <468656@nixpkgs.nixlore.dev>
References: <468656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468656/commits/e57c6f852e2e44a91d9e026b33807a0b2c0a9556
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                            | 12 ++++++------
 maintainers/team-list.nix                            |  1 -
 nixos/tests/docker-registry.nix                      |  1 -
 nixos/tests/gitlab.nix                               |  1 -
 nixos/tests/roundcube.nix                            |  4 ++--
 pkgs/applications/misc/zathura/core/default.nix      |  2 +-
 pkgs/applications/misc/zathura/default.nix           |  4 +---
 pkgs/applications/misc/zathura/wrapper.nix           |  1 -
 pkgs/applications/version-management/git/default.nix |  1 -
 pkgs/applications/video/mpv/default.nix              |  1 -
 pkgs/by-name/bo/borgbackup/package.nix               |  1 -
 pkgs/by-name/ch/checksec/package.nix                 |  1 -
 pkgs/by-name/cl/clamav/package.nix                   |  1 -
 pkgs/by-name/cl/claws-mail/package.nix               |  1 -
 pkgs/by-name/dm/dmenu/package.nix                    |  1 -
 pkgs/by-name/dn/dnsmasq/package.nix                  |  1 -
 pkgs/by-name/do/dovecot/package.nix                  |  1 -
 pkgs/by-name/do/dovecot_pigeonhole/package.nix       |  2 +-
 pkgs/by-name/fd/fd/package.nix                       |  1 -
 pkgs/by-name/fe/feh/package.nix                      |  1 -
 pkgs/by-name/hu/hub/package.nix                      |  2 +-
 pkgs/by-name/i3/i3status-rust/package.nix            |  1 -
 pkgs/by-name/ip/iproute2/package.nix                 |  1 -
 pkgs/by-name/li/libvirt/package.nix                  |  1 -
 pkgs/by-name/op/opsdroid/package.nix                 |  4 +---
 pkgs/by-name/po/postfix/package.nix                  |  1 -
 pkgs/by-name/re/redis/package.nix                    |  4 +---
 pkgs/by-name/rs/rspamd/package.nix                   |  1 -
 pkgs/by-name/vi/virt-manager/package.nix             |  1 -
 pkgs/by-name/wi/wireguard-tools/package.nix          |  1 -
 pkgs/development/libraries/avahi/default.nix         |  1 -
 pkgs/development/python-modules/delorean/default.nix |  2 +-
 .../python-modules/get-video-properties/default.nix  |  2 +-
 .../python-modules/ibm-cloud-sdk-core/default.nix    |  3 +--
 .../python-modules/ibm-watson/default.nix            |  2 +-
 .../python-modules/mattermostdriver/default.nix      |  2 +-
 pkgs/development/python-modules/mockupdb/default.nix |  2 +-
 pkgs/development/python-modules/motor/default.nix    |  2 +-
 pkgs/development/python-modules/nbformat/default.nix |  2 +-
 .../opsdroid-get-image-size/default.nix              |  2 +-
 .../development/python-modules/puremagic/default.nix |  2 +-
 pkgs/development/python-modules/pycron/default.nix   |  2 +-
 .../development/python-modules/udatetime/default.nix |  2 +-
 pkgs/development/python-modules/watchgod/default.nix |  2 +-
 pkgs/servers/roundcube/default.nix                   |  1 -
 pkgs/servers/sql/mariadb/connector-c/default.nix     |  2 +-
 pkgs/tools/security/sslscan/default.nix              |  1 -
 47 files changed, 28 insertions(+), 60 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 51888466bd1a..10d5c5091bf6 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -382,12 +382,12 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/applications/editors/vscode/extensions
 
 # PHP interpreter, packages, extensions, tests and documentation
-/doc/languages-frameworks/php.section.md          @aanderse @globin @ma27 @talyz
-/nixos/tests/php                                  @aanderse @globin @ma27 @talyz
-/pkgs/build-support/php/build-pecl.nix            @aanderse @globin @ma27 @talyz
-/pkgs/development/interpreters/php       @jtojnar @aanderse @globin @ma27 @talyz
-/pkgs/development/php-packages                    @aanderse @globin @ma27 @talyz
-/pkgs/top-level/php-packages.nix         @jtojnar @aanderse @globin @ma27 @talyz
+/doc/languages-frameworks/php.section.md          @aanderse @ma27 @talyz
+/nixos/tests/php                                  @aanderse @ma27 @talyz
+/pkgs/build-support/php/build-pecl.nix            @aanderse @ma27 @talyz
+/pkgs/development/interpreters/php       @jtojnar @aanderse @ma27 @talyz
+/pkgs/development/php-packages                    @aanderse @ma27 @talyz
+/pkgs/top-level/php-packages.nix         @jtojnar @aanderse @ma27 @talyz
 
 # Docker tools
 /pkgs/build-support/docker                       @roberth @jhol
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1766ae022e3a..47cf18b8281d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -396,7 +396,6 @@ with lib.maintainers;
 
   gitlab = {
     members = [
-      globin
       krav
       leona
       talyz
diff --git a/nixos/tests/docker-registry.nix b/nixos/tests/docker-registry.nix
index 73658b67fb13..d30c48132d89 100644
--- a/nixos/tests/docker-registry.nix
+++ b/nixos/tests/docker-registry.nix
@@ -4,7 +4,6 @@
   name = "docker-registry";
   meta = with pkgs.lib.maintainers; {
     maintainers = [
-      globin
       ironpinguin
       cafkafk
     ];
diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index ce2edac32386..1a9c1605ec43 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -30,7 +30,6 @@ in
 {
   name = "gitlab";
   meta.maintainers = with lib.maintainers; [
-    globin
     yayayayaka
   ];
 
diff --git a/nixos/tests/roundcube.nix b/nixos/tests/roundcube.nix
index 0010d3141e33..fd9c72915943 100644
--- a/nixos/tests/roundcube.nix
+++ b/nixos/tests/roundcube.nix
@@ -1,8 +1,8 @@
 { pkgs, ... }:
 {
   name = "roundcube";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ globin ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes = {
diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 8ff6cef784f7..84fe0843fab4 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -107,6 +107,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Core component for zathura PDF viewer";
     license = lib.licenses.zlib;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ globin ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/applications/misc/zathura/default.nix b/pkgs/applications/misc/zathura/default.nix
index 9290e079d480..1ca50b639bcc 100644
--- a/pkgs/applications/misc/zathura/default.nix
+++ b/pkgs/applications/misc/zathura/default.nix
@@ -1,7 +1,5 @@
 {
-  config,
   lib,
-  stdenv,
   newScope,
   useMupdf ? true,
 }:
@@ -9,7 +7,7 @@
 lib.makeScope newScope (
   self:
   let
-    callPackage = self.callPackage;
+    inherit (self) callPackage;
   in
   {
     inherit useMupdf;
diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
index 6f5d5bcee4e1..326b0c3fb2ee 100644
--- a/pkgs/applications/misc/zathura/wrapper.nix
+++ b/pkgs/applications/misc/zathura/wrapper.nix
@@ -68,7 +68,6 @@ symlinkJoin {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       smironov
-      globin
       TethysSvensson
     ];
     mainProgram = "zathura";
diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 5ca46db3dcf9..df59adec8f1e 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -561,7 +561,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       wmertens
-      globin
       kashw2
       me-and
       philiptaron
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 8b95f6171a23..f2e1aa9663fe 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -347,7 +347,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "mpv";
     maintainers = with lib.maintainers; [
       fpletz
-      globin
       SchweGELBin
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
index 035a28d2f0c6..d64d4f105631 100644
--- a/pkgs/by-name/bo/borgbackup/package.nix
+++ b/pkgs/by-name/bo/borgbackup/package.nix
@@ -161,7 +161,6 @@ python.pkgs.buildPythonApplication rec {
     mainProgram = "borg";
     maintainers = with maintainers; [
       dotlambda
-      globin
     ];
   };
 }
diff --git a/pkgs/by-name/ch/checksec/package.nix b/pkgs/by-name/ch/checksec/package.nix
index 620b6beeaf81..970b3332da07 100644
--- a/pkgs/by-name/ch/checksec/package.nix
+++ b/pkgs/by-name/ch/checksec/package.nix
@@ -43,7 +43,6 @@ buildGoModule rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [
       thoughtpolice
-      globin
       sdht0
     ];
   };
diff --git a/pkgs/by-name/cl/clamav/package.nix b/pkgs/by-name/cl/clamav/package.nix
index 92ff9ed70751..faf7535349d5 100644
--- a/pkgs/by-name/cl/clamav/package.nix
+++ b/pkgs/by-name/cl/clamav/package.nix
@@ -84,7 +84,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       robberer
       qknight
-      globin
     ];
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index 26025531421f..35df49ae809c 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -351,7 +351,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [
       fpletz
-      globin
       oxzi
       ajs124
     ];
diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index 33372ba1a093..bfcd38cc704a 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       pSub
-      globin
       qusic
       _0david0mp
     ];
diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
index 6a05a0b02e3e..ebd5c952ec6d 100644
--- a/pkgs/by-name/dn/dnsmasq/package.nix
+++ b/pkgs/by-name/dn/dnsmasq/package.nix
@@ -117,7 +117,6 @@ stdenv.mkDerivation rec {
     platforms = with platforms; linux ++ darwin;
     maintainers = with maintainers; [
       fpletz
-      globin
     ];
   };
 }
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index 5dd75ba1b615..b505121fd110 100644
--- a/pkgs/by-name/do/dovecot/package.nix
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -193,7 +193,6 @@ stdenv.mkDerivation rec {
     mainProgram = "dovecot";
     maintainers = with maintainers; [
       fpletz
-      globin
     ];
     teams = [ lib.teams.helsinki-systems ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/package.nix b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
index 7880e5475ca2..58d390469f91 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/package.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     homepage = "https://pigeonhole.dovecot.org/";
     description = "Sieve plugin for the Dovecot IMAP server";
     license = licenses.lgpl21Only;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
     teams = [ teams.helsinki-systems ];
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/fd/fd/package.nix b/pkgs/by-name/fd/fd/package.nix
index edd5776f60c9..f51d7cdcfff9 100644
--- a/pkgs/by-name/fd/fd/package.nix
+++ b/pkgs/by-name/fd/fd/package.nix
@@ -64,7 +64,6 @@ rustPlatform.buildRustPackage rec {
     ];
     maintainers = with lib.maintainers; [
       dywedir
-      globin
       ma27
       zowoq
       matthiasbeyer
diff --git a/pkgs/by-name/fe/feh/package.nix b/pkgs/by-name/fe/feh/package.nix
index 99ef211419ea..2777de880602 100644
--- a/pkgs/by-name/fe/feh/package.nix
+++ b/pkgs/by-name/fe/feh/package.nix
@@ -73,7 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit-feh;
     maintainers = with maintainers; [
       gepbird
-      globin
     ];
     platforms = platforms.unix;
     mainProgram = "feh";
diff --git a/pkgs/by-name/hu/hub/package.nix b/pkgs/by-name/hu/hub/package.nix
index 5dbfba555ffb..f56a610e5635 100644
--- a/pkgs/by-name/hu/hub/package.nix
+++ b/pkgs/by-name/hu/hub/package.nix
@@ -77,6 +77,6 @@ buildGoModule rec {
     description = "Command-line wrapper for git that makes you better at GitHub";
     homepage = "https://hub.github.com/";
     license = licenses.mit;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/i3/i3status-rust/package.nix b/pkgs/by-name/i3/i3status-rust/package.nix
index 0e36d6600a36..345fd4c22b9e 100644
--- a/pkgs/by-name/i3/i3status-rust/package.nix
+++ b/pkgs/by-name/i3/i3status-rust/package.nix
@@ -93,7 +93,6 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "i3status-rs";
     maintainers = with maintainers; [
       backuitist
-      globin
     ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index fd2e5d893031..e1403cf6d4bf 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -111,7 +111,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [
       fpletz
-      globin
     ];
   };
 }
diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 5b19ab79011e..4db2a2fb9988 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -412,7 +412,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       fpletz
-      globin
       lovesegfault
     ];
   };
diff --git a/pkgs/by-name/op/opsdroid/package.nix b/pkgs/by-name/op/opsdroid/package.nix
index f313846b1bba..fe558b2531fc 100644
--- a/pkgs/by-name/op/opsdroid/package.nix
+++ b/pkgs/by-name/op/opsdroid/package.nix
@@ -68,9 +68,7 @@ python3Packages.buildPythonPackage rec {
     homepage = "https://opsdroid.dev";
     changelog = "https://github.com/opsdroid/opsdroid/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      globin
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "opsdroid";
   };
diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
index 08a0f53ed9e2..4ffc814fdc07 100644
--- a/pkgs/by-name/po/postfix/package.nix
+++ b/pkgs/by-name/po/postfix/package.nix
@@ -199,7 +199,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      globin
       dotlambda
       lewo
     ];
diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index b445c08bb5aa..eaeaf48be7da 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -128,9 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.all;
     changelog = "https://github.com/redis/redis/releases/tag/${finalAttrs.version}";
-    maintainers = with lib.maintainers; [
-      globin
-    ];
+    maintainers = [ ];
     mainProgram = "redis-cli";
   };
 })
diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 86ebff4bccfd..98d94aabdf7e 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       avnik
       fpletz
-      globin
       lewo
     ];
     platforms = with platforms; linux;
diff --git a/pkgs/by-name/vi/virt-manager/package.nix b/pkgs/by-name/vi/virt-manager/package.nix
index b4a7ae7f8758..6ea45f71cac9 100644
--- a/pkgs/by-name/vi/virt-manager/package.nix
+++ b/pkgs/by-name/vi/virt-manager/package.nix
@@ -108,7 +108,6 @@ stdenv.mkDerivation rec {
     mainProgram = "virt-manager";
     maintainers = with maintainers; [
       fpletz
-      globin
     ];
   };
 }
diff --git a/pkgs/by-name/wi/wireguard-tools/package.nix b/pkgs/by-name/wi/wireguard-tools/package.nix
index a2e7631d2019..6364c202dec6 100644
--- a/pkgs/by-name/wi/wireguard-tools/package.nix
+++ b/pkgs/by-name/wi/wireguard-tools/package.nix
@@ -89,7 +89,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [
       zx2c4
-      globin
       ma27
     ];
     mainProgram = "wg";
diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
index 9ec7c9c82686..84a9ce8557be 100644
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -234,7 +234,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [
       lovek323
-      globin
     ];
 
     longDescription = ''
diff --git a/pkgs/development/python-modules/delorean/default.nix b/pkgs/development/python-modules/delorean/default.nix
index f056cde2a6e8..62f89be90f63 100644
--- a/pkgs/development/python-modules/delorean/default.nix
+++ b/pkgs/development/python-modules/delorean/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     description = "Delorean: Time Travel Made Easy";
     homepage = "https://github.com/myusuf3/delorean";
     license = licenses.mit;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/get-video-properties/default.nix b/pkgs/development/python-modules/get-video-properties/default.nix
index a12dd528531e..c6866c361872 100644
--- a/pkgs/development/python-modules/get-video-properties/default.nix
+++ b/pkgs/development/python-modules/get-video-properties/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage {
     description = "Get video properties";
     homepage = "https://github.com/mvasilkov/python-get-video-properties";
     license = licenses.mit;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix b/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
index 5f79a568bf34..f58fa2958a03 100644
--- a/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
+++ b/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
@@ -5,7 +5,6 @@
   pyjwt,
   pytestCheckHook,
   python-dateutil,
-  pythonAtLeast,
   pythonOlder,
   requests,
   responses,
@@ -68,6 +67,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/IBM/python-sdk-core";
     changelog = "https://github.com/IBM/python-sdk-core/blob/${src.tag}/CHANGELOG.md";
     license = licenses.asl20;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ibm-watson/default.nix b/pkgs/development/python-modules/ibm-watson/default.nix
index 2727df3995fb..8af57edb8956 100644
--- a/pkgs/development/python-modules/ibm-watson/default.nix
+++ b/pkgs/development/python-modules/ibm-watson/default.nix
@@ -57,6 +57,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/watson-developer-cloud/python-sdk";
     changelog = "https://github.com/watson-developer-cloud/python-sdk/blob/${src.tag}/CHANGELOG.md";
     license = licenses.asl20;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mattermostdriver/default.nix b/pkgs/development/python-modules/mattermostdriver/default.nix
index fdf9e52963f4..ce139015640d 100644
--- a/pkgs/development/python-modules/mattermostdriver/default.nix
+++ b/pkgs/development/python-modules/mattermostdriver/default.nix
@@ -33,6 +33,6 @@ buildPythonPackage rec {
     description = "Python Mattermost Driver";
     homepage = "https://github.com/Vaelor/python-mattermost-driver";
     license = licenses.mit;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mockupdb/default.nix b/pkgs/development/python-modules/mockupdb/default.nix
index 47ba794d0a0b..69d9aa2ea3ad 100644
--- a/pkgs/development/python-modules/mockupdb/default.nix
+++ b/pkgs/development/python-modules/mockupdb/default.nix
@@ -40,6 +40,6 @@ buildPythonPackage rec {
     description = "Simulate a MongoDB server";
     license = licenses.asl20;
     homepage = "https://github.com/ajdavis/mongo-mockup-db";
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/motor/default.nix b/pkgs/development/python-modules/motor/default.nix
index d62180f93e19..8769c75114d2 100644
--- a/pkgs/development/python-modules/motor/default.nix
+++ b/pkgs/development/python-modules/motor/default.nix
@@ -41,6 +41,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     homepage = "https://github.com/mongodb/motor";
     changelog = "https://github.com/mongodb/motor/releases/tag/${src.tag}";
-    maintainers = with lib.maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nbformat/default.nix b/pkgs/development/python-modules/nbformat/default.nix
index 2274c41496dd..838d05659fa0 100644
--- a/pkgs/development/python-modules/nbformat/default.nix
+++ b/pkgs/development/python-modules/nbformat/default.nix
@@ -56,6 +56,6 @@ buildPythonPackage rec {
     mainProgram = "jupyter-trust";
     homepage = "https://jupyter.org/";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/opsdroid-get-image-size/default.nix b/pkgs/development/python-modules/opsdroid-get-image-size/default.nix
index e20545e9e51b..55083bdd47e3 100644
--- a/pkgs/development/python-modules/opsdroid-get-image-size/default.nix
+++ b/pkgs/development/python-modules/opsdroid-get-image-size/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/opsdroid/image_size";
     changelog = "https://github.com/opsdroid/image_size/releases/tag/${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
     mainProgram = "get-image-size";
   };
 }
diff --git a/pkgs/development/python-modules/puremagic/default.nix b/pkgs/development/python-modules/puremagic/default.nix
index 51cdabd8e0d6..97b6561f8e88 100644
--- a/pkgs/development/python-modules/puremagic/default.nix
+++ b/pkgs/development/python-modules/puremagic/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/cdgriffith/puremagic";
     changelog = "https://github.com/cdgriffith/puremagic/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pycron/default.nix b/pkgs/development/python-modules/pycron/default.nix
index a31c54f1758f..aaa931c0a9f9 100644
--- a/pkgs/development/python-modules/pycron/default.nix
+++ b/pkgs/development/python-modules/pycron/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage rec {
     description = "Simple cron-like parser for Python, which determines if current datetime matches conditions";
     license = licenses.mit;
     homepage = "https://github.com/kipe/pycron";
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/udatetime/default.nix b/pkgs/development/python-modules/udatetime/default.nix
index 41b97a811502..5b194c53e4e2 100644
--- a/pkgs/development/python-modules/udatetime/default.nix
+++ b/pkgs/development/python-modules/udatetime/default.nix
@@ -24,6 +24,6 @@ buildPythonPackage rec {
     mainProgram = "bench_udatetime.py";
     homepage = "https://github.com/freach/udatetime";
     license = licenses.asl20;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/watchgod/default.nix b/pkgs/development/python-modules/watchgod/default.nix
index 10b93b346dd1..2545b1605c54 100644
--- a/pkgs/development/python-modules/watchgod/default.nix
+++ b/pkgs/development/python-modules/watchgod/default.nix
@@ -27,6 +27,6 @@ buildPythonPackage rec {
     mainProgram = "watchgod";
     homepage = "https://github.com/samuelcolvin/watchgod";
     license = licenses.mit;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/roundcube/default.nix b/pkgs/servers/roundcube/default.nix
index b10167d270bb..0d77f4d5729f 100644
--- a/pkgs/servers/roundcube/default.nix
+++ b/pkgs/servers/roundcube/default.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation rec {
     description = "Open Source Webmail Software";
     maintainers = with lib.maintainers; [
       vskilet
-      globin
       ma27
     ];
     license = lib.licenses.gpl3;
diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index 969cf26b5b4c..a53dc025b4c1 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation {
     description = "Client library that can be used to connect to MySQL or MariaDB";
     homepage = "https://github.com/mariadb-corporation/mariadb-connector-c";
     license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ globin ];
+    maintainers = [ ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/tools/security/sslscan/default.nix b/pkgs/tools/security/sslscan/default.nix
index b8901d433da5..753fc2233c0c 100644
--- a/pkgs/tools/security/sslscan/default.nix
+++ b/pkgs/tools/security/sslscan/default.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [
       fpletz
-      globin
     ];
   };
 }
