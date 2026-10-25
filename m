From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] elpaPackages: update on 2026-10-25 (from emacs-overlay)
Date: Sun, 25 Oct 2026 08:19:55 +0000
Message-ID: <578661.patch.84b27aa4f3c4@nixpkgs.nixlore.dev>
In-Reply-To: <578661@nixpkgs.nixlore.dev>
References: <578661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578661/commits/84b27aa4f3c464093fb560e0aed1eac96378b91a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emacs-overlay commit: 74043dca0d642ab46f01881ee53c7a905eff5ee2
---
 .../emacs/elisp-packages/elpa-generated.nix   | 288 +++++++++++-------
 1 file changed, 177 insertions(+), 111 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
index 96e43408d318..302f8af3c439 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
@@ -440,10 +440,10 @@
     elpaBuild {
       pname = "auctex";
       ename = "auctex";
-      version = "14.1.2";
+      version = "14.2.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/auctex-14.1.2.tar";
-        sha256 = "0dp95siam576ji9ccznd7abclrxv14xbcmbkqaawf73q2rmfjwip";
+        url = "https://elpa.gnu.org/packages/auctex-14.2.0.tar";
+        sha256 = "1x2l096r6bhminldqn68yzvm793vcaj68d8y5injzg4m3d6jpqyp";
       };
       packageRequires = [ ];
       meta = {
@@ -527,10 +527,10 @@
     elpaBuild {
       pname = "auth-source-xoauth2-plugin";
       ename = "auth-source-xoauth2-plugin";
-      version = "0.4.1";
+      version = "0.5";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/auth-source-xoauth2-plugin-0.4.1.tar";
-        sha256 = "038wikkg4lmgjjnwkliwwx8iif55vlc6720qz55lkr7pkrzp5vas";
+        url = "https://elpa.gnu.org/packages/auth-source-xoauth2-plugin-0.5.tar";
+        sha256 = "00xf62rkkj47gsi8f15h9g3z0i5358warn4yr3kn9c41cgmsa00m";
       };
       packageRequires = [ oauth2 ];
       meta = {
@@ -698,10 +698,10 @@
     elpaBuild {
       pname = "beframe";
       ename = "beframe";
-      version = "1.5.0";
+      version = "1.6.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/beframe-1.5.0.tar";
-        sha256 = "0cx7jxlfzqaldswnk2wg5z4zb7lv24x5by9h20y4vpf973nclj0r";
+        url = "https://elpa.gnu.org/packages/beframe-1.6.0.tar";
+        sha256 = "1fj7q7ksqqk078m207nw7cgvcdj1zzcv729q6kzsx9jbqfh4bz67";
       };
       packageRequires = [ ];
       meta = {
@@ -1085,10 +1085,10 @@
     elpaBuild {
       pname = "cape";
       ename = "cape";
-      version = "2.9";
+      version = "2.10";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/cape-2.9.tar";
-        sha256 = "0faqmh9lx8ybsnm77a9allgp4jgr8c90123sgg61k16yn5sa9a75";
+        url = "https://elpa.gnu.org/packages/cape-2.10.tar";
+        sha256 = "0qc59129dzmkk64rgx6ycpxv0vazpsxzmwjn82gswwdicz08gz22";
       };
       packageRequires = [ compat ];
       meta = {
@@ -1313,6 +1313,7 @@
   ) { };
   colorful-mode = callPackage (
     {
+      cl-lib ? null,
       compat,
       elpaBuild,
       fetchurl,
@@ -1321,12 +1322,15 @@
     elpaBuild {
       pname = "colorful-mode";
       ename = "colorful-mode";
-      version = "1.2.5";
+      version = "1.2.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/colorful-mode-1.2.5.tar";
-        sha256 = "1vz4mr76y9j5z8zg4nkm8ll38ka46yfhvv7c5r9v70gvnr1glg2g";
+        url = "https://elpa.gnu.org/packages/colorful-mode-1.2.6.tar";
+        sha256 = "16mbfdf1lzkiqbns4l95w052g2p4l1iwk9aggirf1q07jk4ggdmv";
       };
-      packageRequires = [ compat ];
+      packageRequires = [
+        cl-lib
+        compat
+      ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/colorful-mode.html";
         license = lib.licenses.free;
@@ -1485,10 +1489,10 @@
     elpaBuild {
       pname = "compat";
       ename = "compat";
-      version = "31.0.0.2";
+      version = "31.1.0.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/compat-31.0.0.2.tar";
-        sha256 = "0f0gig6imlf5gx8qykvwajvhr66v52v7hsifqwh8nzq820x6kn27";
+        url = "https://elpa.gnu.org/packages/compat-31.1.0.0.tar";
+        sha256 = "177zxj41n4zf70p1fyg6m2m1cghc8j9fdxc4xl7mnmwh3501mcnh";
       };
       packageRequires = [ ];
       meta = {
@@ -1549,10 +1553,10 @@
     elpaBuild {
       pname = "consult";
       ename = "consult";
-      version = "3.8";
+      version = "3.10";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/consult-3.8.tar";
-        sha256 = "1zi33mf8bs70igsdy1s8qj1arpgi8ih3hly986nkiqhz9yzw1fjd";
+        url = "https://elpa.gnu.org/packages/consult-3.10.tar";
+        sha256 = "15mhxb7kwdbsrkxl2k1gdfzakyag8lxb5cyavj189581nyp5vak8";
       };
       packageRequires = [ compat ];
       meta = {
@@ -1662,10 +1666,10 @@
     elpaBuild {
       pname = "corfu";
       ename = "corfu";
-      version = "2.15";
+      version = "2.16";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/corfu-2.15.tar";
-        sha256 = "1p4f18lvh22v32lsam80mq57iyipn0240bvqvv7rri05j9sdmp6c";
+        url = "https://elpa.gnu.org/packages/corfu-2.16.tar";
+        sha256 = "1i45yxdmh3v5bv69qr79f4rawqmifwjpvpr3szkfa08hr84adr9y";
       };
       packageRequires = [ compat ];
       meta = {
@@ -2389,10 +2393,10 @@
     elpaBuild {
       pname = "diff-hl";
       ename = "diff-hl";
-      version = "1.11.1";
+      version = "1.11.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/diff-hl-1.11.1.tar";
-        sha256 = "10c6iji6yhb1c20a94n7inmf12fwwn0a7yyna3yyx0j5fvb8c393";
+        url = "https://elpa.gnu.org/packages/diff-hl-1.11.2.tar";
+        sha256 = "1cci9bklq16cp7i92rafv7jn8lj4a1gm45fj7mfh95a5j0gyrpw7";
       };
       packageRequires = [ cl-lib ];
       meta = {
@@ -2516,10 +2520,10 @@
     elpaBuild {
       pname = "dired-preview";
       ename = "dired-preview";
-      version = "0.6.1";
+      version = "0.7.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/dired-preview-0.6.1.tar";
-        sha256 = "115cassm68rga9q8z7qr1ghi4f9j0immc8ccqwa21vnyvjj02q7a";
+        url = "https://elpa.gnu.org/packages/dired-preview-0.7.0.tar";
+        sha256 = "1w723f7l7k41n6f6jgxg4r0jq06zka4vd5wf9ja5qz2mcw4gl59p";
       };
       packageRequires = [ ];
       meta = {
@@ -3154,10 +3158,10 @@
     elpaBuild {
       pname = "ellama";
       ename = "ellama";
-      version = "1.32.1";
+      version = "1.33.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ellama-1.32.1.tar";
-        sha256 = "1j24ksrc7nhfzj7y3mg671c3zm0dvb4c5ximfa8niw4knajlhjw7";
+        url = "https://elpa.gnu.org/packages/ellama-1.33.1.tar";
+        sha256 = "1v82iiplcmsyvkg1b6z8m4raakb3wyyfdxsp0xin5d33rhnl7s10";
       };
       packageRequires = [
         compat
@@ -3609,10 +3613,10 @@
     elpaBuild {
       pname = "ffs";
       ename = "ffs";
-      version = "0.2.2";
+      version = "0.2.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/ffs-0.2.2.tar";
-        sha256 = "1mwjk877qfccdrp046j431pawr9g489gdz803wg55j0r12whh94a";
+        url = "https://elpa.gnu.org/packages/ffs-0.2.3.tar";
+        sha256 = "1s8mw3kbpca468i7vx3ws4m9v6y6d7qnccwy5pbv2ribpcymyl76";
       };
       packageRequires = [ ];
       meta = {
@@ -3959,10 +3963,10 @@
     elpaBuild {
       pname = "futur";
       ename = "futur";
-      version = "2.0";
+      version = "2.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/futur-2.0.tar";
-        sha256 = "06dpsis282z6zyq7g5lccq8r2dqcwbg7jbsc6zf0vv49wnsqd3sr";
+        url = "https://elpa.gnu.org/packages/futur-2.1.tar";
+        sha256 = "1y8lj60g4lzvdgzfbrzl4pnzdqna6hmx6fvj4w7m5f0758k4i4cx";
       };
       packageRequires = [ ];
       meta = {
@@ -4154,10 +4158,10 @@
     elpaBuild {
       pname = "gnosis";
       ename = "gnosis";
-      version = "0.10.6";
+      version = "0.13.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/gnosis-0.10.6.tar";
-        sha256 = "1g8zbvid2l7wfyagqynjd1jcjnd0m3zkh9ww0dadppj24n37k57n";
+        url = "https://elpa.gnu.org/packages/gnosis-0.13.0.tar";
+        sha256 = "135iny6h8n567hl2d6dvfr6imawkwjigr5rqc47j0hvclwrjmc9a";
       };
       packageRequires = [
         compat
@@ -4365,10 +4369,10 @@
     elpaBuild {
       pname = "greader";
       ename = "greader";
-      version = "0.19.5";
+      version = "0.19.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/greader-0.19.5.tar";
-        sha256 = "1kzm63xp0fzryha5msyl0f4gdhhacz4ys0b0z1wf5phy832bc1w1";
+        url = "https://elpa.gnu.org/packages/greader-0.19.6.tar";
+        sha256 = "0i2lj9451dpzqn1hxar4ijz5i10d2sqv7crjnaz9c0az4b78lgsg";
       };
       packageRequires = [
         compat
@@ -4631,10 +4635,10 @@
     elpaBuild {
       pname = "hyperbole";
       ename = "hyperbole";
-      version = "9.1.0";
+      version = "9.3.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/hyperbole-9.1.0.tar";
-        sha256 = "080s9132mdpvb750pg34fwbr4rs717jddi96jkppzkbzlj35yrkx";
+        url = "https://elpa.gnu.org/packages/hyperbole-9.3.1.tar";
+        sha256 = "0p2f9ds3i5slss11rj4kjva6a1m3zvxz83jsilxx96mngjbl67vg";
       };
       packageRequires = [ ];
       meta = {
@@ -4771,6 +4775,27 @@
       };
     }
   ) { };
+  isbn = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "isbn";
+      ename = "isbn";
+      version = "0.2.0";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/isbn-0.2.0.tar";
+        sha256 = "1lib0rcpn5c3n11bhji3wwvqvq84bvrcw6jqb762m3agvs1aaksz";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/isbn.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   isearch-mb = callPackage (
     {
       elpaBuild,
@@ -5050,10 +5075,10 @@
     elpaBuild {
       pname = "jinx";
       ename = "jinx";
-      version = "2.10";
+      version = "2.11";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/jinx-2.10.tar";
-        sha256 = "0pxk67m4bzw18cdlw8iq6jf0zv3n876rwf6qc684a9z28g644ldv";
+        url = "https://elpa.gnu.org/packages/jinx-2.11.tar";
+        sha256 = "1rnrdjd2nwwvrmfb9d2z6f9in4fln1zba2bgm8mvd9x7lhc7b7mh";
       };
       packageRequires = [ compat ];
       meta = {
@@ -5178,10 +5203,10 @@
     elpaBuild {
       pname = "keymap-popup";
       ename = "keymap-popup";
-      version = "0.4.3";
+      version = "0.4.5";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/keymap-popup-0.4.3.tar";
-        sha256 = "1zrfgcrk4fpky24dajc8gxrs1iqda1gs1744z7mv77m8m36z17nm";
+        url = "https://elpa.gnu.org/packages/keymap-popup-0.4.5.tar";
+        sha256 = "0b7byjj8kw5b5xdzmgwvhri7ryrsh07spxk3p7wrqv4ll57sl31q";
       };
       packageRequires = [ ];
       meta = {
@@ -5308,10 +5333,10 @@
     elpaBuild {
       pname = "latex-table-wizard";
       ename = "latex-table-wizard";
-      version = "1.6.0";
+      version = "1.6.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/latex-table-wizard-1.6.0.tar";
-        sha256 = "1zpf3x62ldqy12npypjk1x8dw7adfmqqhqj30cl2s659vq7gs4nb";
+        url = "https://elpa.gnu.org/packages/latex-table-wizard-1.6.2.tar";
+        sha256 = "04h1h15h1ggjvw01bw9j7kcadi5f5i02hkvqpl35gif2r47b4iq4";
       };
       packageRequires = [
         auctex
@@ -5470,10 +5495,10 @@
     elpaBuild {
       pname = "lisp-ts-mode";
       ename = "lisp-ts-mode";
-      version = "0.3.4";
+      version = "0.4.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/lisp-ts-mode-0.3.4.tar";
-        sha256 = "1888ckzq2j6rd7564z7ks1aj86axasf5mndwmvbiw006q87wxrj6";
+        url = "https://elpa.gnu.org/packages/lisp-ts-mode-0.4.0.tar";
+        sha256 = "1l86x9ildisl5rf2rizbihl9xs3y34f427kh97j9y8d4r47vy4mi";
       };
       packageRequires = [
         compat
@@ -5549,10 +5574,10 @@
     elpaBuild {
       pname = "llm";
       ename = "llm";
-      version = "0.32.1";
+      version = "0.34.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/llm-0.32.1.tar";
-        sha256 = "1hk4bhghdvwfnifz5df09kkq8ar9jn5r2jbim8pa1y500wmqgfz7";
+        url = "https://elpa.gnu.org/packages/llm-0.34.0.tar";
+        sha256 = "17r1ym0glk2clj3s25p3vck3zga9is7xpf28c3xxx52bl34aax1d";
       };
       packageRequires = [
         compat
@@ -5787,10 +5812,10 @@
     elpaBuild {
       pname = "marginalia";
       ename = "marginalia";
-      version = "2.12";
+      version = "2.13";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/marginalia-2.12.tar";
-        sha256 = "0g222n9fx93d3m5q6jaiw58iw8n533wa87w4ynrvpjs923ldk1fz";
+        url = "https://elpa.gnu.org/packages/marginalia-2.13.tar";
+        sha256 = "1fpdcdv1n7slxlwivq20rnvj8a0x5sdbp7m75ac4himask8jicp1";
       };
       packageRequires = [ compat ];
       meta = {
@@ -5893,10 +5918,10 @@
     elpaBuild {
       pname = "matlab-mode";
       ename = "matlab-mode";
-      version = "8.2.0";
+      version = "8.2.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/matlab-mode-8.2.0.tar";
-        sha256 = "1dk39r9nkm77gllm4xln0am1b73pirds5ss7m55n7hz2w1sas20s";
+        url = "https://elpa.gnu.org/packages/matlab-mode-8.2.2.tar";
+        sha256 = "14c4yx6cppvnink28kflchkylgc93d98clwrxaz064l2qnrfmrwv";
       };
       packageRequires = [ ];
       meta = {
@@ -6200,10 +6225,10 @@
     elpaBuild {
       pname = "mpdired";
       ename = "mpdired";
-      version = "3";
+      version = "4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/mpdired-3.tar";
-        sha256 = "19qkg7cjh037l4cw3q0b52hpp3fwmly6alc7z683baiz5fklcjc8";
+        url = "https://elpa.gnu.org/packages/mpdired-4.tar";
+        sha256 = "176k9716i9kimrcpz3a92bjrsng95x5mq6lw1apn30icmx26h60n";
       };
       packageRequires = [ ];
       meta = {
@@ -6447,7 +6472,6 @@
   ) { };
   nhexl-mode = callPackage (
     {
-      cl-lib ? null,
       elpaBuild,
       fetchurl,
       lib,
@@ -6455,12 +6479,12 @@
     elpaBuild {
       pname = "nhexl-mode";
       ename = "nhexl-mode";
-      version = "1.5";
+      version = "1.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/nhexl-mode-1.5.tar";
-        sha256 = "1i1by5bp5dby2r2jhzr0jvnchrybgnzmc5ln84w66180shk2s3yk";
+        url = "https://elpa.gnu.org/packages/nhexl-mode-1.6.tar";
+        sha256 = "1g3i2h6xasykjjjjap0f0mqpg2rqdgxmam94mld9mhkgjdm3ani8";
       };
-      packageRequires = [ cl-lib ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.gnu.org/packages/nhexl-mode.html";
         license = lib.licenses.free;
@@ -6710,10 +6734,10 @@
     elpaBuild {
       pname = "orderless";
       ename = "orderless";
-      version = "1.7";
+      version = "1.8";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/orderless-1.7.tar";
-        sha256 = "0g1klijlvv44fd7xjvlh6v97zjvca37710bxlgk629v6k4kl2rbz";
+        url = "https://elpa.gnu.org/packages/orderless-1.8.tar";
+        sha256 = "1ak9iq41afzdmjfbni416p6z5vyh2s3h4c8amn2dkqdjp99i4jwv";
       };
       packageRequires = [ compat ];
       meta = {
@@ -6902,10 +6926,10 @@
     elpaBuild {
       pname = "org-notify";
       ename = "org-notify";
-      version = "0.1.2";
+      version = "0.1.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/org-notify-0.1.2.tar";
-        sha256 = "02ndims0d0rbzjql6riadnhxn7d8br4s9fybm70j5hknli7x0azc";
+        url = "https://elpa.gnu.org/packages/org-notify-0.1.4.tar";
+        sha256 = "13qaxhkwp26qlb1zdryyqi5l4jbcibxw1smpw2gdv79gzbwxj1ig";
       };
       packageRequires = [ ];
       meta = {
@@ -7335,10 +7359,10 @@
     elpaBuild {
       pname = "phps-mode";
       ename = "phps-mode";
-      version = "0.4.52";
+      version = "0.4.53";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/phps-mode-0.4.52.tar";
-        sha256 = "00cspfmy6c5vkcbaj7dw5w068f1849wvzw5hdp0yxyqgw7wrfdfp";
+        url = "https://elpa.gnu.org/packages/phps-mode-0.4.53.tar";
+        sha256 = "0zwmnjd9a0dcm94z9isvng48kap50s956nskfnaghsrh8j5glaf1";
       };
       packageRequires = [ ];
       meta = {
@@ -7569,10 +7593,10 @@
     elpaBuild {
       pname = "posframe";
       ename = "posframe";
-      version = "1.5.2";
+      version = "1.5.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/posframe-1.5.2.tar";
-        sha256 = "0ywbcwm3sh01vc4nc2ra3b09gri2lgz838gjxgsflv9g3si1918x";
+        url = "https://elpa.gnu.org/packages/posframe-1.5.4.tar";
+        sha256 = "0c4bjm80npznwmg7v94kryqs9d8i2vmjdyin78pg7h2qzrd01bwz";
       };
       packageRequires = [ ];
       meta = {
@@ -7818,10 +7842,10 @@
     elpaBuild {
       pname = "qrencode";
       ename = "qrencode";
-      version = "1.4";
+      version = "1.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/qrencode-1.4.tar";
-        sha256 = "0vi27kqmpwi8yqjz0kpv3hxvapaysr0vq00yc0rsjkwqcylqbmj2";
+        url = "https://elpa.gnu.org/packages/qrencode-1.6.tar";
+        sha256 = "11smdiw4ajz9fivg1dgp9a2g1jfbxlc70g7q1i5g80cnh2982srz";
       };
       packageRequires = [ ];
       meta = {
@@ -7872,6 +7896,27 @@
       };
     }
   ) { };
+  r-ts-mode = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "r-ts-mode";
+      ename = "r-ts-mode";
+      version = "1.2.0";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/r-ts-mode-1.2.0.tar";
+        sha256 = "0f7hah2mdh2c7a4gl6mvb0n7zcq5fpw83avqccahhgv76wp7akby";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/r-ts-mode.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   rainbow-mode = callPackage (
     {
       elpaBuild,
@@ -8929,10 +8974,10 @@
     elpaBuild {
       pname = "spacious-padding";
       ename = "spacious-padding";
-      version = "0.8.0";
+      version = "0.9.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/spacious-padding-0.8.0.tar";
-        sha256 = "17nxgal6972m07l0h48c73s2da4zyycl5gpyjn0j5jb2qxs2qxnp";
+        url = "https://elpa.gnu.org/packages/spacious-padding-0.9.1.tar";
+        sha256 = "1kkf66ydnf99qcnchi73k9w18lgw39chv89r7qm4w79y7k8f5lxz";
       };
       packageRequires = [ ];
       meta = {
@@ -9733,10 +9778,10 @@
     elpaBuild {
       pname = "tramp";
       ename = "tramp";
-      version = "2.8.2.2";
+      version = "2.8.2.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/tramp-2.8.2.2.tar";
-        sha256 = "1ci3yr79dic248b40iisgkp2vbq2yl5va20rwv9px4h20n8k70k8";
+        url = "https://elpa.gnu.org/packages/tramp-2.8.2.3.tar";
+        sha256 = "0bbjh6hl3zfhsdwb72b6qkl7qsafqw7dald11k3b1v52vzdjf6zi";
       };
       packageRequires = [ ];
       meta = {
@@ -9939,10 +9984,10 @@
     elpaBuild {
       pname = "triples";
       ename = "triples";
-      version = "0.6.2";
+      version = "0.7.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/triples-0.6.2.tar";
-        sha256 = "1yis6q14m8pkhpllgldq6pw366cgw5wsnh7d1484gs3grcq4mgsr";
+        url = "https://elpa.gnu.org/packages/triples-0.7.1.tar";
+        sha256 = "0gwdcc83zkzr35lvis17vmaqad9ba4vikcs2wis1dpraff7x7vsz";
       };
       packageRequires = [ seq ];
       meta = {
@@ -9994,6 +10039,27 @@
       };
     }
   ) { };
+  typewriter = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "typewriter";
+      ename = "typewriter";
+      version = "1.2.1";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/packages/typewriter-1.2.1.tar";
+        sha256 = "0y2dzcci85413npylr49zp0836vjy27w686xnqffxf0xz7czjvv6";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/packages/typewriter.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   ulisp-repl = callPackage (
     {
       elpaBuild,
@@ -10423,10 +10489,10 @@
     elpaBuild {
       pname = "verilog-mode";
       ename = "verilog-mode";
-      version = "2026.4.14.10117132";
+      version = "2026.8.31.185049335";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/verilog-mode-2026.4.14.10117132.tar";
-        sha256 = "0n699kpqhh1b023wswm938f7kxc983faw0bv4x70kq12y7h3slj1";
+        url = "https://elpa.gnu.org/packages/verilog-mode-2026.8.31.185049335.tar";
+        sha256 = "0mybkqla4jv6ja31ymdwb31sy2c1wrdgyxmpd6v53k6iy9jvzx12";
       };
       packageRequires = [ ];
       meta = {
@@ -10445,10 +10511,10 @@
     elpaBuild {
       pname = "vertico";
       ename = "vertico";
-      version = "2.14";
+      version = "2.15";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/vertico-2.14.tar";
-        sha256 = "1v99jqqas9y5l14f5486clr2blh16yp50jkxd7bdjiqzyax6rad5";
+        url = "https://elpa.gnu.org/packages/vertico-2.15.tar";
+        sha256 = "1zvjk0wln7whaxbkgrp2z1x0xsbq70x2396r26khs0p0n7nr4d2w";
       };
       packageRequires = [ compat ];
       meta = {
@@ -10724,10 +10790,10 @@
     elpaBuild {
       pname = "window-commander";
       ename = "window-commander";
-      version = "3.0.2";
+      version = "3.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/window-commander-3.0.2.tar";
-        sha256 = "15345sgdmgz0vv9bk2cmffjp66i0msqj0xn2cxl7wny3bkfx8amv";
+        url = "https://elpa.gnu.org/packages/window-commander-3.1.tar";
+        sha256 = "1yj0bjxwrvs0amg8k3z4g89hdvk83zjxzd8jy5a9ymrvshayscbs";
       };
       packageRequires = [ ];
       meta = {
