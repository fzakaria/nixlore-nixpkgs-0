From: "Daniel Copley" <djcopley@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastlane: 2.240.1 -> 2.242.0
Date: Mon, 30 Nov 2026 00:13:05 +0000
Message-ID: <595309.patch.e4fafe6bde7a@nixpkgs.nixlore.dev>
In-Reply-To: <595309@nixpkgs.nixlore.dev>
References: <595309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595309/commits/e4fafe6bde7a38625b908e022e8629bc54af7d6d
X-GitHub-Login: djcopley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastlane/Gemfile.lock |  98 ++++++++-------
 pkgs/by-name/fa/fastlane/gemset.nix   | 172 +++++++++++++++-----------
 2 files changed, 149 insertions(+), 121 deletions(-)

diff --git a/pkgs/by-name/fa/fastlane/Gemfile.lock b/pkgs/by-name/fa/fastlane/Gemfile.lock
index 6e85f65498e7..6ab980df7e6f 100644
--- a/pkgs/by-name/fa/fastlane/Gemfile.lock
+++ b/pkgs/by-name/fa/fastlane/Gemfile.lock
@@ -3,14 +3,14 @@ GEM
   specs:
     CFPropertyList (3.0.8)
     abbrev (0.1.2)
-    addressable (2.9.0)
+    addressable (2.10.0)
       public_suffix (>= 2.0.2, < 8.0)
     artifactory (3.0.17)
     atomos (0.1.3)
-    aws-eventstream (1.4.0)
-    aws-partitions (1.1292.0)
-    aws-sdk-core (3.257.0)
-      aws-eventstream (~> 1, >= 1.3.0)
+    aws-eventstream (1.4.1)
+    aws-partitions (1.1313.0)
+    aws-sdk-core (3.272.0)
+      aws-eventstream (~> 1, >= 1.4.1)
       aws-partitions (~> 1, >= 1.992.0)
       aws-sigv4 (~> 1.9)
       base64
@@ -18,11 +18,11 @@ GEM
       jmespath (~> 1, >= 1.6.1)
       logger
       rexml (~> 3.4, >= 3.4.2)
-    aws-sdk-kms (1.132.0)
-      aws-sdk-core (~> 3, >= 3.256.0)
+    aws-sdk-kms (1.145.0)
+      aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-s3 (1.233.1)
-      aws-sdk-core (~> 3, >= 3.256.0)
+    aws-sdk-s3 (1.246.0)
+      aws-sdk-core (~> 3, >= 3.269.0)
       aws-sdk-kms (~> 1)
       aws-sigv4 (~> 1.5)
     aws-sigv4 (1.12.1)
@@ -37,18 +37,17 @@ GEM
     colored2 (3.1.2)
     commander (4.6.0)
       highline (~> 2.0.0)
-    csv (3.3.6)
+    csv (3.3.7)
     declarative (0.0.20)
     digest-crc (0.7.0)
       rake (>= 12.0.0, < 14.0.0)
-    domain_name (0.6.20260921)
+    domain_name (0.7.20261117)
     dotenv (2.8.1)
     emoji_regex (3.2.3)
     erb (6.0.7)
-    excon (1.7.2)
-      logger
-    faraday (2.14.4)
-      faraday-net_http (>= 2.0, < 3.5)
+    excon (1.12.0)
+    faraday (2.15.1)
+      faraday-net_http (>= 2.0, < 3.6)
       json
       logger
     faraday-cookie_jar (0.0.8)
@@ -58,12 +57,12 @@ GEM
       faraday (>= 1, < 3)
     faraday-multipart (1.2.0)
       multipart-post (~> 2.0)
-    faraday-net_http (3.4.4)
+    faraday-net_http (3.5.0)
       net-http (~> 0.5)
     faraday-retry (2.4.0)
       faraday (~> 2.0)
