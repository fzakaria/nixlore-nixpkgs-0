From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 4.7.7 -> 5.0.0
Date: Thu, 26 Nov 2026 15:45:07 +0000
Message-ID: <593697.patch.917401c307fe@nixpkgs.nixlore.dev>
In-Reply-To: <593697@nixpkgs.nixlore.dev>
References: <593697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593697/commits/917401c307fe208d28ea61d642128c15d6cbdf83
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mastodon/mastodon/releases/tag/v5.0.0
---
 pkgs/by-name/ma/mastodon/gemset.nix          | 591 ++++++++++---------
 pkgs/by-name/ma/mastodon/missing-hashes.json | 240 ++++----
 pkgs/by-name/ma/mastodon/package.nix         |   5 +-
 pkgs/by-name/ma/mastodon/source.nix          |   6 +-
 4 files changed, 467 insertions(+), 375 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/gemset.nix b/pkgs/by-name/ma/mastodon/gemset.nix
index 28c343784706..33776da57a52 100644
--- a/pkgs/by-name/ma/mastodon/gemset.nix
+++ b/pkgs/by-name/ma/mastodon/gemset.nix
@@ -259,10 +259,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0456x4wxahdscbld1z2lqr6kamdf06agnhfffl7261zfsvkwf5wi";
+      sha256 = "0qnyv445xndwiks86azzq22pih1b3nlx5q6nbbb1vw5d070bj4sy";
       type = "gem";
     };
-    version = "2.9.2";
+    version = "2.10.0";
   };
   aes_key_wrap = {
     groups = [ "default" ];
@@ -293,10 +293,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00265gr8j5jnzkz5jjqyj3l1qqwkji3wvc6rv5syqyz080frpi8g";
+      sha256 = "05lm7jik8nkzxqvm0afldrk6nzjrmmf51hggp6w98y1gm76a317q";
       type = "gem";
     };
-    version = "4.23.0";
+    version = "4.26.0";
   };
   ast = {
     groups = [
@@ -336,10 +336,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dg4k9l1kb9xvagzag1ddqgsmaj0wrd6a9yzskjfzrd3pislzalv";
+      sha256 = "1yn1xmsy0gci5cymp9ia7i7sh2gw2hx9msfv0s7pmqv3a3xzsiq8";
       type = "gem";
     };
-    version = "1.1279.0";
+    version = "1.1312.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -356,10 +356,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dpasbfbq8c855krni6hk3wkc56nx6inw7cf8l9i339p06krjm6v";
+      sha256 = "03arjw4za7fpixsdcxibxkc2hipggip95mdkddss0pl6hmiipk6y";
       type = "gem";
     };
-    version = "3.261.0";
+    version = "3.272.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -370,10 +370,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jfpgjyhq3f7w67p3361f1racrc1m502zan934m7mdrir9i3ds52";
+      sha256 = "0lw8ypfa5jh0pdqb6hgxnraybfp81ky6h2s8s25s5y9llky8dgnx";
       type = "gem";
     };
-    version = "1.130.0";
+    version = "1.145.0";
   };
   aws-sdk-s3 = {
     dependencies = [
@@ -385,10 +385,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q2nprar51kn7x2099jswcs2dc0byabpw9ljgl5zw540w571sb74";
+      sha256 = "0ymd9wa19ss5x8n29id6vhar50vacj1yfj1vdy68qwk9v6jxj0nz";
       type = "gem";
     };
-    version = "1.235.0";
+    version = "1.245.2";
   };
   aws-sigv4 = {
     dependencies = [ "aws-eventstream" ];
@@ -527,6 +527,17 @@
     };
     version = "2.0.0";
   };
+  bloom_fit = {
+    dependencies = [ "msgpack" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0wzxxrypw4lvf3ydyvd7g7x5rvxwllbzvvaryx4s50nhc4cgp7pv";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
   blurhash = {
     groups = [ "default" ];
     platforms = [ ];
@@ -543,10 +554,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kzzpigr9nh7qcj6b3c03ffzq4xrcighjpa66cx05d4w1xyrw1a1";
+      sha256 = "1drb6a74qfzdilyjfx6vhcmps4mj15h14zmw4k9y7xbbvbf4kmzh";
       type = "gem";
     };
-    version = "1.25.0";
+    version = "1.26.2";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -554,10 +565,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11p3zrk1rqwl1a5ar19m1rabvfd0963gvdj7rlnnqphi869wd73m";
+      sha256 = "12j19z6yq4acga7g1qn4ih2bbx8zw5aj6b92f40r3ghiz5gd4f50";
       type = "gem";
     };
-    version = "8.0.6";
+    version = "8.1.1";
   };
   browser = {
     groups = [ "default" ];
@@ -626,10 +637,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hx2ha4q90am6ncc4zcisvbpa7haps2lkd7s8k34645wf8nmg3p4";
+      sha256 = "0d6vx1z33i1il3csi86jpbgmgdcm5la7p2ghkgjx2qq7nq5y6knj";
       type = "gem";
     };
-    version = "0.5.10";
+    version = "0.5.15";
   };
   case_transform = {
     dependencies = [ "activesupport" ];
@@ -647,10 +658,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12nj07lblrdvzbbjvzkg4xi6r4npi3sm9mdywj6zxgwvgq61van3";
+      sha256 = "1kcqbgxqyb9bidf8ygfcw0f75knqli9sm4f9mavmcfcqis6rvc78";
       type = "gem";
     };
-    version = "0.5.10.3";
+    version = "0.6.2.2";
   };
   cgi = {
     groups = [ "default" ];
@@ -768,10 +779,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02ifws3c4x7b54fv17sm4cca18d2pfw1saxpdji2lbd1f6xgbzrk";
+      sha256 = "0pnbi727fxfsaxzyjafzyx08w0pgw3fs5s067rsrd4q3w0zfxy70";
       type = "gem";
     };
-    version = "3.0.2";
+    version = "3.0.3";
   };
   cose = {
     dependencies = [
@@ -782,10 +793,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rbdzl9n8ppyp38y75hw06s17kp922ybj6jfvhz52p83dg6xpm6m";
+      sha256 = "0higp0ncrbjskq5qbxq1wnidc6i8ifrr3nsfn2ad38mm3b1nd39c";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "1.4.0";
   };
   crack = {
     dependencies = [
@@ -830,20 +841,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jnphcdbr6j104kvxybx1b1symzrjc0k2vybbc42m3di5327zfkr";
+      sha256 = "05bx73hdg72qnvg3iyn01c0jlwn8d44v2inbshnqgysk9rf3bwqd";
       type = "gem";
     };
-    version = "3.3.0";
+    version = "3.4.0";
   };
   csv = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mj4kq4wwpc7c8ll52q30hsir1jrcd5kq7yb8lyz0rksa1z1x9mb";
+      sha256 = "1y5rf6g10xb9yp526j84ag7in0r2gx767ssmsij8dni8crpz38qm";
       type = "gem";
     };
-    version = "3.3.6";
+    version = "3.3.7";
   };
   database_cleaner-active_record = {
     dependencies = [
@@ -880,10 +891,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h0db8r2v5llxdbzkzyllkfniqw9gm092qn7cbaib73v9lw0c3bm";
+      sha256 = "105m4y6iwannk0vmn43px6rh8mlczp1bispq6hsxksr49rf99b0q";
       type = "gem";
     };
-    version = "3.5.1";
+    version = "3.6.0";
   };
   debug = {
     dependencies = [
@@ -946,10 +957,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d5day3h573faxsy24h9pbidjm04hs4ql8qxi1wdmrwsbcxs5qq9";
+      sha256 = "11i06910z2sjjr1r7s1mdd86s77ar6gvn5523mszlbhb3ny0xxw2";
       type = "gem";
     };
-    version = "6.4.0";
+    version = "6.4.1";
   };
   devise_pam_authenticatable2 = {
     dependencies = [
@@ -995,10 +1006,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cyr2xm576gqhqicsyqnhanni47408w2pgvrfi8pd13h2li3nsaz";
+      sha256 = "17i6g4fv30vvspyrj44whsyyqn5kpy86sq0v0isjm2chc76adxhk";
       type = "gem";
     };
-    version = "0.6.20240107";
+    version = "0.7.20261117";
   };
   doorkeeper = {
     dependencies = [ "railties" ];
@@ -1006,10 +1017,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11pchqkzd0jp5alh0554yqybnhr3bj2jdghqal3prsn22mwch7v9";
+      sha256 = "0x8k7zm8xfahg33v4nlljq5y85ak2qqxq28ndlcxngi230s44ib3";
       type = "gem";
     };
-    version = "5.9.9";
+    version = "5.9.10";
   };
   dotenv = {
     groups = [ "default" ];
@@ -1046,10 +1057,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1i2qzvf40hvp1s0m44kvpzi9zsinsy7w8fsrj62saa07n6pkdw1v";
+      sha256 = "0557k3r5hhmg67mvn1rm1jh5clhmqj8cj4ax20v6aan5wzx5fw2k";
       type = "gem";
     };
-    version = "8.5.3";
+    version = "8.6.0";
   };
   elasticsearch = {
     dependencies = [
@@ -1125,21 +1136,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06x1c0bb50kmaiirm77w8y5dzp666s9qivw7fmd42wyqn62jczh0";
+      sha256 = "036j7h9xq2q3ym8pq08yvzafd2z5f2hr78m2r8jcn6c4csp5smdv";
       type = "gem";
     };
-    version = "1.4.1";
+    version = "1.4.2";
   };
   excon = {
-    dependencies = [ "logger" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14qwz5qsrnzcf1xkc05gkjjbih1g19lx82l0vnavya7zkd8i9m2n";
+      sha256 = "17jpbj0ard190pl7qiha4f1hdjs29radp51a2fflfy22lh94ybyf";
       type = "gem";
     };
-    version = "1.8.0";
+    version = "1.12.0";
   };
   fabrication = {
     groups = [
@@ -1178,10 +1188,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y7j6yzv07zggic6g0p2v1ivnvkzsbqjnfdl4215qqb6cxz290hq";
+      sha256 = "13r8mjqk8slscc8rxfhfrqglks131sb78ay4dklcafd7xm6ia247";
       type = "gem";
     };
-    version = "2.14.3";
+    version = "2.15.1";
   };
   faraday-follow_redirects = {
     dependencies = [ "faraday" ];
@@ -1211,10 +1221,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "125m3qri52vwh5v9dhq0dkqxf8629cxrf99yyc01pva72wasyy0f";
+      sha256 = "0difl8kbbhz1pirq8prpv42p0rgqfrrz8gfc93h4wx9q9v1r8w1f";
       type = "gem";
     };
-    version = "3.4.4";
+    version = "3.5.0";
   };
   fast_blank = {
     groups = [ "default" ];
@@ -1231,10 +1241,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "085d82jw6swv4k6jxya85q7rg3vjzy2nw7hcnwx99n3gdgafnjy6";
+      sha256 = "0ff5gv6c2j27nnv7fsffp0qb55ia4arcmnpilgysxzavqgimfi1h";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "2.4.3";
   };
   ffi = {
     groups = [ "default" ];
@@ -1255,10 +1265,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vhjv98f9rjdzdxfsyyk19sfb45dcxc57ynsdmvn8vzdkifrvmm9";
+      sha256 = "0hzkg1j4ijs66b9rvbl6z5y5s345wsaydkfdzb356xyqakdldp2i";
       type = "gem";
     };
-    version = "1.4.2";
+    version = "1.4.3";
   };
   flatware = {
     dependencies = [
@@ -1318,10 +1328,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rq8y9whbp169ncsl45awiaxy86mkrsa2khffvjcp11np004b5zx";
+      sha256 = "0p5piv69633qxzxl1zjgnvv3ppfpd7rmydha65m93iz6a6am5arw";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.5.0";
   };
   fog-openstack = {
     dependencies = [
@@ -1367,10 +1377,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "065b6jb3k92cfnrfi2fv7ivfm555w90m02kl2vr55nj0wzy97w54";
+      sha256 = "0zpkfvasg8vl33j41bgbr3ia30hjf870cifz95vbcjx5hp6aj4g3";
       type = "gem";
     };
-    version = "1.13.0";
+    version = "1.14.0";
   };
   globalid = {
     dependencies = [ "activesupport" ];
@@ -1398,10 +1408,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09ipzsijxkrgwnyic0l4yhnazw46ca7ll0adza6za66r649lg9m3";
+      sha256 = "1514wvzq5nz62khyyi644vbp3yk580lczk8cmcvasjp11bssz39g";
       type = "gem";
     };
-    version = "4.35.1";
+    version = "4.36.2";
   };
   googleapis-common-protos-types = {
     dependencies = [ "google-protobuf" ];
@@ -1412,10 +1422,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02mg1y34ccwf4bkhz4vcl6m3giwgbm309999bzydk51pa8578blr";
+      sha256 = "05cx0251jsfjrnh95as4sxjnsbwd9cl49nb8b9nm0bz5x6c7kb1y";
       type = "gem";
     };
-    version = "1.23.0";
+    version = "1.25.0";
   };
   haml = {
     dependencies = [
@@ -1431,10 +1441,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dygyqkh3j17qczh899mqjhxsph8xhgp5ffw4m05slhbpf8cp0s3";
+      sha256 = "0hhd6xpwgjj7y00vj6a934vxxcb5gvg1m2rk71dky5sz7i64kvzw";
       type = "gem";
     };
-    version = "7.3.0";
+    version = "7.5.2";
   };
   haml-rails = {
     dependencies = [
@@ -1464,10 +1474,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0papmvhhymgxrabwx55ccfpszhpc2i0nvvznf8i8fh7d2bafmhyn";
+      sha256 = "19j0mp6i4idz1ag5y28bjj5vwlxjvimc98lfv375wd237cy0x178";
       type = "gem";
     };
-    version = "0.77.0";
+    version = "0.78.0";
   };
   hashdiff = {
     groups = [
@@ -1477,10 +1487,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lbw8lqzjv17vnwb9vy5ki4jiyihybcc5h2rmcrqiz1xa6y9s1ww";
+      sha256 = "0jannv30qa4xanmcb71cs9zhpklqaqbrnj09rhd9dwzyyfw28rqb";
       type = "gem";
     };
-    version = "1.2.1";
+    version = "1.3.0";
   };
   hashie = {
     dependencies = [ "logger" ];
@@ -1488,10 +1498,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0w1qrab701d3a63aj2qavwc2fpcqmkzzh1w2x93c88zkjqc4frn2";
+      sha256 = "0wid6cb8y13i47hamc1ayk8l722jgnddxhxv3y8y7hlma5ij4yim";
       type = "gem";
     };
-    version = "5.1.0";
+    version = "5.2.0";
   };
   hcaptcha = {
     dependencies = [ "json" ];
@@ -1524,10 +1534,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1r3c9cr9w5a0rf1w7c64kfz3jkn91i7k31cddqbch24j3wm171xq";
+      sha256 = "0ma3l0lvjxl76diia5s7ma2jdmbj3y2220a4v77idal72rvf88jd";
       type = "gem";
     };
