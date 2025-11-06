From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove freezeboy as maintainer from individual packages
Date: Thu, 06 Nov 2025 19:32:06 +0000
Message-ID: <459237.patch.0f383821c5a7@nixpkgs.nixlore.dev>
In-Reply-To: <459237@nixpkgs.nixlore.dev>
References: <459237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459237/commits/0f383821c5a726bf0de386ae96f5768a7775fe73
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/n8n.nix                                          | 5 +----
 nixos/tests/plikd.nix                                        | 4 ++--
 pkgs/build-support/teleport/default.nix                      | 1 -
 pkgs/by-name/ba/barman/package.nix                           | 2 +-
 pkgs/by-name/br/brotli/package.nix                           | 2 +-
 pkgs/by-name/co/colobot/data.nix                             | 2 +-
 pkgs/by-name/co/colobot/package.nix                          | 2 +-
 pkgs/by-name/cz/cz-cli/package.nix                           | 5 +----
 pkgs/by-name/de/demoit/package.nix                           | 2 +-
 pkgs/by-name/gl/glab/package.nix                             | 1 -
 pkgs/by-name/ia/iannix/package.nix                           | 2 +-
 pkgs/by-name/mo/molotov/package.nix                          | 5 +----
 pkgs/by-name/ne/newman/package.nix                           | 2 +-
 pkgs/by-name/sn/snap7/package.nix                            | 2 +-
 pkgs/by-name/tr/trunk/package.nix                            | 5 +----
 pkgs/development/libraries/signond/default.nix               | 2 +-
 pkgs/development/python-modules/arabic-reshaper/default.nix  | 2 +-
 .../development/python-modules/click-help-colors/default.nix | 2 +-
 pkgs/development/python-modules/google-crc32c/default.nix    | 2 +-
 pkgs/development/python-modules/gradient-statsd/default.nix  | 2 +-
 pkgs/development/python-modules/gradient-utils/default.nix   | 2 +-
 pkgs/development/python-modules/hyperopt/default.nix         | 2 +-
 pkgs/development/python-modules/ndjson/default.nix           | 2 +-
 pkgs/development/python-modules/nocasedict/default.nix       | 2 +-
 pkgs/development/python-modules/nocaselist/default.nix       | 2 +-
 pkgs/development/python-modules/pycxx/default.nix            | 2 +-
 pkgs/development/python-modules/python-bidi/default.nix      | 2 +-
 pkgs/development/python-modules/python-snap7/default.nix     | 2 +-
 pkgs/development/python-modules/sockjs/default.nix           | 2 +-
 pkgs/development/python-modules/yamlloader/default.nix       | 5 +----
 pkgs/os-specific/linux/akvcam/default.nix                    | 2 +-
 pkgs/servers/plik/programs.nix                               | 2 +-
 pkgs/servers/web-apps/moodle/default.nix                     | 2 +-
 33 files changed, 32 insertions(+), 49 deletions(-)

diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
index 673e322f786b..a67104170833 100644
--- a/nixos/tests/n8n.nix
+++ b/nixos/tests/n8n.nix
@@ -5,10 +5,7 @@ let
 in
 {
   name = "n8n";
-  meta.maintainers = with lib.maintainers; [
-    freezeboy
-    k900
-  ];
+  meta.maintainers = with lib.maintainers; [ k900 ];
 
   node.pkgsReadOnly = false;
 
diff --git a/nixos/tests/plikd.nix b/nixos/tests/plikd.nix
index b22c26302081..b21ab73f1d16 100644
--- a/nixos/tests/plikd.nix
+++ b/nixos/tests/plikd.nix
@@ -1,8 +1,8 @@
 { lib, ... }:
 {
   name = "plikd";
-  meta = with lib.maintainers; {
-    maintainers = [ freezeboy ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes.machine =
diff --git a/pkgs/build-support/teleport/default.nix b/pkgs/build-support/teleport/default.nix
index 3fc871d31203..a975484b1a73 100644
--- a/pkgs/build-support/teleport/default.nix
+++ b/pkgs/build-support/teleport/default.nix
@@ -202,7 +202,6 @@ buildGoModule (finalAttrs: {
       justinas
       sigma
       tomberek
-      freezeboy
       techknowlogick
       juliusfreudenberger
     ];
diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index 5142a23e4ec3..bfceca8969ca 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -91,7 +91,7 @@ python3Packages.buildPythonApplication rec {
     changelog = "https://github.com/EnterpriseDB/barman/blob/${src.tag}/RELNOTES.md";
     mainProgram = "barman";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ freezeboy ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/br/brotli/package.nix b/pkgs/by-name/br/brotli/package.nix
index 4c681fd2dcc8..80030636ab98 100644
--- a/pkgs/by-name/br/brotli/package.nix
+++ b/pkgs/by-name/br/brotli/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
       https://datatracker.ietf.org/doc/html/rfc7932
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
     pkgConfigModules = [
       "libbrotlidec"
       "libbrotlienc"
diff --git a/pkgs/by-name/co/colobot/data.nix b/pkgs/by-name/co/colobot/data.nix
index 5d0ccf49d219..51f5afedb0f0 100644
--- a/pkgs/by-name/co/colobot/data.nix
+++ b/pkgs/by-name/co/colobot/data.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://colobot.info/";
     description = "Game data for colobot";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ freezeboy ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/colobot/package.nix b/pkgs/by-name/co/colobot/package.nix
index 694df7627516..48614012bea0 100644
--- a/pkgs/by-name/co/colobot/package.nix
+++ b/pkgs/by-name/co/colobot/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://colobot.info/";
     description = "Real-time strategy game with programmable bots";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ freezeboy ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/cz/cz-cli/package.nix b/pkgs/by-name/cz/cz-cli/package.nix
index 30f2b41bbffa..e770612ae945 100644
--- a/pkgs/by-name/cz/cz-cli/package.nix
+++ b/pkgs/by-name/cz/cz-cli/package.nix
@@ -21,10 +21,7 @@ buildNpmPackage rec {
     description = "Commitizen command line utility";
     homepage = "https://commitizen.github.io/cz-cli";
     changelog = "https://github.com/commitizen/cz-cli/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [
-      freezeboy
-      natsukium
-    ];
+    maintainers = with lib.maintainers; [ natsukium ];
     license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/by-name/de/demoit/package.nix b/pkgs/by-name/de/demoit/package.nix
index a67e01f24239..e463b431a993 100644
--- a/pkgs/by-name/de/demoit/package.nix
+++ b/pkgs/by-name/de/demoit/package.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
     description = "Live coding demos without Context Switching";
     homepage = "https://github.com/dgageot/demoit";
     license = licenses.asl20;
-    maintainers = [ maintainers.freezeboy ];
+    maintainers = [ ];
     mainProgram = "demoit";
   };
 }
diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 6eb10676c64d..05699efe7aa9 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -83,7 +83,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://gitlab.com/gitlab-org/cli";
     changelog = "https://gitlab.com/gitlab-org/cli/-/releases/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [
-      freezeboy
       luftmensch-luftmensch
       anthonyroussel
     ];
diff --git a/pkgs/by-name/ia/iannix/package.nix b/pkgs/by-name/ia/iannix/package.nix
index 1ba5fd2405cd..ceab601c015e 100644
--- a/pkgs/by-name/ia/iannix/package.nix
+++ b/pkgs/by-name/ia/iannix/package.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation {
     homepage = "https://www.iannix.org/";
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/mo/molotov/package.nix b/pkgs/by-name/mo/molotov/package.nix
index 2ab6c0769b8e..8814a1537656 100644
--- a/pkgs/by-name/mo/molotov/package.nix
+++ b/pkgs/by-name/mo/molotov/package.nix
@@ -27,10 +27,7 @@ appimageTools.wrapType2 {
     description = "French TV service";
     homepage = "https://www.molotov.tv/";
     license = with licenses; [ unfree ];
-    maintainers = with maintainers; [
-      apeyroux
-      freezeboy
-    ];
+    maintainers = with maintainers; [ apeyroux ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "molotov";
   };
diff --git a/pkgs/by-name/ne/newman/package.nix b/pkgs/by-name/ne/newman/package.nix
index 38487cf1c39c..89b26c8ba8d9 100644
--- a/pkgs/by-name/ne/newman/package.nix
+++ b/pkgs/by-name/ne/newman/package.nix
@@ -24,7 +24,7 @@ buildNpmPackage rec {
     description = "Command-line collection runner for Postman";
     mainProgram = "newman";
     changelog = "https://github.com/postmanlabs/newman/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ freezeboy ];
+    maintainers = [ ];
     license = lib.licenses.asl20;
   };
 }
diff --git a/pkgs/by-name/sn/snap7/package.nix b/pkgs/by-name/sn/snap7/package.nix
index 1beca5d3e06d..3951d80df17a 100644
--- a/pkgs/by-name/sn/snap7/package.nix
+++ b/pkgs/by-name/sn/snap7/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     homepage = "https://snap7.sourceforge.net/";
     description = "Step7 Open Source Ethernet Communication Suite";
     license = licenses.lgpl3;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/tr/trunk/package.nix b/pkgs/by-name/tr/trunk/package.nix
index 66c7796c7d00..7d5b231f9ab0 100644
--- a/pkgs/by-name/tr/trunk/package.nix
+++ b/pkgs/by-name/tr/trunk/package.nix
@@ -28,10 +28,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/trunk-rs/trunk";
     description = "Build, bundle & ship your Rust WASM application to the web";
     mainProgram = "trunk";
-    maintainers = with maintainers; [
-      freezeboy
-      ctron
-    ];
+    maintainers = with maintainers; [ ctron ];
     license = with licenses; [ asl20 ];
   };
 }
diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
index f6992e249dcf..2f6db322328b 100644
--- a/pkgs/development/libraries/signond/default.nix
+++ b/pkgs/development/libraries/signond/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     homepage = "https://gitlab.com/accounts-sso/signond";
     description = "Signon Daemon for Qt";
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/arabic-reshaper/default.nix b/pkgs/development/python-modules/arabic-reshaper/default.nix
index ae0ce3cb5519..0669a2af3323 100644
--- a/pkgs/development/python-modules/arabic-reshaper/default.nix
+++ b/pkgs/development/python-modules/arabic-reshaper/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mpcabd/python-arabic-reshaper";
     changelog = "https://github.com/mpcabd/python-arabic-reshaper/releases/tag/v${version}";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/click-help-colors/default.nix b/pkgs/development/python-modules/click-help-colors/default.nix
index 819c4e148784..5e62c173b708 100644
--- a/pkgs/development/python-modules/click-help-colors/default.nix
+++ b/pkgs/development/python-modules/click-help-colors/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/click-contrib/click-help-colors";
     changelog = "https://github.com/click-contrib/click-help-colors/blob/${version}/CHANGES.rst";
     license = licenses.mit;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/google-crc32c/default.nix b/pkgs/development/python-modules/google-crc32c/default.nix
index c03b8e374e0d..2e381cce2b47 100644
--- a/pkgs/development/python-modules/google-crc32c/default.nix
+++ b/pkgs/development/python-modules/google-crc32c/default.nix
@@ -44,6 +44,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/googleapis/python-crc32c";
     changelog = "https://github.com/googleapis/python-crc32c/blob/v${version}/CHANGELOG.md";
     license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/gradient-statsd/default.nix b/pkgs/development/python-modules/gradient-statsd/default.nix
index 4e6dc0f1424d..e77c8b2afcb0 100644
--- a/pkgs/development/python-modules/gradient-statsd/default.nix
+++ b/pkgs/development/python-modules/gradient-statsd/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     description = "Wrapper around the DogStatsd client";
     homepage = "https://paperspace.com";
     license = licenses.mit;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/gradient-utils/default.nix b/pkgs/development/python-modules/gradient-utils/default.nix
index 7f35f03ac290..ce95c1df87ab 100644
--- a/pkgs/development/python-modules/gradient-utils/default.nix
+++ b/pkgs/development/python-modules/gradient-utils/default.nix
@@ -64,7 +64,7 @@ buildPythonPackage rec {
     description = "Python utils and helpers library for Gradient";
     homepage = "https://github.com/Paperspace/gradient-utils";
     license = licenses.mit;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/hyperopt/default.nix b/pkgs/development/python-modules/hyperopt/default.nix
index 5d3d07c92f52..849ac9604323 100644
--- a/pkgs/development/python-modules/hyperopt/default.nix
+++ b/pkgs/development/python-modules/hyperopt/default.nix
@@ -48,6 +48,6 @@ buildPythonPackage rec {
     homepage = "http://hyperopt.github.io/hyperopt/";
     license = licenses.bsd2;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ndjson/default.nix b/pkgs/development/python-modules/ndjson/default.nix
index 37cc55f33666..b79733de8040 100644
--- a/pkgs/development/python-modules/ndjson/default.nix
+++ b/pkgs/development/python-modules/ndjson/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/rhgrant10/ndjson";
     changelog = "https://github.com/rhgrant10/ndjson/blob/v${version}/HISTORY.rst";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nocasedict/default.nix b/pkgs/development/python-modules/nocasedict/default.nix
index 120cc2c884cf..b1b5f08a1cfc 100644
--- a/pkgs/development/python-modules/nocasedict/default.nix
+++ b/pkgs/development/python-modules/nocasedict/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pywbem/nocasedict";
     changelog = "https://github.com/pywbem/nocasedict/blob/${version}/docs/changes.rst";
     license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nocaselist/default.nix b/pkgs/development/python-modules/nocaselist/default.nix
index 891b78487ca2..0d66b766cfe6 100644
--- a/pkgs/development/python-modules/nocaselist/default.nix
+++ b/pkgs/development/python-modules/nocaselist/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pywbem/nocaselist";
     changelog = "https://github.com/pywbem/nocaselist/blob/${version}/docs/changes.rst";
     license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pycxx/default.nix b/pkgs/development/python-modules/pycxx/default.nix
index 57e6e2afce02..4cf668375ed7 100644
--- a/pkgs/development/python-modules/pycxx/default.nix
+++ b/pkgs/development/python-modules/pycxx/default.nix
@@ -35,6 +35,6 @@ buildPythonPackage rec {
     description = "Set of classes to help create extensions of Python in the C++ language";
     homepage = "https://sourceforge.net/projects/cxx/";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-bidi/default.nix b/pkgs/development/python-modules/python-bidi/default.nix
index 2c41582904e7..10b0c5f523b7 100644
--- a/pkgs/development/python-modules/python-bidi/default.nix
+++ b/pkgs/development/python-modules/python-bidi/default.nix
@@ -42,6 +42,6 @@ buildPythonPackage rec {
     description = "Pure python implementation of the BiDi layout algorithm";
     mainProgram = "pybidi";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/python-snap7/default.nix b/pkgs/development/python-modules/python-snap7/default.nix
index d509215d255d..b5ed0e39f11b 100644
--- a/pkgs/development/python-modules/python-snap7/default.nix
+++ b/pkgs/development/python-modules/python-snap7/default.nix
@@ -41,6 +41,6 @@ buildPythonPackage rec {
     mainProgram = "snap7-server";
     homepage = "https://github.com/gijzelaerr/python-snap7";
     license = licenses.mit;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sockjs/default.nix b/pkgs/development/python-modules/sockjs/default.nix
index c41bef8e1c7f..3268a20052f8 100644
--- a/pkgs/development/python-modules/sockjs/default.nix
+++ b/pkgs/development/python-modules/sockjs/default.nix
@@ -23,6 +23,6 @@ buildPythonPackage rec {
     description = "Sockjs server";
     homepage = "https://github.com/aio-libs/sockjs";
     license = licenses.asl20;
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/yamlloader/default.nix b/pkgs/development/python-modules/yamlloader/default.nix
index d2e79d4d1bf0..9679c17687cb 100644
--- a/pkgs/development/python-modules/yamlloader/default.nix
+++ b/pkgs/development/python-modules/yamlloader/default.nix
@@ -49,9 +49,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Phynix/yamlloader";
     changelog = "https://github.com/Phynix/yamlloader/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      freezeboy
-      sarahec
-    ];
+    maintainers = with lib.maintainers; [ sarahec ];
   };
 }
diff --git a/pkgs/os-specific/linux/akvcam/default.nix b/pkgs/os-specific/linux/akvcam/default.nix
index 1b9428a222a0..6b6c50dc1614 100644
--- a/pkgs/os-specific/linux/akvcam/default.nix
+++ b/pkgs/os-specific/linux/akvcam/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Virtual camera driver for Linux";
     homepage = "https://github.com/webcamoid/akvcam";
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
     platforms = platforms.linux;
     license = licenses.gpl2Only;
   };
diff --git a/pkgs/servers/plik/programs.nix b/pkgs/servers/plik/programs.nix
index 791cd96d03b7..d526aba9c545 100644
--- a/pkgs/servers/plik/programs.nix
+++ b/pkgs/servers/plik/programs.nix
@@ -22,7 +22,7 @@ let
   meta = with lib; {
     homepage = "https://plik.root.gg/";
     description = "Scalable & friendly temporary file upload system";
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
     license = licenses.mit;
     mainProgram = "plik";
   };
diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 380b397cdf73..8905ddef8602 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -140,7 +140,7 @@ stdenv.mkDerivation rec {
     description = "Free and open-source learning management system (LMS) written in PHP";
     license = licenses.gpl3Plus;
     homepage = "https://moodle.org/";
-    maintainers = with maintainers; [ freezeboy ];
+    maintainers = [ ];
     platforms = platforms.all;
   };
 }