-    fastimage (2.4.1)
-    fastlane (2.240.1)
+    fastimage (2.4.3)
+    fastlane (2.242.0)
       CFPropertyList (>= 2.3, < 5.0.0)
       abbrev (~> 0.1)
       addressable (>= 2.9.0, < 3.0.0)
@@ -79,7 +78,8 @@ GEM
       csv (~> 3.3)
       dotenv (>= 2.1.1, < 3.0.0)
       emoji_regex (>= 0.1, < 4.0)
-      excon (>= 0.71.0, < 2.0.0)
+      erb (>= 4.0, < 7.0)
+      excon (>= 1.0.0, < 2.0.0)
       faraday (~> 2.7)
       faraday-cookie_jar (~> 0.0.8)
       faraday-follow_redirects (~> 0.3)
@@ -90,7 +90,7 @@ GEM
       gh_inspector (>= 1.1.2, < 2.0.0)
       google-apis-androidpublisher_v3 (~> 0.99)
       google-apis-playcustomapp_v1 (~> 0.1)
-      google-cloud-env (>= 1.6.0, < 2.4.0)
+      google-cloud-env (>= 1.6.0, < 2.5.0)
       google-cloud-storage (~> 1.31)
       highline (~> 2.0)
       irb (>= 1.8)
@@ -107,9 +107,9 @@ GEM
       ostruct (>= 0.1.0)
       plist (>= 3.1.0, < 4.0.0)
       rubyzip (>= 3.4.0, < 4.0.0)
-      security (~> 0.3)
+      security (~> 0.4)
       simctl (~> 1.6.3)
-      terminal-notifier (>= 2.0.0, < 3.0.0)
+      terminal-notifier (>= 3.1.0, < 4.0.0)
       terminal-table (~> 4)
       tty-screen (>= 0.6.3, < 1.0.0)
       tty-spinner (>= 0.8.0, < 1.0.0)
@@ -119,31 +119,31 @@ GEM
       xcpretty-travis-formatter (>= 0.0.3, < 2.0.0)
     fastlane-sirp (1.1.0)
     gh_inspector (1.1.3)
-    google-apis-androidpublisher_v3 (0.109.0)
+    google-apis-androidpublisher_v3 (0.111.0)
       google-apis-core (>= 0.15.0, < 2.a)
-    google-apis-core (1.2.5)
+    google-apis-core (1.4.1)
       addressable (~> 2.9)
       faraday (~> 2.13)
       faraday-follow_redirects (~> 0.3)
       googleauth (~> 1.14)
       mini_mime (~> 1.1)
-      multi_json (~> 1.11)
-      representable (~> 3.0)
+      multi_json (~> 1.21, >= 1.21.2)
+      representable (~> 3.3, >= 3.3.1)
       retriable (>= 3.1, < 5.0)
     google-apis-iamcredentials_v1 (0.28.0)
       google-apis-core (>= 0.15.0, < 2.a)
     google-apis-playcustomapp_v1 (0.18.0)
       google-apis-core (>= 0.15.0, < 2.a)
-    google-apis-storage_v1 (0.68.0)
+    google-apis-storage_v1 (0.70.0)
       google-apis-core (>= 0.15.0, < 2.a)
-    google-cloud-core (1.9.0)
+    google-cloud-core (1.9.1)
       google-cloud-env (>= 1.0, < 3.a)
       google-cloud-errors (~> 1.0)
-    google-cloud-env (2.3.1)
+    google-cloud-env (2.4.1)
       base64 (~> 0.2)
       faraday (>= 1.0, < 3.a)
-    google-cloud-errors (1.7.0)
-    google-cloud-storage (1.62.1)
+    google-cloud-errors (1.7.1)
+    google-cloud-storage (1.62.2)
       addressable (~> 2.8)
       digest-crc (~> 0.4)
       google-apis-core (>= 0.18, < 2)
@@ -152,8 +152,8 @@ GEM
       google-cloud-core (~> 1.6)
       googleauth (~> 1.9)
       mini_mime (~> 1.0)