-    version = "0.30.1";
+    version = "0.31.0";
   };
   hkdf = {
     groups = [ "default" ];
@@ -1602,10 +1612,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j4qwj1nv66v3n9s4xqf64x2galvjm630bwa5xngicllwic5jr2b";
+      sha256 = "12gaajypppvd98nfnkgh5a88agn0kns6sm1jd68z2598za9xpfly";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.11.0";
   };
   httplog = {
     dependencies = [
@@ -1657,10 +1667,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yk3lgzmym02bvpqhvccrfjvnkyqh35idcqwcqq3yqiawm4vmksd";
+      sha256 = "01vawb9lymaxq0mps22y5yc77wyamq7rq7cdlb0dpvnfxihh16sh";
       type = "gem";
     };
-    version = "1.1.2";
+    version = "1.2.1";
   };
   idn-ruby = {
     groups = [ "default" ];
@@ -1697,20 +1707,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k0lk3pwadm2myvpg893n8jshmrf2sigrd4ki15lymy7gixaxqyn";
+      sha256 = "1m8lcj26n7qchw21iaafk96mzsqj8b6kjnr455k430269jzrppc3";
       type = "gem";
     };
-    version = "0.8.2";
+    version = "0.9.5";
   };
   ipaddr = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dyy0g6cycszq2xsrcx3kxq3fa3zyxx9kxxcs8dgipj55rxqm18g";
+      sha256 = "0cryhxm6297bgczlzsgpr3h9ag9966w7nqq1hk8i9k7knw8r4vkv";
       type = "gem";
     };
-    version = "1.2.9";
+    version = "1.3.1";
   };
   irb = {
     dependencies = [
@@ -1729,10 +1739,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qs8a9vprg7s8krgq4s0pygr91hclqqyz98ik15p0m1sf2h5956y";
+      sha256 = "09qxdzs9q1780jmnp40nbzs42p2fl939z476l83gxjfnpnn5dvjm";
       type = "gem";
     };
-    version = "1.18.0";
+    version = "1.19.0";
   };
   jd-paperclip-azure = {
     dependencies = [
@@ -1845,10 +1855,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rinh4347nvl9jm0r4mk7gi1zh1iz367w3dxn8d2r8j5v1pg9gz8";
+      sha256 = "1wxxilfijidxfsv51smfbbif3cgf1fardc4z2pyqnd3jsw9n3gy0";
       type = "gem";
     };
-    version = "6.2.0";
+    version = "6.2.1";
   };
   jsonapi-renderer = {
     groups = [ "default" ];
@@ -1882,10 +1892,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gia8irryvfhcr6bsr64kpisbgdbqjsqfgrk12a11incmpwny1y4";
+      sha256 = "1pnhvy94f3f05g2pyrqw7cc4k10876rmnhriwqv52rfsnkmrxrcj";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kaminari-actionview = {
     dependencies = [
@@ -1896,10 +1906,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02f9ghl3a9b5q7l079d3yzmqjwkr4jigi7sldbps992rigygcc0k";
+      sha256 = "0q09a24gvi3pn05whhgl1clgamj2qs04a162ksc4jw8dja6r78y4";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kaminari-activerecord = {
     dependencies = [
@@ -1910,20 +1920,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0c148z97s1cqivzbwrak149z7kl1rdmj7dxk6rpkasimmdxsdlqd";
+      sha256 = "0hrh2vrara8k2dbda3b0vwh66hv2xy3c7yjs3n09rx0l016ip1sd";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kaminari-core = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zw3pg6kj39y7jxakbx7if59pl28lhk98fx71ks5lr3hfgn6zliv";
+      sha256 = "1x4mdk1k02sn3rngv3lkjza4dhspv6j5d5q1m5h2m1s17zhwn81i";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kt-paperclip = {
     dependencies = [
@@ -1937,10 +1947,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "100mnj1ba04r6237ys2yaa5q944kf5h2fr3syrg74pq19x2rcgjy";
+      sha256 = "1vnammvg7i42az2zhqhvixhrhhda2yalb8pb01dwz9znax9kl1l3";
       type = "gem";
     };
-    version = "8.0.0";
+    version = "8.0.1";
   };
   language_server-protocol = {
     groups = [
@@ -2035,10 +2045,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vvnp42gg4hci4d7dzzdv7q778yrf7vld5dm543vaz2sjaaw6f8z";
+      sha256 = "16zgw608sqmv5aijj6xmm4kf1wzbh3564xx006wcj9zcgl200qg4";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.8.1";
   };
   llhttp-ffi = {
     dependencies = [
@@ -2075,6 +2085,7 @@
     dependencies = [
       "actionpack"
       "activesupport"
+      "logger"
       "railties"
       "request_store"
     ];
@@ -2082,10 +2093,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05nzwq2a5jyhcf0w4mbd3dd9yxd6q7zgadsi33f1jl5ra0gjq1rl";
+      sha256 = "14bas220zv5913lf8ginnv2z897rl8jp3wrw4ijsfmm3a8iyvm9j";
       type = "gem";
     };
-    version = "0.15.0";
+    version = "0.16.0";
   };
   loofah = {
     dependencies = [
@@ -2199,10 +2210,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03vkd9g09jnxsp8mdacvjbplrrqfl5l26n50kd4kdn49zghi326d";
+      sha256 = "0r6w8jg4zdy84wd6qg8yhr61xlvf1s0fmb00w0rzvwcmv2aaz9yd";
       type = "gem";
     };
-    version = "3.2026.0701";
+    version = "3.2026.1103";
   };
   mini_mime = {
     groups = [
@@ -2249,10 +2260,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wfnqyfayx9n9j7x871v2ars4hjhfisi1dl24fa64ylq3mns6ghm";
+      sha256 = "0vh733a365lw2dpa8zvdmr35715kfrm9hqsli8g67248maakadzz";
       type = "gem";
     };
-    version = "6.0.6";
+    version = "6.1.0";
   };
   msgpack = {
     groups = [ "default" ];
@@ -2269,10 +2280,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1040lr5y2phn7avdyam6zw6ikprlmk77biw3yhclsfwfh0qnl4p6";
+      sha256 = "13pabgwf4qd5qn4sl7ci15g5ql038n5z0psip9xabnsbypm32m94";
       type = "gem";
     };
-    version = "1.21.1";
+    version = "1.21.2";
   };
   mutex_m = {
     groups = [ "default" ];
@@ -2307,10 +2318,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1px886qvws5zvqphy5cysj8vg01lym0w7vs9wq1h41pk1pjlxaln";
+      sha256 = "1ngnmjc7vc4k06dyapgid2gxc4si6yr092sidfps6r3v49ibnc7b";
       type = "gem";
     };
-    version = "0.6.6";
+    version = "0.6.8";
   };
   net-ldap = {
     dependencies = [
@@ -2321,10 +2332,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wjkrvcwnxa6ggq0nfz004f1blm1c67fv7c6614sraak0wshn25j";
+      sha256 = "0ximwa5p19s0v9n96b9aclp18k07hwnmv9bdnzfav0g1f4r9xcyb";
       type = "gem";
     };
-    version = "0.20.0";
+    version = "0.21.0";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -2349,10 +2360,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a32l4x73hz200cm587bc29q8q9az278syw3x6fkc9d1lv5y0wxa";
+      sha256 = "0ly8x39gr23blbmfwfyy14lb2v9kg8bj5x0b2r2llyb4dy60rygr";
       type = "gem";
     };
-    version = "0.2.2";
+    version = "0.4.0";
   };
   net-smtp = {
     dependencies = [ "net-protocol" ];
@@ -2363,10 +2374,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dh7nzjp0fiaqq1jz90nv4nxhc2w359d7c199gmzq965cfps15pd";
+      sha256 = "0g4gcydr0hza3wiizny0p5q4phl3fkhfsa4r5xir8bbb9p03q41m";
       type = "gem";
     };
-    version = "0.5.1";
+    version = "0.5.2";
   };
   nio4r = {
     groups = [ "default" ];
@@ -2461,15 +2472,16 @@
     dependencies = [
       "omniauth"
       "openid_connect"
+      "ostruct"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "099xg7s6450wlfzs77mbdx78g3dp0glx5q6f44i78akf7283hbqz";
+      sha256 = "1jw8xmzwb078xzviyjhd520hhdgdhgjg8f4cnq90pdrm351axx98";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.8.2";
   };
   openid_connect = {
     dependencies = [
@@ -2524,10 +2536,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qj7j8c9y830g5i68f3xgkh0smw9d4mv6s36fms3jizsf00q9311";
+      sha256 = "1xqzls5y2fn2d5080gjmw01y8n1wz5879pfmbvyv6h32xa3rjzyh";
       type = "gem";
     };
-    version = "1.11.0";
+    version = "1.11.1";
   };
   opentelemetry-common = {
     dependencies = [ "opentelemetry-api" ];
@@ -2538,10 +2550,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cdzcq764p7asp7ax2gdqivdzgkvsr50nad88z6kzqg4a73qgziq";
+      sha256 = "07ci5alrvhq0fbn2s0zw9xbffkxl103qgszfizz5d4vqhx4x8df0";
       type = "gem";
     };
-    version = "0.25.1";
+    version = "0.25.2";
   };
   opentelemetry-exporter-otlp = {
     dependencies = [
@@ -2549,6 +2561,7 @@
       "googleapis-common-protos-types"
       "opentelemetry-api"
       "opentelemetry-common"
+      "opentelemetry-exporter-otlp-common"
       "opentelemetry-sdk"
       "opentelemetry-semantic_conventions"
     ];
@@ -2556,10 +2569,29 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jjhahkj7vh26r2lp8fyxlj3c3bh7hf1nx6czfk0xy5g0cgdi5s6";
+      sha256 = "0dk1ly510q0jy3iz0vfy4icvnhs0sismywxc4zaz9rfwaykbvj7d";
       type = "gem";
     };
-    version = "0.34.1";
+    version = "0.37.0";
+  };
+  opentelemetry-exporter-otlp-common = {
+    dependencies = [
+      "google-protobuf"
+      "googleapis-common-protos-types"
+      "opentelemetry-api"
+      "opentelemetry-common"
+    ];
+    groups = [
+      "default"
+      "opentelemetry"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1n2wch7wm0vrm0r17s89iq7nvmnnrmsxinq7n5hbjrw2n4sywbm5";
+      type = "gem";
+    };
+    version = "0.4.0";
   };
   opentelemetry-helpers-sql = {
     dependencies = [ "opentelemetry-api" ];
@@ -2587,10 +2619,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wg0s0ydbc69g6irw8f24z5d86dg6144abqby3cwn7s5r4dj96di";
+      sha256 = "09gqdkxl2hpfrchf2zr6y4rwrclxvg8rmbxp6fplkd99ck2m9860";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "0.5.1";
   };
   opentelemetry-instrumentation-action_mailer = {
     dependencies = [ "opentelemetry-instrumentation-active_support" ];
@@ -2615,10 +2647,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10anpln7i3vs5ry5ly02biz32h9ab6c7iwx409yrylqmdf12rflh";
+      sha256 = "0bawr2npzmp5dwdhxyqc2fh1gnrc9bxbvwinir2m2ada7dq7v0hb";
       type = "gem";
     };
-    version = "0.18.0";
+    version = "0.18.1";
   };
   opentelemetry-instrumentation-action_view = {
     dependencies = [ "opentelemetry-instrumentation-active_support" ];
@@ -2702,6 +2734,8 @@
     dependencies = [
       "opentelemetry-api"
       "opentelemetry-common"
+      "opentelemetry-logs-api"
+      "opentelemetry-metrics-api"
       "opentelemetry-registry"
     ];
     groups = [
@@ -2711,10 +2745,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x9pcz49iga988jabg9kkc6mk37dlk6a955plss166jyarfx7s29";
+      sha256 = "0dbp7nnj7fcn9877z8rgifvbf1fb6vx63gj6wy18w08brn1dnpp5";
       type = "gem";
     };
-    version = "0.26.1";
+    version = "0.27.0";
   };
   opentelemetry-instrumentation-concurrent_ruby = {
     dependencies = [ "opentelemetry-instrumentation-base" ];
@@ -2766,10 +2800,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g9xg7vk8s06y83bg8jckwz35md2g0q4h72m5sq6qa54lw53ydlj";
+      sha256 = "0czw0x62yyg2w7cv94dfqhcdvh03aznv75vbnc5kj31ni92vg75d";
       type = "gem";
     };
-    version = "0.29.0";
+    version = "0.29.1";
   };
   opentelemetry-instrumentation-net_http = {
     dependencies = [ "opentelemetry-instrumentation-base" ];
@@ -2777,10 +2811,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rsgz3rx4gs8ng544grm62w2pzaw9nvl68vm2pxqggsbg5mfprgs";
+      sha256 = "1gm06czad43sysmlk4pk15x4dqqk27xz4f7164qa06zaz2gbwbml";
       type = "gem";
     };
-    version = "0.29.0";
+    version = "0.30.0";
   };
   opentelemetry-instrumentation-pg = {
     dependencies = [
@@ -2792,10 +2826,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h6vqfzlrgxyjqw8a8smk8f01apz863jn7zkpbv1jbnd5dvrmclh";
+      sha256 = "0fl0d7lrgpf1whzrb4sq2k689dhdqks18ri19l7agkxy5klrydr0";
       type = "gem";
     };
-    version = "0.37.0";
+    version = "0.37.1";
   };
   opentelemetry-instrumentation-rack = {
     dependencies = [ "opentelemetry-instrumentation-base" ];
@@ -2803,10 +2837,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sjk2ngdd8cq40p4gnqzln0vaabwg04l4crhiy9s4gvdrr2w3a99";
+      sha256 = "1lik2fv4b1cgg2ysag45fbdgfyslmwaa1b2bhca6gh11iz39mgw3";
       type = "gem";
     };
-    version = "0.31.1";
+    version = "0.32.0";
   };
   opentelemetry-instrumentation-rails = {
     dependencies = [
@@ -2850,6 +2884,34 @@
     };
     version = "0.29.0";
   };
+  opentelemetry-logs-api = {
+    dependencies = [ "opentelemetry-api" ];
+    groups = [
+      "default"
+      "opentelemetry"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0pdyzscij8nc8icml7fc5kv45gx7dmvw6kp4srlg02w3dgiq1sjk";
+      type = "gem";
+    };
+    version = "0.7.0";
+  };
+  opentelemetry-metrics-api = {
+    dependencies = [ "opentelemetry-api" ];
+    groups = [
+      "default"
+      "opentelemetry"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0mf76qwfaaz1xq8dcc46639vh7n5dawxwkiyif8plvc80rvbmvmv";
+      type = "gem";
+    };
+    version = "0.10.0";
+  };
   opentelemetry-registry = {
     dependencies = [ "opentelemetry-api" ];
     groups = [
@@ -2876,10 +2938,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zqg5wrq2v2j2vfkr7q2jinx2gw5sii9h14323zfq0drbriap97f";
+      sha256 = "0m37xhf6mf8s92pckydx0aykj3fd4y5zzvj96lj31vy7b8qwrjci";
       type = "gem";
     };
-    version = "1.13.0";
+    version = "1.13.1";
   };
   opentelemetry-semantic_conventions = {
     dependencies = [ "opentelemetry-api" ];
@@ -2890,10 +2952,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1br2d60q6jw13sp5djm787r6qmhzf14b8xm6drw3b4y87gdbfvnr";
+      sha256 = "04w52rj08nj62c2prdfdggrlf7sibydz59pp10fb04rg8a9qg6xh";
       type = "gem";
     };
-    version = "1.43.0";
+    version = "1.44.0";
   };
   orm_adapter = {
     groups = [
@@ -2928,10 +2990,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bdkhq209xc7wga2dbh83l13vc59n7zwd6dfsrjplx3a0yhza2qb";
+      sha256 = "1ia5qzm1nbzcpdsgm2wxg3a0in9676mw5j1r8jl12891sp723xn6";
       type = "gem";
     };
-    version = "2.14.28";
+    version = "2.14.30";
   };
   parallel = {
     groups = [
@@ -2941,10 +3003,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mlkn1vhh9lr7vljibpgspwsswk7mzm8nw6bbr616c9fbj35hlmk";
+      sha256 = "0vvs2sar7wnw70j1jc1kv1k23m5grc0ci3bbrcf6mkh18683wnpp";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "2.3.0";
   };
   parser = {
     dependencies = [
@@ -2958,10 +3020,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a4q5h2hcihk79dbr20scgkm56l79qp7fsvfvkxlv8nmapvxg9i1";
+      sha256 = "13z5jwb190xmvxq9kmdz82mi306bkl78h4fqw9g446dryxmggy32";
       type = "gem";
     };
-    version = "3.3.12.0";
+    version = "3.3.14.0";
   };
   parslet = {
     groups = [ "default" ];
@@ -2989,10 +3051,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16caca7lcz5pwl82snarqrayjj9j7abmxqw92267blhk7rbd120k";
+      sha256 = "1yval9rdbc0p01dmf8zwm953w1hk0ggdp1pgr7a87s442983ddgp";
       type = "gem";
     };
-    version = "1.6.3";
+    version = "1.7.0";
   };
   pghero = {
     dependencies = [ "activerecord" ];
@@ -3015,10 +3077,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05apnpyyqpwwfa3rjwqn05l5jgj0j9wdp9w82a5gd1vrmd8n1ss4";
+      sha256 = "0cv8r3pmmm6ph2ga2qavk7zmr4yzihj2mzls9zgk0qw1jw3zkzyr";
       type = "gem";
     };
-    version = "1.62.0";
+    version = "1.65.1";
   };
   pp = {
     dependencies = [ "prettyprint" ];
@@ -3041,16 +3103,15 @@
     dependencies = [
       "addressable"
       "css_parser"
-      "htmlentities"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "181x3nk1pz9fhydj7zf5zhg1grglxaiqd249zm3ks7vh432k0pq1";
+      sha256 = "1ahda46gszk3wywlv9hfa9kcf7bfv4jhypz03kyrfbj8zhh6630s";
       type = "gem";
     };
-    version = "1.29.0";
+    version = "1.33.0";
   };
   premailer-rails = {
     dependencies = [
@@ -3078,10 +3139,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
+      sha256 = "1m5pqkp8rdk0bkxxz3bp3vn8pn3bd9a97dkl8wfh1kyplrzdamfm";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   prism = {
     groups = [
@@ -3094,10 +3155,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11ggfikcs1lv17nhmhqyyp6z8nq5pkfcj6a904047hljkxm0qlvv";
+      sha256 = "1wq1fqa52h90hynqcbwf35iydnv4fl03y4pvj0rii4qfx9npq2hw";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "2.1.0";
   };
   prometheus_exporter = {
     dependencies = [ "webrick" ];
@@ -3134,10 +3195,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08znfv30pxmdkjyihvbjqbvv874dj3nybmmyscl958dy3f7v12qs";
+      sha256 = "1fcxszrshl6qw1jgdfk0yf5yrg34ri8gjacznz9ixrshqqbyjp06";
       type = "gem";
     };
-    version = "7.0.5";
+    version = "7.1.0";
   };
   puma = {
     dependencies = [ "nio4r" ];
@@ -3145,10 +3206,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0l0mjvivpckfd1cb9j6lzc72i2z89mn343821z86gcyry8yy252p";
+      sha256 = "1a63p02hgv785rkvkvhrcy244wdyx93i8nssy8z8l3zjn8gy2bd1";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.3";
   };
   pundit = {
     dependencies = [ "activesupport" ];
@@ -3198,10 +3259,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1isfvhl6r55ddxwq8qsmn6zbljfmzjgq5zszjhm7mg1y8rgciv0z";
+      sha256 = "1k0d8vpg160wjnp344wyn3jp70c8paz3nhglrzninihciz8c2dc2";
       type = "gem";
     };
-    version = "3.2.8";
+    version = "3.2.9";
   };
   rack-attack = {
     dependencies = [ "rack" ];
@@ -3256,10 +3317,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b4bamcbpk29i7jvly3i7ayfj69yc1g03gm4s7jgamccvx12hvng";
+      sha256 = "16as0s0hg7a7mhrcv4dpavawxwdiidbcwlj4ai0l0b26mr6pcx8f";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   rack-proxy = {
     dependencies = [ "rack" ];
@@ -3267,10 +3328,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1biqhfhcan9mv06312r27ibw9r25530a7if7aa70wmalfbkq4r0k";
+      sha256 = "0i1cph3n7nr6wlkj63l38xdm1hxk9wlcnxwjjf7klif2q174dxw7";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "2.0.2";
   };
   rack-session = {
     dependencies = [
@@ -3304,10 +3365,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qy4ylhcfdn65a5mz2hly7g9vl0g13p5a0rmm6sc0sih5ilkcnh0";
+      sha256 = "1s212a39z3v1ksgnhvwddsiq2n7dr4cqvzdnq4pmfb00rivx265i";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.3.0";
   };
   rackup = {
     dependencies = [ "rack" ];
@@ -3480,10 +3541,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1i5qp9yqccjr8jq865n3qayknckq6vjv7l7s9cv19p0wfnlp8i0c";
+      sha256 = "0x067q8cdam4kv5dc09iq2nzca8qm2kdl0dr22gc0ny0vj3bixsi";
       type = "gem";
     };
-    version = "4.1.3";
+    version = "4.2.0";
   };
   rdf = {
     dependencies = [
@@ -3531,10 +3592,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sf4909q2mr9z0rpygv94z12b0yamg07gz8cba2mi5k3m448rgq3";
+      sha256 = "02pn63i2r5z44hcfhxbaag9rvqsyznsliivnn7f3dzaw1a43gz5y";
       type = "gem";
     };
-    version = "8.0.0";
+    version = "8.1.0";
   };
   readline = {
     dependencies = [ "reline" ];
@@ -3563,10 +3624,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bpsh5dbvybsa8qnv4dg11a6f2zn4sndarf7pk4iaayjgaspbrmm";
+      sha256 = "0wz5xg8aphjfch52h4996m5dq9cd0v3ms9wdm91bl8cca4d5k76x";
       type = "gem";
     };
-    version = "5.4.1";
+    version = "6.1.1";
   };
   redis-client = {
     dependencies = [ "connection_pool" ];
@@ -3577,10 +3638,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0baj2r8wa6imzfndyz6cj732v8nq02wy7nicfciqdr5zgdfbqlai";
+      sha256 = "0xgxcc17p8h96ns37y4gvjwf4pb5bv90zxa16615lyg644mcn838";
       type = "gem";
     };
-    version = "0.30.1";
+    version = "0.31.0";
   };
   regexp_parser = {
     groups = [
@@ -3591,10 +3652,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fwfw26a32rps78920nn29shqg2zmqv72i89j1fap41isshida9m";
+      sha256 = "0fwarpnqm6b0vy4yx3mhrx12zi0v435d0ywm8q4z1rjp9y0lf18x";
       type = "gem";
     };
-    version = "2.12.0";
+    version = "2.13.4";
   };
   reline = {
     dependencies = [ "io-console" ];
@@ -3639,10 +3700,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0npm7nyld47f516idsmslfhypp7gm3jcl90ml5c68vz11anddhl9";
+      sha256 = "117sixdsf6w6a239bypmjs7cv0hyhmd2x19dfw74qrfsrdq2jxy2";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.2.1";
   };
   rexml = {
     groups = [
@@ -3663,10 +3724,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0m48hv6wpmmm6cjr6q92q78h1i610riml19k5h1dil2yws3h1m3m";
+      sha256 = "1wj9xm15l6ycl07jgjjp9wn41w1b8crn4kiq1x1rnwm5zl6qxpp2";
       type = "gem";
     };
-    version = "6.3.0";
+    version = "6.4.0";
   };
   rouge = {
     dependencies = [ "strscan" ];
@@ -3747,10 +3808,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bcbh9yv6cs6pv299zs4bvalr8yxa51kcdd1pjl60yv625j3r0m8";
+      sha256 = "0saldf4kdq8d6fipcnfjq8bj9hkwv2vg98y6rc2rh4c8jxnz2ky6";
       type = "gem";
     };
-    version = "3.13.6";
+    version = "3.13.7";
   };
   rspec-expectations = {
     dependencies = [
@@ -3765,10 +3826,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dl8npj0jfpy31bxi6syc7jymyd861q277sfr6jawq2hv6hx791k";
+      sha256 = "0d9gs81alv270yxfx8082g6z4f301ifdnzx8hl6mpzv7sfk8qlxz";
       type = "gem";
     };
-    version = "3.13.5";
+    version = "3.13.6";
   };
   rspec-github = {
     dependencies = [ "rspec-core" ];
@@ -3794,10 +3855,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0iqxmw0knjiz5nf6pgr8ihs6cjzh89f0ppj3fqiz8cvms79x6sh8";
+      sha256 = "0c1acydkadw3r27vx07glfldasgc1bwcxairc359hq2a0prpyp7a";
       type = "gem";
     };
-    version = "3.13.8";
+    version = "3.13.9";
   };
   rspec-rails = {
     dependencies = [
@@ -3816,10 +3877,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pr29snnnlgkqv80vbi4795l6rxq3l47x5rl7lyni4h8zj95c8q6";
+      sha256 = "1gpkvfjb8dl2k54886y6m7jw30349y111m0jwib4nr3xgx76lv2y";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.0";
   };
   rspec-sidekiq = {
     dependencies = [
@@ -3846,10 +3907,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z64h5rznm2zv21vjdjshz4v0h7bxvg02yc6g7yzxakj11byah06";
+      sha256 = "1mpzl1c5537wd36h4m1g2rvwbz2xlchfgpv3k2fkwzlv60q005p4";
       type = "gem";
     };
-    version = "3.13.7";
+    version = "3.13.8";
   };
   rubocop = {
     dependencies = [
@@ -3868,15 +3929,17 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rxadw5awrddwh6zzkfsr0qq67h3zpbfingg6i44fpn4x4z8xvjd";
+      sha256 = "1126wzrh9i5zi3443pz45v18a9ya8208911gnkx1vqkzs4l5cryb";
       type = "gem";
     };
-    version = "1.89.0";
+    version = "1.93.0";
   };
   rubocop-ast = {
     dependencies = [
+      "ast"
       "parser"
       "prism"
+      "racc"
     ];
     groups = [
       "default"
@@ -3885,10 +3948,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nw84xk6vc2ls8sxqvyhxs2agh4l0jrws85d4bi3x0501lq8ijmr";
+      sha256 = "1h88a3fy6xn897z85jrl7ghvim5x50mqzdqvbf83wnafqpgcmxqi";
       type = "gem";
     };
-    version = "1.50.0";
+    version = "1.54.0";
   };
   rubocop-capybara = {
     dependencies = [
@@ -3899,10 +3962,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jwcfv1hs9r838zjaz61g5d62k564p47mqw77j7pznmc7196ar3s";
+      sha256 = "15jhizhr01p1598av8439xy1a7bvbwwgmgzp8fv750hp0h5r04hp";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "3.1.0";
   };
   rubocop-i18n = {
     dependencies = [
@@ -3945,25 +4008,24 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0zjby5icpp5r9gqqnfcl2dcpqsam1y10vnnxz0l063h6snnla5kf";
+      sha256 = "01igzbkf7w1ixrqbrn7amii5c0jviw5w5gki0c2y75gs5r9pqavf";
       type = "gem";
     };
-    version = "2.37.0";
+    version = "2.38.0";
   };
   rubocop-rspec = {
     dependencies = [
       "lint_roller"
-      "regexp_parser"
       "rubocop"
     ];
     groups = [ "development" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qk5bx4vg7n17i9475h6dqkhay9m3s6vanq9y35hxl9cb762wghb";
+      sha256 = "14f0cxrdc5syginbn81iwc2g1ni42kbiwjg0ad74yqrh0g7pxqrv";
       type = "gem";
     };
-    version = "3.10.2";
+    version = "3.11.0";
   };
   rubocop-rspec_rails = {
     dependencies = [
@@ -3975,10 +4037,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "004i5a4iww7l3vpaxl70ijypmi321afrslsgadbvksznf8f683aa";
+      sha256 = "12anaszqq9y5y8b4cq4za7izvgdqnmjsqlzqr9n6vjjzk9x0m7k6";
       type = "gem";
     };
-    version = "2.32.0";
+    version = "2.33.0";
   };
   ruby-prof = {
     dependencies = [
@@ -4043,10 +4105,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00nafgqjhwa504xrjv32v0757a2xcvspsia8s7mp4n62nm2yfy8a";
+      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
       type = "gem";
     };
-    version = "3.4.1";
+    version = "3.7.0";
   };
   rufus-scheduler = {
     dependencies = [ "fugit" ];
@@ -4140,10 +4202,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03z48p8asbid67lmlsn12njk1gdb6xqibabyz5na3c94242ws85y";
+      sha256 = "059lvv3qdmgq76shrv9zp54q0xa8g7178nqxpx31hbn3wv3libci";
       type = "gem";
     };
-    version = "8.1.6";
+    version = "8.1.7";
   };
   sidekiq-bulk = {
     dependencies = [ "sidekiq" ];
@@ -4219,10 +4281,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y0ya82s3zi2wmkadnmb3l9r13mbsvd1g63n9mlp8bhb7zqmx0i5";
+      sha256 = "118fdpg7h1ny1fz6kmiyz6gccvwmb23h6bhsi1hdpf7ib4byq8ia";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "1.3.2";
   };
   simplecov-lcov = {
     groups = [ "test" ];
@@ -4234,15 +4296,25 @@
     };
     version = "0.9.0";
   };
+  simpleidn = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00sdym5q3d9zg7lv47mjamzv67z1lfyd3gz9256v0g9gxl5p7jhj";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
   ssrf_filter = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xlpb8y555frl82cx4q2i922mps36mmn0ajk21kpy3bks6wwsgg0";
+      sha256 = "16grvk48dxx5wljmzfcnpmb6a3mrrg0sj4kgyhqwk183dp15plbq";
       type = "gem";
     };
-    version = "1.5.0";
+    version = "1.6.0";
   };
   stackprof = {
     groups = [
@@ -4277,10 +4349,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mhnm73jix2khvba81sxc7580sn5iflkb9kynag1xprsgbrafwl0";
+      sha256 = "01dmdksjn8qainn193786i69q6z2pl0hdxx4hsxks411s9jggw1h";
       type = "gem";
     };
-    version = "5.8.2";
+    version = "6.0.1";
   };
   strong_migrations = {
     dependencies = [ "activerecord" ];
@@ -4343,10 +4415,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02j05i0x1gr80850yf8j497s6vg390ls168x7fqza7m8hnldhbhg";
+      sha256 = "1h6rgsjzgpzybsq5jlwwnay19xid4g19ja13rrs4clxnmmhfb7rn";
       type = "gem";
     };
-    version = "0.10.6";
+    version = "0.10.7";
   };
   terminal-table = {
     dependencies = [ "unicode-display_width" ];
@@ -4382,10 +4454,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "188p735jnx0bxm53ysfwsrxcwvj4dfgj1r10k037c9rbc4bylyh2";
+      sha256 = "07gv4p6czd3n4nmjy9aqdyyl3vqdba98nxs13kk0rqgxcamhrpcm";
       type = "gem";
     };