-    google-logging-utils (0.2.0)
-    googleauth (1.17.4)
+    google-logging-utils (0.2.2)
+    googleauth (1.17.8)
       faraday (>= 1.0, < 3.a)
       google-cloud-env (~> 2.2)
       google-logging-utils (~> 0.1)
@@ -164,15 +164,15 @@ GEM
     highline (2.0.3)
     http-cookie (1.1.6)
       domain_name (~> 0.5)
-    io-console (0.9.4)
-    irb (1.18.0)
+    io-console (0.9.5)
+    irb (1.19.0)
       pp (>= 0.6.0)
       prism (>= 1.3.0)
       rdoc (>= 4.0.0)
       reline (>= 0.4.2)
     jmespath (1.6.2)
     json (2.21.2)
-    jwt (3.3.0)
+    jwt (3.3.2)
       base64
     logger (1.7.0)
     mini_magick (4.13.2)
@@ -181,9 +181,12 @@ GEM
     multipart-post (2.4.1)
     mutex_m (0.3.0)
     nanaimo (0.4.0)
-    naturally (2.3.0)
-    net-http (0.9.1)
+    naturally (2.4.0)
+    net-http (0.10.0)
+      net-protocol (>= 0.3.0)
       uri (>= 0.11.1)
+    net-protocol (0.4.0)
+      timeout
     nkf (0.3.0)
     optparse (0.8.1)
     os (1.1.4)
@@ -191,10 +194,10 @@ GEM
     plist (3.7.2)
     pp (0.6.4)
       prettyprint
-    prettyprint (0.2.0)
-    prism (1.9.0)
-    pstore (0.2.1)
-    public_suffix (7.0.5)
+    prettyprint (0.2.1)
+    prism (2.1.0)
+    pstore (0.3.0)
+    public_suffix (7.1.0)
     rake (13.4.2)
     rbs (4.2.0)
       logger
@@ -214,18 +217,19 @@ GEM
     retriable (4.2.0)
     rexml (3.4.4)
     rouge (3.28.0)
-    rubyzip (3.7.0)
-    security (0.3.0)
-    signet (0.22.0)
+    rubyzip (3.7.1)
+    security (0.4.0)
+    signet (0.22.2)
       addressable (~> 2.8)
       faraday (>= 0.17.5, < 3.a)
       jwt (>= 1.5, < 4.0)
     simctl (1.6.10)
       CFPropertyList
       naturally
-    terminal-notifier (2.0.0)
+    terminal-notifier (3.1.0)
     terminal-table (4.0.0)
       unicode-display_width (>= 1.1.1, < 4)
+    timeout (0.6.1)
     trailblazer-option (0.1.2)
     tsort (0.2.0)
     tty-cursor (0.7.1)
@@ -236,7 +240,7 @@ GEM
     unicode-display_width (3.3.0)
       unicode-emoji (~> 4.3)
     unicode-emoji (4.3.0)
-    uri (1.1.1)
+    uri (1.1.2)
     word_wrap (1.0.0)
     xcodeproj (1.28.1)
       CFPropertyList (>= 2.3.3, < 4.0)
diff --git a/pkgs/by-name/fa/fastlane/gemset.nix b/pkgs/by-name/fa/fastlane/gemset.nix
index 6baa0adcf624..8fe7bc7e7de1 100644
--- a/pkgs/by-name/fa/fastlane/gemset.nix
+++ b/pkgs/by-name/fa/fastlane/gemset.nix
@@ -15,10 +15,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1by7h2lwziiblizpd5yx87jsq8ppdhzvwf08ga34wzqgcv1nmpvz";
+      sha256 = "0qnyv445xndwiks86azzq22pih1b3nlx5q6nbbb1vw5d070bj4sy";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.10.0";
   };
   artifactory = {
     groups = [ "default" ];
@@ -45,20 +45,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fqqdqg15rgwgz3mn4pj91agd20csk9gbrhi103d20328dfghsqi";
+      sha256 = "15nf544xhbhxgm4d38479yifqjspa41ysjp58h1v0jyzc6fakdnf";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.4.1";
   };
   aws-partitions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1f64r0isilrlz0hjssj12b8ls7s0616d2pwp9ki143v4g2wfiyy7";