-    version = "1.6.3";
+    version = "1.6.4";
   };
   thor = {
     groups = [
@@ -4411,10 +4483,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "089pvsdyf8krrhzavqm1lq4yqf79valiklnn290y1qbgf6r2wixs";
+      sha256 = "19d3k8ym9bj9j98zmc0pbjnwqdg4mqabnh8hm7lrdfhb5383amys";
       type = "gem";
     };
-    version = "2.8.0";
+    version = "2.9.0";
   };
   timeout = {
     groups = [
@@ -4440,10 +4512,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gqr27hrmg35j7kcb6c2cx3xvkqfs42zpp9jcqw0mzbs79jy9m3z";
+      sha256 = "0g79w3f7kpfl8nxmlbb6m0vx033x6pybpkx9czz2x0j3yqwl569w";
       type = "gem";
     };
-    version = "0.14.1";
+    version = "0.14.2";
   };
   tsort = {
     groups = [
@@ -4520,20 +4592,6 @@
     };
     version = "0.8.2";
   };
-  twitter-text = {
-    dependencies = [
-      "idn-ruby"
-      "unf"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1dnmp0bj3l01nbb52zby2c7hrazcdwfg846knkrjdfl0yfmv793z";
-      type = "gem";
-    };
-    version = "3.1.0";
-  };
   tzinfo = {
     dependencies = [ "concurrent-ruby" ];
     groups = [
@@ -4557,31 +4615,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ygpikd3hdqsi16gqh33r5al1b9xdwrv2wl3rw210g7iar9vr3s7";
-      type = "gem";
-    };
-    version = "1.2026.3";
-  };
-  unf = {
-    dependencies = [ "unf_ext" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0bh2cf73i2ffh4fcpdn9ir4mhq8zi50ik0zqa1braahzadx536a9";
-      type = "gem";
-    };
-    version = "0.1.4";
-  };
-  unf_ext = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1sf6bxvf6x8gihv6j63iakixmdddgls58cpxpg32chckb2l18qcj";
+      sha256 = "0w4n63aya77a10hxl17my6qjxjr1n3756a2g8vbk0rzjl3as7zgy";
       type = "gem";
     };
-    version = "0.0.9.1";
+    version = "1.2026.6";
   };
   unicode-display_width = {
     dependencies = [ "unicode-emoji" ];
@@ -4592,10 +4629,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hiwhnqpq271xqari6mg996fgjps42sffm9cpk6ljn8sd2srdp8c";
+      sha256 = "04xnl0zwpjjvxipd6rdnxkm11pfhbhhi3179yzv51nqi9dmacyjb";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.3.0";
   };
   unicode-emoji = {
     groups = [
@@ -4605,10 +4642,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03zqn207zypycbz5m9mn7ym763wgpk7hcqbkpx02wrbm1wank7ji";
+      sha256 = "1kp89lja8ii7l6f0bq5vdxq1p3kxr3a2qmmhdc38qdwh6akjzh0i";
       type = "gem";
     };
-    version = "4.2.0";
+    version = "4.3.0";
   };
   uri = {
     groups = [
@@ -4621,10 +4658,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ijpbj7mdrq7rhpq2kb51yykhrs2s54wfs6sm9z3icgz4y6sb7rp";
+      sha256 = "1yv9n69g99wldlx04q3my61jy5cf75z5xvd0n1465vxvxac2wac9";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "1.1.2";
   };
   useragent = {
     groups = [
@@ -4642,6 +4679,20 @@
     };
     version = "0.16.11";
   };
+  uts58 = {
+    dependencies = [
+      "public_suffix"
+      "simpleidn"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1m3q9p2fdndrldvhhnaps5hspq1732gi15d2jskw4xvrig6fcil5";
+      type = "gem";
+    };
+    version = "0.2.6";
+  };
   validate_url = {
     dependencies = [
       "activemodel"
@@ -4684,10 +4735,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z710ndfr9yajywhji8mr5gc3j3wnr0alq754q15nh7k73wgbrlv";
+      sha256 = "02yyhbyzq31vqszc5swaspppgfz1izvyy7n7axyaxn9xq0d3k1cq";
       type = "gem";
     };
-    version = "3.4.3";
+    version = "3.5.1";
   };
   webfinger = {
     dependencies = [
@@ -4714,10 +4765,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "142cbab47mjxmg8gc89d94sd3h7an9ligh38r9n88wb3xbr5cibp";
+      sha256 = "1qkp918ifs95yzjxf12fm9ffi7dhj3af8d8bgdv2fiqq7dhz8yal";
       type = "gem";
     };
-    version = "3.26.2";
+    version = "3.42.0";
   };
   webpush = {
     dependencies = [
@@ -4754,10 +4805,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ij19k6034x0c4hw0ywa7wnk5s912r8aq0hhjss10d5z36q5dicp";
+      sha256 = "07mvc2k0vjiglmz2cr42ga0dyq4xr5hwfv28dnw56zzp6h45qv4b";
       type = "gem";
     };
-    version = "0.8.2";
+    version = "0.9.1";
   };
   websocket-extensions = {
     groups = [
@@ -4767,10 +4818,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hc2g9qps8lmhibl5baa91b4qx8wqw872rgwagml78ydj8qacsqw";
+      sha256 = "0lh79xskkg4bhi4mmlw154darg8am7k9wzp6cjsr90i1g6ysm4hl";
       type = "gem";
     };
-    version = "0.1.5";
+    version = "0.3.0";
   };
   wisper = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/ma/mastodon/missing-hashes.json b/pkgs/by-name/ma/mastodon/missing-hashes.json
index 2cbaed1f4e07..634f6fdcad80 100644
--- a/pkgs/by-name/ma/mastodon/missing-hashes.json
+++ b/pkgs/by-name/ma/mastodon/missing-hashes.json
@@ -1,68 +1,107 @@
 {
-  "@esbuild/aix-ppc64@npm:0.27.7": "ff8c15b43770c8df995a7274efdb1df5553a3264bff0a42a66bc96a07fc0733a6825b4a339972d2d49fc9be9bec4ac2f4f3f072730fdedc879ce4f9cbf0b242d",
-  "@esbuild/android-arm64@npm:0.27.7": "c340fffda73dfcdf3513f900403d582cbcd8a5fc4cf7abd71aa0d4945391b4c0289e4389f51616cebaac63ec652457941e3e2eefe408230521227ae128c35c9f",
-  "@esbuild/android-arm@npm:0.27.7": "4abbbcb6b0f38d345b530148ebf883d3b1b7321a5c31f9c492bf645813e85afb8984c9d75295d779dbe602807b85995d9ff47ab8e8b22fa1bc67b1cbab9c45db",
-  "@esbuild/android-x64@npm:0.27.7": "719956b9b7eb922a2bf92cc3df93f7f476ae37ad2976bc2185c97b93d63bd1f17b031aec41e9d9a7c3d75c83d6df8daa68191bdfa0d02f4dc39b6fafa6999fd7",
-  "@esbuild/darwin-arm64@npm:0.27.7": "aefb157b95bb749ebf0cd70dd39d20c00825565a0fcc248b775b4cce6252adf694bf3e4894b25368652252139bfdc0d08b75d1139a78f197ee58ed8972cdb28d",
-  "@esbuild/darwin-x64@npm:0.27.7": "898b6b02589dccb0a51655c57c407866bdb2ae5202dacce33e7d9b2f35dd117b3245f6393ffd6726373616147c3d12a462830f51da2a5cfd06e0f60cc252373e",
-  "@esbuild/freebsd-arm64@npm:0.27.7": "aaf8ebcd359f1228f5dd9d90ceca51eaa06d91570b27fa8be9da858ee124e37d45a5fed2aa4849320eb256215acf39b98623cf770ae87f0a0d50323d1acc7fbc",
-  "@esbuild/freebsd-x64@npm:0.27.7": "cc7fa741cebc7041643f1fbfe45d99ce870b8ea42e9a67f4d1cf2fddeb991623619d00865427b3d6aa63ae7618f10c5635c4d047859eaba8d5c7f317d7138d44",
-  "@esbuild/linux-arm64@npm:0.27.7": "b1aea26033d1de82966141b350405e1205ea04fa24707084b50992bfc9d0fbf99e0ad83a31ecd8f8cbc01101f3d92f648ce2cc24273c1e8ced573726393f9c68",
-  "@esbuild/linux-arm@npm:0.27.7": "0950f67b72af73de69483363f046d6a50fc85f6491adcfeadcb6014bdc8a1731e2575fc58d6c68d6834cd6be45e0b247a23f128162864e7686accda1ada3a9d6",
-  "@esbuild/linux-ia32@npm:0.27.7": "6247a3b2658de166c69099208c72ba65d8ddc5ce1575f5e8fd05d4570f3a59bfbd6a5570cfbd890e19a24258edd1b7e91cebe75e2acf182c6087297f26bba29c",
-  "@esbuild/linux-loong64@npm:0.27.7": "0d7f9b60a46e95d09889365b54ea0e2fd6e471e9ceeef27a0cc6b77616b1abe275456b50eae94bed3322dc6ee17fedebc3258dcc88a5522bd5318f6def0d0642",
-  "@esbuild/linux-mips64el@npm:0.27.7": "f3732fa442590b2219d2ec7de1d5086cd31682831dfc25516f2805326b4bd9f68a9fdbf3cce876ee764bf47765b85fdf22290b6a09f87a29c9d0c2d4af0a83c3",
-  "@esbuild/linux-ppc64@npm:0.27.7": "df156f801042116c438c9259451e716533adec6b7d7af5c75cf27feec09ee4d941281049bf979dc0bb7a5b73b955d3974ecac4391a97600a4440a4a003b820e4",
-  "@esbuild/linux-riscv64@npm:0.27.7": "76eccec1c7f047075353ef1f908998a0723f367a39aae39608f7978e5e231ea51ae25fd5258d16345567b94b77e28524cba45bc76afa5eda350adc5bda672142",
-  "@esbuild/linux-s390x@npm:0.27.7": "788799f3e6e61efe6ec0a4a5e2d413dcfe57b27518d679a3d5f82265672fe53604a348658bc09b958cedaead008b63ef02e700469aed2a725e79361458901808",
-  "@esbuild/linux-x64@npm:0.27.7": "77c8cc00c2f647f5a04ca6640711c6e83214a8c619aeb3de52fee36c51709d5f44becaff095ffa2d1d40d53d1a792e80a1702193c155614350cc14de23a48e81",
-  "@esbuild/netbsd-arm64@npm:0.27.7": "cffa469f49165446e82f3031d6601e977131fcf619204370b3fad1b2a4a7dbf57d52e26e146cd1550c80af27470fb016d4b519fb74e3e6947a50391f84b87935",
-  "@esbuild/netbsd-x64@npm:0.27.7": "123b51f84b61f13ae916c0d7b1fa057181ded0e510f762acca178fe7fb679041a30df4f740db381afe8919d41877630ccef0a16ded46248820da0af4b967c29d",
-  "@esbuild/openbsd-arm64@npm:0.27.7": "cca5a166f47d125703451c4369bd337f08516e17aa69db17ff6822c229fcd9beb9bd29b2856c0f13d9d441178011e8c081879418f376c002f72c6aeab83576ed",
-  "@esbuild/openbsd-x64@npm:0.27.7": "d9c2ca562e27331124fcddb230f5b204adfadfd87b746d8369c1c3a72fc6f6e7375684cded7ffadab6f785228d80c4a4ff2c6f593f7ce354f6d57f5b4e43c3c3",
-  "@esbuild/openharmony-arm64@npm:0.27.7": "6566b08b37e3faee6577ae43253f163ce5af22e872e30a93c08fc41e5b3525d742366b1049ba87de16c75c77abd6fce002b49b52a5a1898efb8be5eb18d8dcf3",
-  "@esbuild/sunos-x64@npm:0.27.7": "589389cd4be3de5c24bb5820e4fd1f15f665b3be6b0ab6167f435776bb367e32209d6bf477bdba481195fbe515e1999c1e73adf321a8fb8400fe72052a4aef48",
-  "@esbuild/win32-arm64@npm:0.27.7": "519a2c68186c2cd9f548d89f00f5aa3b5f2fa481fd03908d7b1c922de03bf20236d9fc21a3b4e83915d3611471843b41536c97d74273fb3369b2525767c278be",
-  "@esbuild/win32-ia32@npm:0.27.7": "76470f36efe5290ac694e675a799a46a364aeba9a734cf10869769094b8b9022adc51fdea5869c45a8fdbfcb60ef8d787ae652c264468cdc0f4afb3869157b9c",
-  "@esbuild/win32-x64@npm:0.27.7": "b4df3d0c4024f0daf0891075822718dc31d35aeb91c18c4e8ee750be69f35ebd840d184006746dd88eca0e44574e438d5ab81c614605cc707fb79cf45cf76cba",
-  "@oxc-parser/binding-android-arm-eabi@npm:0.144.0": "b927b92c82c80cfab2f5a61bbda01b4bda27bd958857d1c59ec49456393933ba361075df82595d03730b9c662fc5a6386ad2a04f265957a8d62110266fa35f96",
-  "@oxc-parser/binding-android-arm64@npm:0.144.0": "a6a02afe4a957f4ae9e6dad599e67be9fe0ad20b3a1d1e239b14cba80fc0965db1090b5b4ae0614a91c360b044cd9cb819a5d9f5d48a5ec699119f0bfe9ceec0",
-  "@oxc-parser/binding-darwin-arm64@npm:0.144.0": "dd8de7ee3b9ba2ac19ccf6ba32180b110023afcb956b2029b196860066b1c34d895d8579583b979f4b25e43ffb14e9c240ab780b34e8cb0736e8f4ef0ba23295",
-  "@oxc-parser/binding-darwin-x64@npm:0.144.0": "e71f98ea3d8e8b0228eec46c515c8f0dd6fb48d91b54c2a5a930e9b8ec264a1a2d75cca5ca05779d7cde22dd30e942fcf1f0472c7bb9ea1e56d07a732e6f106f",
-  "@oxc-parser/binding-freebsd-x64@npm:0.144.0": "9f3886e187591839a91f0c9ee27ddf30770f5570b832fb157bc710035cfe55ef9c47b62cfa03dbe9454175dd88da910c5492be7366f3f7a2b5df10b5a4020e90",
-  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.144.0": "64f78c8595b5fe0b2793f8b28b53a2ee424c3dee3a44552d2cebe842a9f74e87e1a5677af708063887c1f967e257d60c8cb1d47094d6d67020a2609ce6d08135",
-  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.144.0": "de7f1b43582e324cd96ba9477ae0becab0fc9d965c81443be2844da79f523fa16e674abc8a6c7d79ee39256d8684a91fb5469a63dd07ae6531961186cdc9dfba",
-  "@oxc-parser/binding-linux-arm64-gnu@npm:0.144.0": "556778b2a869c29da68c82c28de6bfe7b428cdc77a9f7df049e951bd19c411e75c2d81d0275256fa260d587d182231bbf42c02bd5ae5c86d5390fb53b694b746",
-  "@oxc-parser/binding-linux-arm64-musl@npm:0.144.0": "b996bcfa2ac5abdf8c3c0d858b66ab103cc128e24fe013e7305ddb6f95838d34d28fda41c91c4f2baec4f45ce199a9ae00909880aac577e7a59d0af6058d3cfa",
-  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.144.0": "6f8e7064e02a67ec43a40870c074fd9773ff84d567e464cce292bb2adeba874390b539691a7bcd641ba384282ae5fb52c74df84b566cdaa3fd2117e770d870bf",
-  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.144.0": "7578aa7c7f88fa3dcf824b800c40a0b5f3967aa263d106a41b08df244fd815a1566dccf74698acf5b228a8af3fe3e8e6425748059f3fa09acf82a5c39c7e95d0",
-  "@oxc-parser/binding-linux-riscv64-musl@npm:0.144.0": "3c1fd146f936b291a54698c3de95226d9c9fc848af114b1a31aebc74342299be9296d52691123b4c3e04eca898f4b6b149a7ad119a51cdca2b0b04f6824fb5b2",
-  "@oxc-parser/binding-linux-s390x-gnu@npm:0.144.0": "b39999f91b5caf6273e6f6f25f79fb0875ec0af13c06eda638470087a2ca037b9df341f2429e33f9ee481048b280878ff8995abd0dcf9644e5341cc0f9d3f299",
-  "@oxc-parser/binding-linux-x64-gnu@npm:0.144.0": "d0d43845ebe0288e921da0314d8f02163258ab4045b8a1b2e099adf4ae24237126709348556a5507d56ae5da6d29d2233c4d4c618f92fa0dca3b2b97ea414856",
-  "@oxc-parser/binding-linux-x64-musl@npm:0.144.0": "1271ce9a60a3c91abfa8b37f17a51bcd59151629ddf86215831beb8294f28fbc8d4dc88d7099b700047f60681ea31f3b2c56c5c4929948a64deb47c746ab8994",
-  "@oxc-parser/binding-openharmony-arm64@npm:0.144.0": "409e49bdc24e442902afe227c48a71f83443cccb1780f2656a3cfc64c2d82ee48e778b384de8718643ec67d57be140a4936a7f00674c1fb0456b6b6537386428",
-  "@oxc-parser/binding-win32-arm64-msvc@npm:0.144.0": "266299bcd60c2fe8d45548e1ddd1e5c4aa64b1a848a04e887335fa4df93e1b301fc77f5529de903ef77b03ce13d06171e1f3233a3a2c64edb1e6c39edb8ce522",
-  "@oxc-parser/binding-win32-ia32-msvc@npm:0.144.0": "1ac48c486d0c89424c7c20ce5fe41f5d7a6ba7263614fb2ba1fff791cff7a2892b3a8bfa229633d077396c54d21351b7fa311c368eab05b03003454d96e7c53b",
-  "@oxc-parser/binding-win32-x64-msvc@npm:0.144.0": "6bf6be79c841e1d57cf43f9040a20782585945da17d093e17581bae0a4beb1040cf4499ac4dd04cd560433efd7837550578715b8b1ec3b80cb8f05a648f0a4fe",
-  "@oxfmt/binding-android-arm-eabi@npm:0.47.0": "8c6093de3486fa25dbb64c832a8020b521116c550216822b3ead18c42e2f770bbd1e4fb9fdcd32b20aecb4c49c987d0625bc9e209e043cd4a55b593a1dc44342",
-  "@oxfmt/binding-android-arm64@npm:0.47.0": "ac9c7fd4ae638b2f7a4beb9c656e5e9ae6cecd6e64dff9d4e0588762a499e2e6bcf2d09b5711ab92ec071b3754e18b303ac5bcdbe6932e7c1aacb6d49a7d8726",
-  "@oxfmt/binding-darwin-arm64@npm:0.47.0": "48c212f8dbe32fedf44b721174463f763500821efc172a7311a53b1012b8b919b8597e212aabd74ff5c69e0355c2e3415d2e033fdc1fc731945fc45810000d48",
-  "@oxfmt/binding-darwin-x64@npm:0.47.0": "65f95c5615efbba9caa4717ba34a74e98ed54a0f656161752f6fd57837989afbd9cf3dc20074d5f35ed25f99c5b645638c84e58d0f51646db5dea95c95fa4a12",
-  "@oxfmt/binding-freebsd-x64@npm:0.47.0": "1fceb64e6c868a37b8bf7cfcb037b07168f0611bd000bd7fa216dc164999882e201c09f7aefd08e874e9d24e8a6ded10e7158c11249caa6f8567487ee39fa3b3",
-  "@oxfmt/binding-linux-arm-gnueabihf@npm:0.47.0": "d9f5db6f7528ac7df3faf81c9963b069ac2242356e71e541a13cdc8a4a569beed6e209d0fc7b3166cfe26acfc2c1036e2066e71960d68b4d3393d6c42d5b9bf2",
-  "@oxfmt/binding-linux-arm-musleabihf@npm:0.47.0": "9aaf0f065f6ca82c9966f414d83d9095f2554b7cbe873b7122eac542bf4874aab73f8670bdf0eec670f25bdffdcff1b03e4faf8f46d25ddce87f7c226332879f",
-  "@oxfmt/binding-linux-arm64-gnu@npm:0.47.0": "8f3a562d81e152de381cc3b136ca1381ecfd4c18165db17bc7c703090323596faefbc7363ef5ddf30ba03b935319dfc7391d00ce4fd46c3663eba57ac9618d9d",
-  "@oxfmt/binding-linux-arm64-musl@npm:0.47.0": "f497e7b058a0f78aeff46508a480d03c2306706f6586c5b4067bd08fbf0b3446e6e9e60386ca9439a34dc9aefd19872b53bcd4896ec1667ce442cf6d9e3a665d",
-  "@oxfmt/binding-linux-ppc64-gnu@npm:0.47.0": "89d0ff4a241537acfdc4c39c70489e2199edb1f81c218a473daec9686a76087b08ce15e29673470fe253010dccb3d7523ec1d7932d9764b8ded8e326f689e144",
-  "@oxfmt/binding-linux-riscv64-gnu@npm:0.47.0": "25aaae28128b2c78027f8c9002b0a7938ed47820da0c6ece2194786fb226cfbf70a081e8ae7b2b6240a418c844d22f6588f97b9babec0db559fd3731fb3be317",
-  "@oxfmt/binding-linux-riscv64-musl@npm:0.47.0": "805c8f46fffc3ee2e257cac8c72fa1b2324ef0505f33a400ee4c7adbba3133796bb1e31e63a3ab7f348faaeb532bce10da252161a10ae033c755c201053bd234",
-  "@oxfmt/binding-linux-s390x-gnu@npm:0.47.0": "e36674a39b5dc9a206b784477acf534112b2476457b484255416138ec0ce98733139f4ee7b44981021559c98e8b4a717ad19f5b5471e4cec06647c086028b2e7",
-  "@oxfmt/binding-linux-x64-gnu@npm:0.47.0": "089fc7bf49db9b50ad6c063cfca5390d12670cd3a3536b1c46a11a643a3d77fedf13a7646ed368ce2f0462484e0a248e96ef9997e06d992a684c7a7bde2f97c8",
-  "@oxfmt/binding-linux-x64-musl@npm:0.47.0": "e437731a19fecb379143f6fed7d862dd19bb721dc5190ffda707431f6de2ce44ca7f9d217a046cd0e70c31d2e3c1b95051ae5495a80c5142fc28922cd939ff28",
-  "@oxfmt/binding-openharmony-arm64@npm:0.47.0": "529ebb6bc9f8ff1fa7b5c6a476d260557172719839ee1efd28967f275c363025a85f6cad75f33e2ec88c139e88e0b9527ca2f3477ffa474b6cbab4900d69b242",
-  "@oxfmt/binding-win32-arm64-msvc@npm:0.47.0": "8de18898b3c5a8ef8f53aaf6471d928da30f5ffe2d65b34e88407ae81934afddf2f7e354c51af29c5354b9099e4f3d2e52ad2702d7a2a45fc21d4a889ca4ae7d",
-  "@oxfmt/binding-win32-ia32-msvc@npm:0.47.0": "a5ec49b5f47c6bf1805d08b566d65f00b275005268f9c19bdbc03cdec0977d4bdbe547850873f7d26b9eadd9b728965a58b477f4a46e2578ce119f7b18e8c8ea",
-  "@oxfmt/binding-win32-x64-msvc@npm:0.47.0": "5936d0d84dd9316ccb237322db6f7c19a5c29ef7dac00d237576924e917b9e35fb711f671c564dd17d31872ccf994e4e53c478981973e1fa8d48cb467182f406",
+  "@esbuild/aix-ppc64@npm:0.28.2": "532f5b55262aef55e92cc60014f5dbb016122d84c85a5369d715035f1d18e47d916a292cb63673e52aca3c463b3829ad6adb257d5f7d7228a6fb55ed144fdf00",
+  "@esbuild/android-arm64@npm:0.28.2": "3cac1f07c479ac5fc35406e208189734c997253a1cbce64112549ce766ae884f10ea5b2bcddf9932c8f8f61f7eb7904c74f49444c4e58d1bf9e76d389227a26c",
+  "@esbuild/android-arm@npm:0.28.2": "e72d53f09d78b28cff55dbafb5635fa1c9327047cff9218991be2869f2adcfbee9d405109b66411ca2b6501273002ed2c41e2c82c985aec72b4dd6ddc755090f",
+  "@esbuild/android-x64@npm:0.28.2": "a42c252316c4750d622781e313065bff9da6924a98fba8e9e70aacd043387bc445115bf2d0dfa8176253ab7033e40597114b86c5794135aef9d96bfe2058e799",
+  "@esbuild/darwin-arm64@npm:0.28.2": "eaddd98934ea667dd0573a87376a77ed38d5256e8976a9f9d2612c22d795b08dc08015fe5b57dccca67b91578a7defd27bad1864a6feb4b39e1773dd837033a6",
+  "@esbuild/darwin-x64@npm:0.28.2": "7e10c00ebd47ae17987f09f0c95e7a98306f9fff19277d9755e2d808c4a83055a624e9c71b8672dac4373effb0f20f3548e877a2f2b44af4de0af72c036cdb0a",
+  "@esbuild/freebsd-arm64@npm:0.28.2": "f17cdd3604a23e9dcb486a80fd4f197f57d9870e78d9c2b255a0b74bff3c624b4811dd9b18db0be43543c99d503069b51932c16dc70d001672f8117905f3e514",
+  "@esbuild/freebsd-x64@npm:0.28.2": "e01ca12c86ff619cd3eae254ace2c8ce49d11cd879a2e77db1cc4e4b1419f84c8f9e887e6607f41349169fa23825c3406559547b95b2fef3f422658f028da4aa",
+  "@esbuild/linux-arm64@npm:0.28.2": "2a9c1a66a43bfcf36105f7dac5f9c169237b3b18463d822d7278c52b8414483e66f9ea669f8c49dab39af2dd91dfefa8c93943fc7e91c770d44dda09f6824923",
+  "@esbuild/linux-arm@npm:0.28.2": "5a913524b3b36063d37af3757f8b74f3b8528c82949c6595dd2a951650d5b69f04552362c3e32b546e851e84129df2a311815844efbf37b60dae47f92374c998",
+  "@esbuild/linux-ia32@npm:0.28.2": "e68de896188c417a0582117919b1bed47b2b235358ed1836fb8c17a214afb178d4f54dbdbe724eed990d8d2d2c1c391088cfd6637cdd0432062d2c3981b49213",
+  "@esbuild/linux-loong64@npm:0.28.2": "1adac09caf8ba573fa2fd4eaa34e720e439df0d17d2805d5c57fcafc01ab9e94a14d3457eafbe306629cd027028dafacc77e25a4f2730ae0602664ef5ef92695",
+  "@esbuild/linux-mips64el@npm:0.28.2": "6ce3422c183387a9126138f11d8143cdb94056658e4c007168e7801d5bda1947500fc9b6f671416e68e13afb762033021ec76b16fbdb9d75730593784d5b0229",
+  "@esbuild/linux-ppc64@npm:0.28.2": "4d772c34b72c5a5f35635204dd630ea560fc5a4ac06c5c0de247472adb8e6cfa170da0de9cc02421608d6c36463826097ea5630c2d66964ef4d49b3e7d918b62",
+  "@esbuild/linux-riscv64@npm:0.28.2": "3b2c61ec50b9af8079e72ba68cd130aa67113bbb039ae0bd07451ab34ca07cbfdc7175fea4ed3b8918fbce36f5a49056d8c1683f36e66aa3d884f4eb0159c116",
+  "@esbuild/linux-s390x@npm:0.28.2": "ee2520a6dee59461cd71f94b5ffbf238283e850defdfe4c25cdee3600e8c728f88d886233d92f3cac2371f647cb519a62af30899848ff0a9e4df3525a85d00b5",
+  "@esbuild/linux-x64@npm:0.28.2": "5e2ebf6534f2eaba70d67906aedc59ae84d763b07af9738a2a45adb44bd51ec2298dc94d2447e9d60dee8f6e2d58e137bd0f7e53435436f123bda1cfcf2fd0ce",
+  "@esbuild/netbsd-arm64@npm:0.28.2": "f4559f1abcb85732d71b6f123555eec54373cabfc2ed7c4d56ea9c10b6c262d30f1a1867ddb55e1b6f77414ee85594768e3d243f9d57eec09c72b67d6a37cd4c",
+  "@esbuild/netbsd-x64@npm:0.28.2": "852010db3be0e867a556f156f9fea93f33d9bf2b53164a584d212cbb972fda18b6f094f7886f08b68c66958909dccf3ef33e5f70cfe6cc71cc17ee3a92015ad0",
+  "@esbuild/openbsd-arm64@npm:0.28.2": "cc528c9b126d8aa3633faf07f796b9e380d85d309f5499d3f075a9da86a60a2a61c73f42dcdb5577442a4d9af07d22ed7f6b844665c1f6373a15730c75b68c90",
+  "@esbuild/openbsd-x64@npm:0.28.2": "ede88d45016e3dd3c77a49657c5608feb1331bcf1e0b7bfb2bfd87d07b687e5d687ffce962ac7e55a5a29b83e5824c91611406e3cd9317b6efed53b6e8f442bc",
+  "@esbuild/openharmony-arm64@npm:0.28.2": "7b8b3c8baf73151a473878b9d40fdd87f86bee4a9b28325f4f0ece236a0f98fad7b393d1b5f12268b7c122fbcfb3872c1467cabd4745cf8698a78b60241138cc",
+  "@esbuild/sunos-x64@npm:0.28.2": "f70b672bb0c8179d92e87077fcfea60b0971f8071830f574c85ef1706a6770deaa31f28adf3c1a08506403e9735d81a4e28e5d2ad1c3cbc15af2433112dceb4b",
+  "@esbuild/win32-arm64@npm:0.28.2": "9aa6841164e80b4d77fd267a9cd160be46586ea561fcb6d99507989856682dbdc007ab2d3c320787ea50ec0a2c1802395dc6c3cd4b254eb5ddac8a3a7705c319",
+  "@esbuild/win32-ia32@npm:0.28.2": "51d216d2a9cdc1ae2407ac88c4ea02be5b5cc9c618cfd846946b5691f9513de762e6a718222c3de02b14426b4939e040c98de7d424994837bed6ecbb1347b9ff",
+  "@esbuild/win32-x64@npm:0.28.2": "b109c1080e6ff5fcd9da0c61a6915d296837702234609b737284c01c38cc3a245caa351702da27114ae9cd17c4a577a5674375c4138269f63a578e46f6686066",
+  "@oxc-parser/binding-android-arm-eabi@npm:0.127.0": "945e01f64f415992639081a3dc19aa5919f45e69c38298e20cda23c1e8bba26f79bad55e6dd6190a43866f363dd275970b71843ecf8a51a360cc8768f5900da0",
+  "@oxc-parser/binding-android-arm-eabi@npm:0.159.0": "1a9acd587875af692b6ec49f807e595488df93ace385a9caa07139d8e00e2a5dbbf4c051ebbd0ef059c1862d28cba240b48c25e250188c69beb9d2794c944b6f",
+  "@oxc-parser/binding-android-arm64@npm:0.127.0": "f28a90adca64bdabb7e5991941ace223559acaf5ec134fc6fd4f983979a660eafe97b1b03139c6608640e3b37d5a0225684fb49efc38b97486acaac2ebf9f3ef",
+  "@oxc-parser/binding-android-arm64@npm:0.159.0": "25470becb08925683dcfd75b0fccf1c786340016037c711fb3be97e0ebb72e7c4b904b4c116e004cd36361e0eae511e795f52add55831e172778a0770546e253",
+  "@oxc-parser/binding-darwin-arm64@npm:0.127.0": "490d39689bb179a1f21b6e2230fe877fe6d62520e84d5a673f4d7c704c9a95bf63826bce15208ebacba172bdef0d5fd189b87eb5556de1b9fbf12944be183c8a",
+  "@oxc-parser/binding-darwin-arm64@npm:0.159.0": "6ead13af5103ae873fee6fca3fb8d015746c58edf5a0eb7e4fd15adccf7a897352ff54e22082c4f84985c317492298fef4783f222cf060531423e8437b4276f3",
+  "@oxc-parser/binding-darwin-x64@npm:0.127.0": "8e1ad7af46356aca1d43627e94c9a72d35328a5f66dc184a33bc3e28a086f4ad2b70bd44f097eff6a6b52ab94bafe0e15de396f6eed01d0beee7bd1a45e98541",
+  "@oxc-parser/binding-darwin-x64@npm:0.159.0": "cc0ace3e729e88336f5acef796b48bc6c61cb357393ccf5c7335317c1fb1edfba30a02a3823bac948b5598cb03ee36d4cb6d0f3bac6211c0a3ab4e95739efc4b",
+  "@oxc-parser/binding-freebsd-x64@npm:0.127.0": "7eabf352fd03452bb8f853c7d92581705ddc207a31797b2649f364715b5818d3fb86512bca5a1dd6b3092f0690303f92c240d6ca1738b7a5e27992c08f648cfb",
+  "@oxc-parser/binding-freebsd-x64@npm:0.159.0": "9fc07602536afcb37d3f12a9e4b9dc27e758a4edc11c1b620e2c40da22e48e08072332cc27206a2ad8fda5ab8527bc9f1eedd1ed6ebb8bf2198d28dc6d56324e",
+  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.127.0": "98edb854fd3c30e489237fec6cda7c1e46f0961d1b738369fec357b694989d95ff5ca20b576c835b7af7084ff703888751c877d46862e5745ccaf9e6ac226a0d",
+  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.159.0": "a578eaaa54c19ccd492e29a17fc1a777df226a6dadffe17ed2ebdcc0fd0ccb21710939c1d0ccda89013a627c98e7694360978e593f296512a99e7260c2980591",
+  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.127.0": "d4a19c2d8f943c341e452e7ba8adf844998f87ed4ab501b473a05719fca52282bd133973f26e07fee28812963d39cd199702faf424a42300d4e317149079e84d",
+  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.159.0": "be7b858e1df82687d5de07e40f54b479c59fd606d4821f6b9925f4c916974481ce0889a9f071cc55e37f356594688b092a076d9c29448ed1b13fcfb18dbe35bd",
+  "@oxc-parser/binding-linux-arm64-gnu@npm:0.127.0": "d818144ea9a661d54474001e750a501cb5e12460e22d4fb3f1c46506282ee9689a682761e07f4b925d2349fcee2734fa50b6655ca7f519c4ad9a055b0c4dac89",
+  "@oxc-parser/binding-linux-arm64-gnu@npm:0.159.0": "e1e5af83ec30ea5b37abaf60bf7cda5bbf28ba90f27cbf5dd94604693665f8836daa2d623ed64dcad266a05c332d737dad5cffea27e9fb6fd02ca2644271450d",
+  "@oxc-parser/binding-linux-arm64-musl@npm:0.127.0": "f62825639af42d6be5e4c7a16576f1e23f4386b7db222dec59e320c0c2ccfdcb6efe45903a2969024f14c15f173b174d969473af9a0773cf25c07fdd3bfa4e31",
+  "@oxc-parser/binding-linux-arm64-musl@npm:0.159.0": "709a8391e8eab6e5658f83aa9972e482b9f7295a8db36d9de9589154f0e6166ec1f287923c2153d779f1ba16597b117e92b1fefbbab4695a34ced8217b08f138",
+  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.127.0": "e635b0adb9e26bfce5209a87f2b55137ccb1e0d95208e1fd36bc1f0735fc3df95f8a99e11ad9d9ae621031ce21dffe583aa01c40080a9f57b466945306878e83",
+  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.159.0": "c0cf40ac4b19c22d68ee2cbd6c808d2fafd668600770f8d9442824a9282439ee363d03fd212611a3527267d4781c5a5a358dfa4df275f6215106f37bf08bdb9a",
+  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.127.0": "bd16bb323eaf46ed519a583dba0a4b1a5984f65ba19d3773133476a7bec6985e6490efffcfd4d5f711c5acb7e201ffc5898b56ad7fa619cf884990514264bede",
+  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.159.0": "774bdb7608c824f0d96ebe951a2c5607aab54f8e697a0baac2bf73896715e90f8bbc0169575c7537fc9114d8dd98d1a6c441fd817d450398c298368846b542d8",
+  "@oxc-parser/binding-linux-riscv64-musl@npm:0.127.0": "dc38d5b6c6ebe40c2f45ba59c1fa175f9bf148c274c41b0fea39311756e7390fbc25ad1f2399bbb9a2a12f1c2a8d4e284055a12042b6ec90b08d79e579afad33",
+  "@oxc-parser/binding-linux-riscv64-musl@npm:0.159.0": "af1b14548041458af2ee3f6031424e116dbfb810e6b40581840f23365f0d8ac3ce1e422431399609268dcc8608ae8459dc8e266294a4b57dd3436668fc62202c",
+  "@oxc-parser/binding-linux-s390x-gnu@npm:0.127.0": "a6e6f9c0de7b62087e3950a16b8c6f74b0995e0599a74eff0044b770dc1509e7f390c837f58ef349812036c2cec145cff5ff29800707123813688cbb632b3565",
+  "@oxc-parser/binding-linux-s390x-gnu@npm:0.159.0": "639102f785a59f89233b4bb791c4ac26d411bf8585fc5da22d06b9d7274031b72638000717f1b47d3d63449916d718638920a735018ec0ae3cfc9a22e171dd98",
+  "@oxc-parser/binding-linux-x64-gnu@npm:0.127.0": "2eea74fcd38d5c2cfdece401e9e8d2099f660266a2efd01603f85abd464aed1f28f77af8951655b2173bde8446da99a0657e7f531af93c941d6e2c851cef093f",
+  "@oxc-parser/binding-linux-x64-gnu@npm:0.159.0": "9262fe5aae9a39c58941734564ff3828383845f45806203f3a55e556065248c51475df60a1f5642048af9bce3b00e07e3a0bd5b0a0b9187c1a8103f25513b1b1",
+  "@oxc-parser/binding-linux-x64-musl@npm:0.127.0": "e746466aaa1f7826130337d83e6b976736d780c59c12c43b5ca4710ad6a24439341e9d5aa58d705d6f6e0618296daf7f422f24e260b3e5c52f7cd0d916bd7ddb",
+  "@oxc-parser/binding-linux-x64-musl@npm:0.159.0": "449e5548367abefa988bda16784ca532017daf201d87d93a7bc165fa93d431c41081f5b979c10e93c05466c7e6267f94c610c2327d55e2ccd66ebedf6aa94fda",
+  "@oxc-parser/binding-openharmony-arm64@npm:0.127.0": "5a00e6fcea62d4cfa3993e8d1f4a7f1bc2d70a80f8ac5bcff204eaf820124529194517e94937a3a6d0c28844cf713e7629c0a57cdddd87e0670c786c1890aa74",
+  "@oxc-parser/binding-openharmony-arm64@npm:0.159.0": "8605b3e30e3ba75fb5c961fc8c3402117ae1b7264a9d7163f9e042d842929b100a096508a6550071e7973bc8e56b896e617a24732489ae3be049a4e03d32935a",
+  "@oxc-parser/binding-wasm32-wasi@npm:0.127.0": "0679729f6bb75538acfda31258110ba0c7c60b195ebf8f0461c1f412fe8cf8a423c35eb107f184e67f3160c44efa32c705581a4014be050feac652a814eb9376",
+  "@oxc-parser/binding-win32-arm64-msvc@npm:0.127.0": "410ccb3fedde21efef8713198be39e7ba6526509d1328801b52c76e911af3412d1f214aea3609aa828bf30ec8a05e811c82e383da8e6cc3d670415cf17497db8",
+  "@oxc-parser/binding-win32-arm64-msvc@npm:0.159.0": "85c665567b0ac8737d249f394b3c9a18c4fbf8e649e31ad3175862c27de857f6fd6c75ac667ec34215ca9740301caf92d4f19a4cf3f5b83b0a43c79c3e8821bc",
+  "@oxc-parser/binding-win32-ia32-msvc@npm:0.127.0": "86b35f2feea4b23654bafe27b9bbe77194d4923f73f4254f813bcf14de5f12a09ce67e7fdb93b73944c9b859a0433128f3df2ef3fbc56f4c486e99d393508f0b",
+  "@oxc-parser/binding-win32-ia32-msvc@npm:0.159.0": "4b153819bdb9f98b41eb8a39342c64e14ad233705697553c3b032439800bb41da7bcd04515220465cf8063cacdfcf0ac3d1c78c765e9b2b5dba37ad3681f7ec0",
+  "@oxc-parser/binding-win32-x64-msvc@npm:0.127.0": "6993c90d54ecfca7b5fd5a2a6f07909d53ce553b14e55dda739550e8dbc1a593c49f23792063cce95bf286bcae4f67624d0d9f014e28eaa700a31da185f2127b",
+  "@oxc-parser/binding-win32-x64-msvc@npm:0.159.0": "a730861ea3c5a123edbe0f415dc9d48090ad1bf481b6cc257b786b85085d731d17327220009e437ed12e5900d0101393043c20806e6ae276b148bb8bf9dfed1f",
+  "@oxc-resolver/binding-android-arm-eabi@npm:11.21.2": "911bb962e081cde609e140d9794bdc45e748b288993c348ec34b8c69d3051ae9be5b15d537b87e4079026210546c9c31e5c3b611232edd6cc42153453f55c107",
+  "@oxc-resolver/binding-android-arm64@npm:11.21.2": "c381d950c850823791e7f783fc8495078c0ce995fc71d39eddf326251bb8fb842293b38b6f85ef3feabe1d538d4accf762edb4811cf7c87b8073bb23541c9630",
+  "@oxc-resolver/binding-darwin-arm64@npm:11.21.2": "c102137f6d8bd2f41532c605478033d47ec9c6dcdb749d94308c11aa712f8282813355a96c277cf765de0b3356e15580b387a905bd593667c4077b17e5c1e14b",
+  "@oxc-resolver/binding-darwin-x64@npm:11.21.2": "d0353f8ea85983629e014cf793da5177155447f9061151e738dbb79056c5d2bc38ceb79dfeb6f7ffdd652de98a3ea9616e09d17d5d3f4b014ea5cdb725158655",
+  "@oxc-resolver/binding-freebsd-x64@npm:11.21.2": "3a1eb6dc967e8e93f5aff83dd9a96e879b974d60918dc07db73bd8387c44919ce7c4fe6ddd458bbab5d4a01aaa40eb05655b74a37d44b2c58e659800809d5c4a",
+  "@oxc-resolver/binding-linux-arm-gnueabihf@npm:11.21.2": "f767138ec111799c134cb8942193b8c486532f214774f04b9fcaa2ee79648a8c1b8f06e6bd53d31ad8550b9e5ae29b10174f0f67ba5e095bc81b6a017d630f18",
+  "@oxc-resolver/binding-linux-arm-musleabihf@npm:11.21.2": "531577a9dcbefb946f59f93f2b9cf0213dc0e4dda6c7eea8fb5acc26cef6239819146cb417ed80093ab3010f8075156c303bce8877ce638d490f1d9fbd19bc8e",
+  "@oxc-resolver/binding-linux-arm64-gnu@npm:11.21.2": "209f5ebe88608fc6a4ec812d2d0be83094101bdf3a4116ce10d2874f74fdecbd21159c1bf39674d68f4e167f42da4dcbc5bc338311988bf36511be4fc103d392",
+  "@oxc-resolver/binding-linux-arm64-musl@npm:11.21.2": "582512e5966c4f390c34e911e361964d1a68490b588dc94ba2f4ace4e7ece2e363936de4cf810a0295d0c25cad806d8a7b107aa9eaae259b28dc8dd5feb90fd9",
+  "@oxc-resolver/binding-linux-ppc64-gnu@npm:11.21.2": "80737df8cadfc431c8c0ed0363fb2bcb0f56ccf46e1aadef254ecc1cda5f850c2a748979bdee9126319ad96b195afbe436a2d78f5e1a1afe7771baf80dac78de",
+  "@oxc-resolver/binding-linux-riscv64-gnu@npm:11.21.2": "7e676297123a5c256e4f093fbefc6065cb11fb30d5261dc938bb6f063da8a27a85d407f3a9529b6c507c324f3f424301add55ad0cf69b2a38cb80417562697f7",
+  "@oxc-resolver/binding-linux-riscv64-musl@npm:11.21.2": "9978dcf19d7d60ded05dd54e6e41c1b8ae6863bb7285ace2477bfdfaf7bbfb6fb19e22e1ebd3272ec8a17c4c9a29d247970fca1fd39f4553af4bbd393cd02693",
+  "@oxc-resolver/binding-linux-s390x-gnu@npm:11.21.2": "e347a69c382d9433dc8873de54605e1641ff677d6b5ef93c748d06563b3695d09b83a8f60c8cbf04fec0bc244cc08d350b46d2bcf8fe0570994d08a70352362b",
+  "@oxc-resolver/binding-linux-x64-gnu@npm:11.21.2": "2d015f7027b4f26892c6bc2c61a9b94ddb4c015a397117acf00d8d4ab9a507c2b87bc415fc182e9c432bdb0c45726328aa15e31506231bd9289a020535f47dc5",
+  "@oxc-resolver/binding-linux-x64-musl@npm:11.21.2": "0ff44bde36b2dc4e80a340c00673750c3a1f054841e5377fe05744f5c38648df82cc5a7ca83233b67a42a1a2cac206a4c1458abea708103b59b05d6d8582f10e",
+  "@oxc-resolver/binding-openharmony-arm64@npm:11.21.2": "982f9183fcc5a029e6a731f10c954af0e37eb42b4e7359b5652cac01fd881e97f3398f4632703faa97ba5d00b96c62ed926c4f418185a92502737f0de20e824c",
+  "@oxc-resolver/binding-wasm32-wasi@npm:11.21.2": "7720df9e102a768d7808095d58ac83aefb80865da98420b4c3ca602314dd15473cc34fb902ffcb18f821eb4312f3c0ef0894944c05128f19e3fee2761bc5bb58",
+  "@oxc-resolver/binding-win32-arm64-msvc@npm:11.21.2": "19f879349d9b4752ffafa8047da28e348ae674a7076f375f43cc3e31a147f148851cea357ec00fade2cf8dad6d6e0b75652a25e41435dbe38882cb2afa62062b",
+  "@oxc-resolver/binding-win32-x64-msvc@npm:11.21.2": "a3a42d8b201e21933496d2a0cd7188484261fd7355ca58d8dc0d4904b1fbaa4e943764e74dfbcf04c084847e30b17636fe955ba023e8d4c83e12da369913ead2",
+  "@oxfmt/binding-android-arm-eabi@npm:0.70.0": "f3aae5cb2dfb814af4dd09fbc2efcdbeb60a5d69570fe121871eed5b620f5d5fdedeea9086442835e0598ad3f36670f949c1169d42bcedf0f0fd2775dca72c81",
+  "@oxfmt/binding-android-arm64@npm:0.70.0": "d0b3e1c7930f0d7da8e654a2c19e5ee87d36ea1403522380426527d840992336090d4276eff7cb4dd3f7d4abaae614a35784fe801bfdee938f50a2744eb344fc",
+  "@oxfmt/binding-darwin-arm64@npm:0.70.0": "2955b64f114f31418a59df0f71f56c5251b081e28462f94490e3a1580ba2e12e9d30e2dbc4c5b94ce2c87f0395fa912aa0225831ee2b72b0d55c74edefc67941",
+  "@oxfmt/binding-darwin-x64@npm:0.70.0": "a7dac0504dc44c47a1a27c98d6941fbca7f71c94ceb8c8f71f8bfcbbcdbfe112dd18eeb8c2ce8aee333dee28b30481fc6a412ea20323a75502b0ee76473e9cb5",
+  "@oxfmt/binding-freebsd-x64@npm:0.70.0": "8b67a0a46c4f2f6afd3f55213e904ecddb1c1395ea6efa85c2c26c647c94fd9744ec8be102cefbc7298e721e3680465d4df83d783d59350355bdea893d1cab9f",
+  "@oxfmt/binding-linux-arm-gnueabihf@npm:0.70.0": "1630fdb3abe56983caead781f9e43e3c222b9287b0484df3b45d806d163e542294e2d261a7024f8661b10344ce0612d64ed8d2bdb803653e35ae5b60f7e7161e",
+  "@oxfmt/binding-linux-arm-musleabihf@npm:0.70.0": "24bed9de838faa4f4d3e5af04174d7c0682e37934f73219dfa0750c697545ce20b53d67da7dc67d5a9d3844e61fbbd3b280bbedae45d21a731a61c52d7315ac6",
+  "@oxfmt/binding-linux-arm64-gnu@npm:0.70.0": "4f4031cec1ba423d011fe5188e6fd4b8728485b8ede2825de1a7148c1e1b452e2afe5b16d1d278991d6dc126912ede4089a8be2b1343e9a9c6c041e3fc7e9525",
+  "@oxfmt/binding-linux-arm64-musl@npm:0.70.0": "41d2987412f8019352815f3e8976fc84bd9573097450ae84eca646ebd305d0d93d89b8ea9e3d78fd515ad175d8cff88c49b1975f1b5b162ba4b69984dc47c043",
+  "@oxfmt/binding-linux-ppc64-gnu@npm:0.70.0": "3ee0a4807da901e976a98d382247c63ff88c88fe6cafc5390bc08103c557bd2b8b844e47c99a8cbd0d06035c7ae08895fefd52f0725b4b352313253b81ae45ab",
+  "@oxfmt/binding-linux-riscv64-gnu@npm:0.70.0": "d3db2e3bece08cc4f73f8d029fe3829d4f456b79195dc0e6b5b6d3bf8e2e0ab8c7faeb62d2e9e23484f168cd9dbf7498b16cad9fc6c17e87e7cf8ca76fbc251d",
+  "@oxfmt/binding-linux-riscv64-musl@npm:0.70.0": "9a37759241f480602af345a6023bb81c4fc999578b099271c5b27086dea892fe3fcc141561dbda5d85b3f8e91896af766411b52cdc8dbf705cb2844b2327007c",
+  "@oxfmt/binding-linux-s390x-gnu@npm:0.70.0": "83989c86afbc69646c7ecc92e3027344bf0fed55bac0086e311dd52c30ba2567546ab3d5cd5814cdf5d492963cad1ff1df7ad35f5675e3c5b8235ff791082717",
+  "@oxfmt/binding-linux-x64-gnu@npm:0.70.0": "401355d3f2963632a8d8de9906cc58a96f9bd7a7fcb951f62e12da26f8197fb3a6bf9fb4f721cbd677a4242dfb0af98f2cd8e592f607d97f30cb7dd24a10c493",
+  "@oxfmt/binding-linux-x64-musl@npm:0.70.0": "55202881323a5e919d8bdfe103f7b5f98cbf02932e026c77d7b1478d1d7462c1ddb0204a4d840fc5e2133848ded563b08975bca28e3e1e0bf5491a03f3ccd38b",
+  "@oxfmt/binding-openharmony-arm64@npm:0.70.0": "2f113f422edd7d9925d7c494b9d99df308242247783424e72c0ffb7a575bb18cb3130697d39131729af8c3fc3b79e33e1470f4d3ac4e036adf1e30561b8f7094",
+  "@oxfmt/binding-win32-arm64-msvc@npm:0.70.0": "e8df6ed14da24fdc05eaed88a75d47216d8b24d4763c08c8589e877e6528fef936024e182cb09ef5fe8908f7e8e7617f0b0cc9edeb53a2ccb007c8237595b902",
+  "@oxfmt/binding-win32-ia32-msvc@npm:0.70.0": "accfc38c5dc7758e183ba8936f27fd76ac20b6f5df4f1cfb9e7d15d2beef73b04a1c331102f4be1ff1a72bced14103689dfb6c8f88580488d9bc53053ada9ff7",
+  "@oxfmt/binding-win32-x64-msvc@npm:0.70.0": "808c18af1e4075f74c3d2b20f9357885a42c626b2924b3dda67f010ede59f4c2997e00040a97e9f4e8e2a459dbfba3d842cd5006162acfdab955bf279b297169",
   "@parcel/watcher-android-arm64@npm:2.6.0": "0f640015f902d28cb333c52a7c0c0dde0fd77aeaa989ca1ddd3038f408f80ea9c2a21cf180ec044ae8599e6ec6c772f853b53d8ec952992f1ba281e7db05a5b6",
   "@parcel/watcher-darwin-arm64@npm:2.6.0": "8c18d0692f64c209d61a70f054cb8dd9502519ef698730b9aaf8dc975aacc5bbc6c47f84b6ba0da1fd140aa5446673b2cfcaf79a2395951cd7889d900a37fe56",
   "@parcel/watcher-darwin-x64@npm:2.6.0": "0de8694d4f2c4c99176bbc18f667ebf3971b628306ee62b68b11df00b9aacdf1ecc54ea8ed6b54278d6dc291f1585a416c6732e8f6e696d6a6590c266a5c3c16",
@@ -75,20 +114,22 @@
   "@parcel/watcher-linux-x64-musl@npm:2.6.0": "9aa3a06af35f81d02936b8d5ed58aa82512e2d9e1883cf45af9948dabc004cc36be8041af6948b6956dff7dded2f82459a18c7ff12e02cbc55ef63df92c96785",
   "@parcel/watcher-win32-arm64@npm:2.6.0": "36deb76930e491a58781a74ea5e2286926161cceb7087504a9d117488ca0616e70c3061d690d18a7d0b597e8c2f3714063921c1bc4b59678d8b27742e4d51c1f",
   "@parcel/watcher-win32-x64@npm:2.6.0": "6e6646f910898d13792a02e81beed0e2f09125a4ed3e6545521e9475fd672a163f020d61af4a6d3c936acf773fadeba7d3edc3fd0e75ecd47527cf0c14bc77c1",
-  "@rolldown/binding-android-arm64@npm:1.2.4": "4a17de77efc2a9ff0e7d7323228ec431202b71a71a891f72225716be21f2c7d64a64bf146c8a0c9490dd6a615c13ff5e851487e1a5e331c437c8ff262bf8123e",
-  "@rolldown/binding-darwin-arm64@npm:1.2.4": "4bfd5d37947bb0178eee65d48a60419c4c612a08965f1683e3670bb4c051603c01ff6d9d3a0b6e596c1a458b05e0f84ad2d12437aae8eb981743e8595814616f",
-  "@rolldown/binding-darwin-x64@npm:1.2.4": "11050e2eeeefebcbf67708c7c732429bd6782edb262a98ac0014dbc840763100fa9efacb002921927052db654130b9657bc7c40edc8a36d206d0fbdcbab77d69",
-  "@rolldown/binding-freebsd-x64@npm:1.2.4": "6f75021f01caccc2b7ca8dcd8d6ae3710e5d21a1d14f970b29a9b4f3f09305fc1aac9249c8b5155a93c1127da0d31f52bbf64ff8bab8bfb5d5b54b386fb5a18e",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.4": "427c391b68d4612872d554ceb77396347a61c1489564962b6f67563beaea18106be77b615a91ff850bbee723b45aef75457bc98188d30ae20e55eb891a3f39d9",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.2.4": "4f1b94ad7fb060cfd029f85763c6f729597b1cc8d05de8712815f96bb239f2016e02382a16f893b76c96567c0b8a07e6e2443f59fcbc3e9b6483fb80a3e0bc5a",
-  "@rolldown/binding-linux-arm64-musl@npm:1.2.4": "42cf55f16918f31ae99ea0a4bda883d3d779b0f62eb6e5ff3e58e977affdbeac89a9b09180614e59788f7ca0dd003a93ad7996682d712425e09999cd59fade99",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.4": "7e99c3ee53242552e6b1199fdea7389d9db01107400e0247a9d55e21d00bee7982826cf43d372d364c6c6a2711c2e79e75aa7018fd21ef0d747e92685696a95b",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.2.4": "cc01213da8351557e8def0f5e16a8aa4fcb357ae0a029a3ab17352e9a33c6a3a1664faa5505d657b0ef24e3307e10b4ba8bdb53c202e9653c6f7535a56aa0c6b",
-  "@rolldown/binding-linux-x64-gnu@npm:1.2.4": "f084a230c58af38d52db6f4394b311e228a80cc1720ead02b7acef7bfba6f2642384557d879fdf9f638d98bf1712d7590c9a4279d6915391d250fc415cca9c3c",
-  "@rolldown/binding-linux-x64-musl@npm:1.2.4": "7edad6dd678275504191da68bc911f141778eaf3a432f8e056b41bf41728bb3459844a061213ffbc5d946071c5c3e5e6f1d296b62d26c67bf83fd04ed6f2c6d9",
-  "@rolldown/binding-openharmony-arm64@npm:1.2.4": "8d1116a8014e8dc3533f535ef7fa7f643c6bd8e8b21aa809fb4bca0cb91c7e2a797ba5fb73a48c89ee345dd43d224e0f8e547a35daea2e80bc3c1a8cc628ffd9",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.2.4": "2a4f0a6cb9279b47d99c99aa28a0116e3f5d4646be7a57f9a970a872e156394e632e3f33476e9fcf200bd5b1526a89df3d4e5480b2c47c814e1c23dbb792615a",
-  "@rolldown/binding-win32-x64-msvc@npm:1.2.4": "521ba42f438e7484c87d9bb59ebbbda9f0efafcf41d2310b550a450d6d58d16af58494b3328a281206ec8456e37015cf7664d4d8b6eb87cdfbac05cf24a63f7a",
+  "@rolldown/binding-android-arm-eabi@npm:1.2.19": "489a5713a6d0fb5c7735695134949916e36ed2a2d2f80848ca2b3907b15e961a63fafa4b06639c79247e6ddb676e3f6945cfb700fd8fd7a7611db75293b9b32c",
+  "@rolldown/binding-android-arm64@npm:1.2.19": "d6ae17aeebe4d23049d7f509f99bbd11772816b384b4eec47de313847814bed5a5dae6e08e3fedce0a676b1ddf328dbc6a7ee31d984a7c6c7faed208051afffd",
+  "@rolldown/binding-darwin-arm64@npm:1.2.19": "1fca929f608e0139761e03984bdba342a8cd82dc16ce1e849cb5fef671f2576c37b915a6d595fbd4b9c66c00457ccf4e11f81a1289c334925165784fb9598cb6",
+  "@rolldown/binding-darwin-x64@npm:1.2.19": "1df5a2bf289330b9d074c9d592cb43c414f48639aae22d450a6e373a9f38e7ce52b4a21c4f8e7f8b28dfb182696b874454f39a5daf09bf0b83b88f3f9a38db29",
+  "@rolldown/binding-freebsd-x64@npm:1.2.19": "18b7f5ee463a4faf49c393402309b4a679376558014fded688f8fd92a47feac67260fba10936e400d61989f0ee3c600978cff5b3edd8cf40bdf51c53f4e88213",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.19": "700864314cff20ed86cac72817dca5eea9577cbdfa3c16a2af0f6bd6e558df57c1ec260ff217abd07d19a7543e6cea430b466e7e2e807a615829186f2d8d8836",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.2.19": "25ddcabb71cfc4be972f5c1c7d5627518744e10326be9aa4a41ca2df53fc113b77fd435fe40eaa71b6796b4ef8fbcab57ecca0451f6461bce0fdcb5c5829688b",
+  "@rolldown/binding-linux-arm64-musl@npm:1.2.19": "9745e071e40fabf4c8a4d0b08bca20a03bccad62098e9b4265abc64e3e13688c50c9231d34faa9c43f2abeeccdbb0dd2aa0b8ba0c749cda1a1cd5f527fee8109",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.19": "e6a4675ba387391adfd8075e446b109a8de51f1fb9e82ef26f29f97961cb06cf5ebfcc1e8d00eecf0012a450599aded3a4aee0320bd5a6133a17320f481aadf3",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.2.19": "7a1e1f5c0cd5913befdb60f3789744d54bd21a0eed6c424363cd5bf1b2d8c7c6e6c50c40d1f9dc0375802f9711c6da104886451015b4105d6233e5334040b210",
+  "@rolldown/binding-linux-x64-gnu@npm:1.2.19": "5901c89fd0c8d56e1f3b56fe770cd032cf470cbe2fac7fc70045b0bc59d9253f34d4c542797685cd9ca5cc32f20b3b109e5499df09492f5075e6f84386b70983",
+  "@rolldown/binding-linux-x64-musl@npm:1.2.19": "68b08167a7c40536abc79d46a5f81a9febcab0a4a28f4adea8024904691798f0141d87074558ba82e8053fba32a896ba414fb13e31e8124c525c915bb8b0cab1",
+  "@rolldown/binding-openharmony-arm64@npm:1.2.19": "3f77c52c3b26d32fb3aaacbf8f7359f5f355731a0abe0f3e3909dcc14c920d8e84bfbbef2faff48cd60c6b844c38f40c6d20d5b5699ef4dc47a5fc2d052737ff",
+  "@rolldown/binding-wasm32-wasi@npm:1.2.19": "8f5d39191de1d68a5c4d7b1a3dfd457da38cfcdff5f4ab1487a20f2a8f968f0eca04a152b9703ffd3e14b1fc9924ade668fdc8c9ad01d40e7a6be83e8f8a95a5",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.2.19": "f9178ac1364799ec892c5910bf9f0df132879005510e87b662dc190dcab191afc81d12b4fd6292ef2713f7130028efa00294bd813738ecd5bff1c4c22c4d9201",
+  "@rolldown/binding-win32-x64-msvc@npm:1.2.19": "08a767a59532ee116b238594a2ba9ba952dedb6c7067737315ca2f43b1967be8bde12b7775527833d0d6c3c78ef40b9864fec450187db82fd383111e13755b01",
   "@typescript/typescript-aix-ppc64@npm:7.0.2": "6135266f6e9c5928a8efd220b2ec972ecd6fa8c771dea432d2b8ffcec606aedd57b949db98ccb2a216e3fb87d4c6d42fd449258e0ee4cbda3d5994c69c5e84d2",
   "@typescript/typescript-darwin-arm64@npm:7.0.2": "c859259821baf9d7a8c1811bc1d0c0cb67b0d7fa9f99f1a3b50aa0e656a2df35c6142f77a9d2b1cd200874fd33bc3bf7ffb5cb5491d57be8e0522319ee3453f8",
   "@typescript/typescript-darwin-x64@npm:7.0.2": "4c689effd4a83b881b993903901f58d13aded3c61b2a9b6a0f8f591eeab595dbfab82930b1b2af3b1595829ead0e86c9278ea7b7f8fad47c8c76dd6b0e7fec4c",
@@ -109,28 +150,27 @@
   "@typescript/typescript-sunos-x64@npm:7.0.2": "1647e487c452504c646c01e9e4a504e41c180bc09c9af7ccd2a6db23b6fedad436861de2681674793baccbbfc8970dccc85fce59a4da3d802dd67966774fc188",
   "@typescript/typescript-win32-arm64@npm:7.0.2": "26cf8934a58378a2e8467914407f2d06028ca0e211bd68403994f9b27353439d8b0935ebeb7b9a03d8768a64e444285f87756a77ce72211efeecf5239af52bc5",
   "@typescript/typescript-win32-x64@npm:7.0.2": "7f8408c4b3a58a2ef8851103c0575b97654e34c5aa0658e32be5584030f395f8a8e8a7fa87eb3afe2c794a01a0eb2e77db743c6025af57ed2915605b8e0a7c82",
-  "@unrs/resolver-binding-android-arm-eabi@npm:1.12.2": "78d31e85fbbb97d43947e0dab41409de1345d1f9eb5a40b3a291ec05c50de1414a0022ec91c9934330d196f9338106bc49ca837715e9eae8c229dc30c2421984",
-  "@unrs/resolver-binding-android-arm64@npm:1.12.2": "f8ef84285392f922833e60ae781fce0e0d606ddb7d9f7b673b1046ae7e341dd1f5cda5baa7e0ed41ebaa7d1125f46a52058a942e66a936609363627fb6ba1d06",
-  "@unrs/resolver-binding-darwin-arm64@npm:1.12.2": "608dbb1a2a3ea564d50e12634c77cd2fa245790f3ab0682dd55cefd9458bab6297bc5afe6528028e2072381e07f4b65a6ede6466c9dbf70aecd9d8d03bf0ce58",
-  "@unrs/resolver-binding-darwin-x64@npm:1.12.2": "eca4288f053800dd40036ff23f2cc138e4e48058f72893e7a41af2a37927ae4a497476afda16c32d82e88979b643f68da4bda7d4e17cd53faf56de0d28ccf032",
-  "@unrs/resolver-binding-freebsd-x64@npm:1.12.2": "1b6a38ef89c642f85c86d6fdbc93074562b4db8f486ba3f623ef3e108949f7ee62b5e237054560e71acbe1d661915747c74824f0d79eecc3f08526bdd103efc5",
-  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.12.2": "94e87415c3e335595ee9f73ed7fb7ba03878e84515f656a72d039806a23801749406172e886bce06d6ad2af4fa49aa328f96608b5bf1fa345a96f5b4b6b0c63d",
-  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.12.2": "3270d2c551fb3364db42a1ea1d215c226923904957ea793a4e10f8fae7609446581714e1c624ffe22d59af8309d0ebe50fc5b3c2388c502215e354dd7a50bc86",
-  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.12.2": "28008225537106ba502ff38eaf140edd1eb96f6a5c580cb608f66f13454c588511686118894d507aa4f8311d35a68f44e0e28a31be51d5ace82cd899a5023f7f",
-  "@unrs/resolver-binding-linux-arm64-musl@npm:1.12.2": "f904329e483fd29a69f9ce45b240b39cb9dcb0eed85ca730ea47b029ffe0f45d366a69f0ede28a9fa310e9c8ebd714f90e0de041a685801727a85ae73c0e2977",
-  "@unrs/resolver-binding-linux-loong64-gnu@npm:1.12.2": "a70e01e9a1661b379710e12cb7a1bf66e47b0bacfeb28ec98d41446e3e622a22d7bafcc7a79bcfdba232d02ef4fa6d6d70023782fc0429b8e69d5fb2a45b851e",
-  "@unrs/resolver-binding-linux-loong64-musl@npm:1.12.2": "7d479e515449b9ee3e315ed752f742f43d73308ab173e625fdca46b5c5f74db4c934fda1d71471b1160ac6899c095ca9e9b77934755130900bc49288c7b094c6",
-  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.12.2": "27fca56c2ba1c3e83186a5e5fb25294acfec8236ec87ebe92ca558047483d0c54760cf8571e0680081abfa395e8fcde177bd40eb1c86ec71cce08e6cf339f801",
-  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.12.2": "b72c979acfedfb9f3dfe4127754d8e385a4358eb1277372b253be82e30b14723e6b0125cca298027c2a5cadda79a58259c7ba99466e2a85ae2b44537549f0b29",
-  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.12.2": "ebd42e17022db356ed79aa9ef654b4943704abb7493d341c20f97aad14ac95d0dc754dcfa7d44309a41215963178aa5e7ab3853c4873847d02cdc931e392dc0d",
-  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.12.2": "4d3b19693df4864087791b815cfee10bbfe81078744fd9f69c07b2420053828264b541ac66c4d5665be866dfda9f365d6fe65664c77208e79467cee3624ed6ab",
-  "@unrs/resolver-binding-linux-x64-gnu@npm:1.12.2": "290e0c59a96cc7e940fd203828027953c6bf5f946bc2961526fae68a839d41595bf0232d31271d54cb2c2427f2eefa12dbbe06d5fc294f289d471b8ee481fd99",
-  "@unrs/resolver-binding-linux-x64-musl@npm:1.12.2": "c466cc2f1687acc8aebf6e34b83bb32c18d0a3c15321724c1547f9543ba4ad89282c2fdb44afe878ff4061e5321dbd760ba0161b06a17cead498209a8e7cbbd1",
-  "@unrs/resolver-binding-openharmony-arm64@npm:1.12.2": "87aaeb0aa1a62cc4dc1cbe5f1cf05902870eda80bb10f0dae65dd341dbad782dd5fb79430cc4a5140e4d0b4ced6828310bc97a28527fa89243f736c7685b3b38",
-  "@unrs/resolver-binding-wasm32-wasi@npm:1.12.2": "b9ecd9336f631c1664589e0a354e71b3747ec4d7efba1382967e10cc56750aeac8a12db133d3992286de9fbbd1c26df581651a52c4e597f33b21b3eb2fcc634a",
-  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.12.2": "ba009d8326e6712b539fb7357eb5fbdbfff55d100c06f65c0af5880f3928a1707f3cf7ac8d55eb75adb5ae6811de77eff7cd50c8f8b59bd48766b1137fadc33e",
-  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.12.2": "467322fec2622b9b89ccd744bc66cab7931e15d44b933f972238b034d4f3cf1b4aa7584a74f865bfd2a87201ce401fadbcd0ecf0670e76ca5f14feb148db3475",
-  "@unrs/resolver-binding-win32-x64-msvc@npm:1.12.2": "4fb01c3d900099b0a4a8367c4d6084b7ac493746682a6284c713d188eee628c7fba856e46a893f50c012b5c7ad6bcc7d49dc3c97fb7ae14dc49bfbaa0ccbdf35",
+  "@unrs/resolver-binding-android-arm-eabi@npm:1.13.0": "d32793802787ad17bb9d3d8c2fd10c3e44cf14f066b47757e0c27f109e785545f2fa497cd951fb36b3984bfc4b0ba0da130cb38fa1350442b2470e60afff1c6e",
+  "@unrs/resolver-binding-android-arm64@npm:1.13.0": "952a7c0da48c1f934481fb467142591c1b7248afd1eb748827d29dd5a72ef3e25fc30d0c8cc52445754c6f9bce8390b5cc602726fbddb1aad0c46d27b2c687f8",
+  "@unrs/resolver-binding-darwin-arm64@npm:1.13.0": "27bf511b3790f007605c0586a0f31fe2b6bd1a8e3110994259996622fcedbd37dc90b696bda0693f40e30a15f686a551d467da307cc0de0c58a49e0a6c336cb4",
+  "@unrs/resolver-binding-darwin-x64@npm:1.13.0": "70747d317246dc5b56ba4d964b64266eb65f27228fdf06dfbfc8b2c304bd4c52f5970ee4c8eba0482e4fe051cbc246b03ce704d29a6aaa95a59c4d3d9356fd1f",
+  "@unrs/resolver-binding-freebsd-x64@npm:1.13.0": "cd50189041d6fbf5a4095c0cb9960593df0188f0b70b10184ae09e98a876782c7d2c8f02998b9ad3c57f6df446e4568cc85ea8e71a34c087c24c10a9b6104c68",
+  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.13.0": "134211bd96e062d2c2f8e795a4757f04c12cdc63df947db86aca2e3453c817004ced45fc86270909f8ea3207c6a518a33cdd38399cbda3377b672b758b4f0f06",
+  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.13.0": "fced473860955dc6e17f8f34197743e7e28b1285f5f2806846e7ac2b069bca12a548756dd53f38e54aa2aeb8635b870efa5da4c1eb76f2e4f085e579c21119cb",
+  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.13.0": "656b637edccca712e5be2a9725b0af37a56500d3fac392aa781994d283f465d98eecdce9797fba77beebebac64b3cf3c7cd054b20d9f7134ac39f89697137338",
+  "@unrs/resolver-binding-linux-arm64-musl@npm:1.13.0": "e4dcf54b754c89709f9a0dcfcd70384a267c115f315d2d0181b0950bd81012c427ad553d0416488aee34cc94aa6e99f70c734129b481f6d32586364c69deea4d",
+  "@unrs/resolver-binding-linux-loong64-gnu@npm:1.13.0": "7a6d3b1949def3d80a2ca3480179a7fa921a82011417c4058e0e9532eaf29efdb58b22b411e3da184aded32fe27742a36e01f5a835d29a039e55939b1ada08a0",
+  "@unrs/resolver-binding-linux-loong64-musl@npm:1.13.0": "f40f8d10fc94efd4dcc73c219a0e2ca8f16cf7569e4d2dada4f564baefb2d4d5b3f6aa435c61cdc1de583ff6c8d10e831ce664944bfa1331986050e737761f9b",
+  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.13.0": "2d99907cfefcf8a3f20836f17c97d065c8b81593140b711f72533c9214414855b5c9b20e336038113fbe304cf8120c6c927d2979a33942fb2a632b1a35c09cd0",
+  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.13.0": "d4013f9107c4b5426216e8c898f0d1fcd6e5eb507e50b90e246dac4527be8eb04d08a6d2574790b81f92171289a2694c19719e7a4ffa8e69372dbf53f05ab091",
+  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.13.0": "a648c7ae19ef5959b5a61fd7d23d7e88a115c0e21bc15a90c1b1f98bf401d668c0116b24b200495a71c8da9d33bb039c3f4f881219412919e8d3c3d0cb9e392e",
+  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.13.0": "7b84067c4d4c2371ca6b9220e27ccbf08d1cf7278cb503f72a0ac50bce40bfdf89e98ae823b565a0e211f9ff26ba4b6fdf24d1a39d82a1e60f502e2a674bffe8",
+  "@unrs/resolver-binding-linux-x64-gnu@npm:1.13.0": "d1efa68bccbeae7c15ab2ccd4adeac242ff713be51666b72d337cd70a97058c2ff74246d1bbd11aa21389a6e0d388be2cc298a9efe158e8dfd04bd6ea367fae9",
+  "@unrs/resolver-binding-linux-x64-musl@npm:1.13.0": "d9f05cb2c751317e313ef6fb540a66c4334a798b48ee2e3bb41b90a89bc5180c9bb001b035234a6ee677f0ed098cec0f176860ab3cab9b572e6952dbd7477c6c",
+  "@unrs/resolver-binding-openharmony-arm64@npm:1.13.0": "7a86e166d7dea63fbbb4045edb325e7eafeb79116d543f5c2347bd07419f36d29aebd775975b71c4fdac5d4ad392bcfca53a56c75e5160fc2459674c91ff8a6a",
+  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.13.0": "a0fff762e5d1a163cf68214a0e0a69eb343c11320f1a59b8055b47e3c78e31feaeb7428fe8fce0217a8edcf1677e25a4ea9e82c89aeb12847a7c5b900d84fe75",
+  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.13.0": "d5f33551ef01b07361b388445b1b1729cffe9c29c5e750fac4dbd96e57e8d4a07f7a5580ea0a56cd7f17d8f957e62902bf44b4e92b7788e2f639aee99837c392",
+  "@unrs/resolver-binding-win32-x64-msvc@npm:1.13.0": "43f275c891f9f97a803e0cbdea651c431c3c2b9cb3dd52378ad26d0d85bd63404862ed1548c29c092d82c971f824f04afec907922c4208b3fb2c9f64556daa98",
   "lightningcss-android-arm64@npm:1.33.0": "46c40a0474a7a9ddcdc33e0ea634912894a9360b6ba6f2bc42f1a817d16992784d2fe6f421d293a90ea94fb481503e27fdc54f0540de0b41d7028fe9e9c9e56a",
   "lightningcss-darwin-arm64@npm:1.33.0": "398b770e33f66db9e4c14e4a45d0e93fa59644bd29ce5082de79ee9560a5946321ac55e896aa7fb3f177d218bef3f2dca530e209a857f0f066bf3296f5dc0742",
   "lightningcss-darwin-x64@npm:1.33.0": "132bdab8f7b66dc99730f1ccfcb882880e411420e3f9ca764c348c686112d75962d5d7e928f3bbce7088c1be168d00ea8d722fd909033b807eef191b5a2832c0",
diff --git a/pkgs/by-name/ma/mastodon/package.nix b/pkgs/by-name/ma/mastodon/package.nix
index ba815c9991bd..e27f962870d5 100644
--- a/pkgs/by-name/ma/mastodon/package.nix
+++ b/pkgs/by-name/ma/mastodon/package.nix
@@ -6,7 +6,7 @@
   nixosTests,
   yarn-berry_4,
   callPackage,
-  ruby_3_4,
+  ruby_4_0,
   writeShellScript,
   brotli,
   python3,
@@ -23,7 +23,7 @@
 }:
 let
   nodejs-slim = nodejs-slim_24;
-  ruby = ruby_3_4;
+  ruby = ruby_4_0;
   yarn-berry = yarn-berry_4.override { nodejs = nodejs-slim; };
 in
 
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     name = "${pname}-gems-${version}";
     inherit version gemset ruby;
     gemdir = src;
+    extraConfigPaths = [ "${src}/.ruby-version" ];
   };
 
   mastodonModules = stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index b0d5295e7317..64754ccf8996 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -5,17 +5,17 @@
   patches ? [ ],
 }:
 let
-  version = "4.7.7";
+  version = "5.0.0";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-sDTQCPQbQM7HL7Xny6eF7Q66TWm6VMctrvBE6iU235c=";
+    hash = "sha256-FoskHCbGCwt6lB26W5lRdxJsFPw2MbY2QJEsc2DfIJ0=";
     passthru = {
       inherit version;
-      yarnHash = "sha256-PTyRdKzbDTjXtIWuaFK1zY3Q1ThTXTdoit+ZUKL7mGE=";
+      yarnHash = "sha256-eZ/NYPg7SwH4lKmIVZO8uskCmmF6k04HI4+G5MsfP+0=";
       yarnMissingHashes = ./missing-hashes.json;
     };
   };