+      sha256 = "0i1qrjxpb0y2kfazfgv4ibvr87k304dhhf5iqnaym4z0wyld9i1k";
       type = "gem";
     };
-    version = "1.1292.0";
+    version = "1.1313.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -75,10 +75,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1iljck5b1s02vagyvgivg9j81nk2wl721qwfd33cws7ngyfd2am9";
+      sha256 = "03arjw4za7fpixsdcxibxkc2hipggip95mdkddss0pl6hmiipk6y";
       type = "gem";
     };
-    version = "3.257.0";
+    version = "3.272.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -89,10 +89,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1756vjcbz034aw7mzyqxh13bgsssgz573sc7mk0xbs9vpfbh0jq9";
+      sha256 = "0lw8ypfa5jh0pdqb6hgxnraybfp81ky6h2s8s25s5y9llky8dgnx";
       type = "gem";
     };
-    version = "1.132.0";
+    version = "1.145.0";
   };
   aws-sdk-s3 = {
     dependencies = [
@@ -104,10 +104,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s8r5738wic5h77r1a413m9wmklchzikli51jdzawm334r8m1yyd";
+      sha256 = "18i8dnqhk7dcl1a2mj7lnv833965h4r3w43h4ldf732p6x96gik0";
       type = "gem";
     };
-    version = "1.233.1";
+    version = "1.246.0";
   };
   aws-sigv4 = {
     dependencies = [ "aws-eventstream" ];
@@ -226,10 +226,10 @@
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
   declarative = {
     groups = [ "default" ];
@@ -257,10 +257,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vgfimffni6yryk76k7grvixisaikbhc925fs3z07rpsd6gr8ddk";
+      sha256 = "17i6g4fv30vvspyrj44whsyyqn5kpy86sq0v0isjm2chc76adxhk";
       type = "gem";
     };
-    version = "0.6.20260921";
+    version = "0.7.20261117";
   };
   dotenv = {
     groups = [ "default" ];
@@ -293,15 +293,14 @@
     version = "6.0.7";
   };
   excon = {
-    dependencies = [ "logger" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sd5i4hra1zf0gfpvbr33qlnfmsx6ayjmicwww6z0d7i41sb2mr5";
+      sha256 = "17jpbj0ard190pl7qiha4f1hdjs29radp51a2fflfy22lh94ybyf";
       type = "gem";
     };
-    version = "1.7.2";
+    version = "1.12.0";
   };
   faraday = {
     dependencies = [
@@ -313,10 +312,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vmb5wpiz7mf2r6vjvhvfp38rrfvqjzmv7m3max0s6v28j641d4v";
+      sha256 = "13r8mjqk8slscc8rxfhfrqglks131sb78ay4dklcafd7xm6ia247";
       type = "gem";
     };
-    version = "2.14.4";
+    version = "2.15.1";
   };
   faraday-cookie_jar = {
     dependencies = [
@@ -360,10 +359,10 @@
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
   faraday-retry = {
     dependencies = [ "faraday" ];
@@ -381,10 +380,10 @@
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
   fastlane = {
     dependencies = [
@@ -402,6 +401,7 @@
       "csv"
       "dotenv"
       "emoji_regex"
+      "erb"
       "excon"
       "faraday"
       "faraday-cookie_jar"
@@ -445,10 +445,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0p5ajqbbz3j8a8xilsx4nfsch6gm61jxlv21x9s6bby6kv4jnyfg";
+      sha256 = "0bkds4lp1wix78c9xbfqifgg21fz59y74ycrkhirn143pbah9py1";
       type = "gem";
     };
-    version = "2.240.1";
+    version = "2.242.0";
   };
   fastlane-sirp = {
     groups = [ "default" ];
@@ -476,10 +476,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0miai822438w1jqpl1nyqpyyy46dxi8vswyidgl3blm0yj5bpzdl";
+      sha256 = "1m0dw0fr91cziadiggqaldvwdwgla0qxkr0xbjf8gy868l8075xk";
       type = "gem";
     };
-    version = "0.109.0";
+    version = "0.111.0";
   };
   google-apis-core = {
     dependencies = [
@@ -496,10 +496,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sgzmnhxs13j7zl199ga52kgdl7y7af44phnqfhcc3vscasn45g2";
+      sha256 = "155l14h76cydz2nv34lzxmirgswpdkr901301zwi7gnfzdkzzcwn";
       type = "gem";
     };
-    version = "1.2.5";
+    version = "1.4.1";
   };
   google-apis-iamcredentials_v1 = {
     dependencies = [ "google-apis-core" ];
@@ -529,10 +529,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z2rp66mxzjvyk2va9in2z73bwgck18fzz85ragmdz5lcq27sf23";
+      sha256 = "035d4135m3sj9wgdjdksc801wq1pryj310bk74r16yn27762aaba";
       type = "gem";
     };
-    version = "0.68.0";
+    version = "0.70.0";
   };
   google-cloud-core = {
     dependencies = [
@@ -543,10 +543,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1942nv131809aw3vrcz75zdbbpvi8z7c3p3fzgp8v3j8a6gl0mdb";
+      sha256 = "1w0a8lxsn8cvk9b5qqh0634cyb4d6hcqw0w0d2703pzarf9y7435";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "1.9.1";
   };
   google-cloud-env = {
     dependencies = [
@@ -557,20 +557,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rvqj6n6qhjmjy0lynpmga7ly48s7dk36i6nj4jqrrvvn8gc1ahg";
+      sha256 = "1pchqlzmr7fl85z17f26f92y96qm8badrd4a281jkkjhzj5caz4q";
       type = "gem";
     };
-    version = "2.3.1";
+    version = "2.4.1";
   };
   google-cloud-errors = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1czb8a07zb1v03qgzfknl1npb7b2vsaq9winkxl0iblsv112ys3f";
+      sha256 = "01vjk0wqh1s3b14srxj2pxxcnf4lnjajaajk627z444dk4qcz2w1";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "1.7.1";
   };
   google-cloud-storage = {
     dependencies = [
@@ -587,20 +587,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g2dgbpnnfriqn5ryv5z2z5wc9wqi35n8lrk86wb9w9svbmz5nqh";
+      sha256 = "18mzy2gj2cp4jbjycp1hrx9w2jbajr5k42cqrvshsnjp8rwzw1a6";
       type = "gem";
     };
-    version = "1.62.1";
+    version = "1.62.2";
   };
   google-logging-utils = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yyzlgy9hx104xhrbl51ana0dl3m5p5989j4lcjsizssxas64m37";
+      sha256 = "0z72d0qdvfs33gj3gza9klwgahlzjksvlaxdqfqy46794bpkc95d";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.2";
   };
   googleauth = {
     dependencies = [
@@ -616,10 +616,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qwszs0c8xiqzb3h0l5acphijmv7r73cn8n997qlh401lv1cmhmc";
+      sha256 = "10iz65j7c035g5q3f6mw1073imi6j2hignchcwbhfi0b2n11xn3m";
       type = "gem";
     };
-    version = "1.17.4";
+    version = "1.17.8";
   };
   highline = {
     groups = [ "default" ];
@@ -647,10 +647,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cgvhm0d4awr8j42b8v1nl1jfgx45ihv8mylargfi3lj697k00x4";
+      sha256 = "1m8lcj26n7qchw21iaafk96mzsqj8b6kjnr455k430269jzrppc3";
       type = "gem";
     };
-    version = "0.9.4";
+    version = "0.9.5";
   };
   irb = {
     dependencies = [
@@ -663,10 +663,10 @@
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
   jmespath = {
     groups = [ "default" ];
@@ -694,10 +694,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ip59r7z8mjwy1rq0pp53kxhvkjb5d942rpn7hiliha1qgxk9k24";
+      sha256 = "1bb0zgvnf7w3lgx11zyqrzyhpj9s970mrv85k9dzss4sdwp00h42";
       type = "gem";
     };
-    version = "3.3.0";
+    version = "3.3.2";
   };
   logger = {
     groups = [ "default" ];
@@ -774,21 +774,35 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00cy2wg40rsasnbl0cjcj3jcghq068v445rh90q63rn2fv7j76a5";
+      sha256 = "0kcj32lml83mw9yby0xjybd1y84sfgpcy7jwcb7xi7d3c6w8kyqy";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "2.4.0";
   };
   net-http = {
-    dependencies = [ "uri" ];
+    dependencies = [
+      "net-protocol"
+      "uri"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15k96fj6qwbaiv6g52l538ass95ds1qwgynqdridz29yqrkhpfi5";
+      sha256 = "09vwk1kab811q2qyk9yh9imc6naz22zzfarzqirljwh5gbizcbqs";
       type = "gem";
     };
-    version = "0.9.1";
+    version = "0.10.0";
+  };
+  net-protocol = {
+    dependencies = [ "timeout" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ly8x39gr23blbmfwfyy14lb2v9kg8bj5x0b2r2llyb4dy60rygr";
+      type = "gem";
+    };
+    version = "0.4.0";
   };
   nkf = {
     groups = [ "default" ];
@@ -856,40 +870,40 @@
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
     groups = [ "default" ];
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
   pstore = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06icf1n6z7snygcq51zdm1zdz20cpkd4qw76s6b9wmv65h7lv403";
+      sha256 = "0agqg0p9ipg3hkxjmsyz4j8lmjn53z8f3rfxhwsrpff8rmbqv24p";
       type = "gem";
     };
-    version = "0.2.1";
+    version = "0.3.0";
   };
   public_suffix = {
     groups = [ "default" ];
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
   rake = {
     groups = [ "default" ];
@@ -993,20 +1007,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
+      sha256 = "17jyr03d0j1vy15dfp6bg048g05w85pywanz1q62jal2k3va0fj8";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   security = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1w7c42kh6fkmqis3sh6k20dlji4iwszl8h6faa2nraaqh9qhd7dw";
+      sha256 = "1g7xyc3jiby36nnk98104i5i7c8k12zw1vnvh9h62i8fwp9dngzx";
       type = "gem";
     };
-    version = "0.3.0";
+    version = "0.4.0";
   };
   signet = {
     dependencies = [
@@ -1018,10 +1032,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1027zvf46y2x00s515a1f5qyvn59cl394glzr3dkbb87rdf4jvdp";
+      sha256 = "07g2mnvqggmwa99hzvmx55xb18y7chyxvyjzn06flicqb6xn2s4w";
       type = "gem";
     };
-    version = "0.22.0";
+    version = "0.22.2";
   };
   simctl = {
     dependencies = [
@@ -1042,10 +1056,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1slc0y8pjpw30hy21v8ypafi8r7z9jlj4bjbgz03b65b28i2n3bs";
+      sha256 = "17664pz672s7r56hg9zz33gzqccjily91nmdzxv03dkvvblhjdh7";
       type = "gem";
     };
-    version = "2.0.0";
+    version = "3.1.0";
   };
   terminal-table = {
     dependencies = [ "unicode-display_width" ];
@@ -1058,6 +1072,16 @@
     };
     version = "4.0.0";
   };
+  timeout = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jxcji88mh6xsqz0mfzwnxczpg7cyniph7wpavnavfz7lxl77xbq";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
   trailblazer-option = {
     groups = [ "default" ];
     platforms = [ ];
@@ -1145,10 +1169,10 @@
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
   word_wrap = {
     groups = [ "default" ];
