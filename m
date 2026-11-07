From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasploit: 6.5.8 -> 6.5.9
Date: Sat, 07 Nov 2026 12:24:17 +0000
Message-ID: <584458.patch.8785e721b528@nixpkgs.nixlore.dev>
In-Reply-To: <584458@nixpkgs.nixlore.dev>
References: <584458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584458/commits/8785e721b52848a900d37913995c65c4ceb4e10f
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metasploit/Gemfile      |   2 +-
 pkgs/by-name/me/metasploit/Gemfile.lock | 126 +++++++++----------
 pkgs/by-name/me/metasploit/gemset.nix   | 154 ++++++++++++------------
 pkgs/by-name/me/metasploit/package.nix  |   4 +-
 4 files changed, 145 insertions(+), 141 deletions(-)

diff --git a/pkgs/by-name/me/metasploit/Gemfile b/pkgs/by-name/me/metasploit/Gemfile
index ff514c0ea30a..a949d689c491 100644
--- a/pkgs/by-name/me/metasploit/Gemfile
+++ b/pkgs/by-name/me/metasploit/Gemfile
@@ -1,7 +1,7 @@
 # frozen_string_literal: true
 source "https://rubygems.org"
 
-gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.8"
+gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.9"
 
 gem "getoptlong"
 gem "syslog", "~> 0.3.0"
diff --git a/pkgs/by-name/me/metasploit/Gemfile.lock b/pkgs/by-name/me/metasploit/Gemfile.lock
index f5672c16550a..aebe127940cf 100644
--- a/pkgs/by-name/me/metasploit/Gemfile.lock
+++ b/pkgs/by-name/me/metasploit/Gemfile.lock
@@ -1,9 +1,9 @@
 GIT
   remote: https://github.com/rapid7/metasploit-framework
-  revision: 5a727164751eaabedc82d61282df1983e65fefbd
-  ref: refs/tags/6.5.8
+  revision: 325ed80f5137c37d4b0b785721e1d1f8c76cca00
+  ref: refs/tags/6.5.9
   specs:
-    metasploit-framework (6.5.8)
+    metasploit-framework (6.5.9)
       aarch64
       abbrev
       actionpack (~> 8.0.5)
@@ -18,7 +18,7 @@ GIT
       bcrypt
       bcrypt_pbkdf
       benchmark
-      bigdecimal
+      bigdecimal (< 4.1.2)
       bootsnap
       bson
       chunky_png
@@ -96,12 +96,12 @@ GIT
       rex-random_identifier
       rex-registry
       rex-rop_builder
-      rex-socket
+      rex-socket (>= 0.1.68)
       rex-sslscan
       rex-struct2
       rex-text
       rex-zip
-      rexml (= 3.4.1)
+      rexml
       rinda
       ruby-macho
       ruby-mysql
@@ -132,9 +132,9 @@ GEM
     Ascii85 (2.0.1)
     aarch64 (3.0.0)
     abbrev (0.1.2)
-    actionpack (8.0.5.1)
-      actionview (= 8.0.5.1)
-      activesupport (= 8.0.5.1)
+    actionpack (8.0.5.2)
+      actionview (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       nokogiri (>= 1.8.5)
       rack (>= 2.2.4)
       rack-session (>= 1.0.1)
@@ -142,19 +142,19 @@ GEM
       rails-dom-testing (~> 2.2)
       rails-html-sanitizer (~> 1.6)
       useragent (~> 0.16)
-    actionview (8.0.5.1)
-      activesupport (= 8.0.5.1)
+    actionview (8.0.5.2)
+      activesupport (= 8.0.5.2)
       builder (~> 3.1)
       erubi (~> 1.11)
       rails-dom-testing (~> 2.2)
-      rails-html-sanitizer (~> 1.6)
-    activemodel (8.0.5.1)
-      activesupport (= 8.0.5.1)
-    activerecord (8.0.5.1)
-      activemodel (= 8.0.5.1)
-      activesupport (= 8.0.5.1)
+      rails-html-sanitizer (~> 1.6, >= 1.7.2)
+    activemodel (8.0.5.2)
+      activesupport (= 8.0.5.2)
+    activerecord (8.0.5.2)
+      activemodel (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       timeout (>= 0.4.0)
-    activesupport (8.0.5.1)
+    activesupport (8.0.5.2)
       base64
       benchmark (>= 0.3)
       bigdecimal
@@ -167,39 +167,40 @@ GEM
       securerandom (>= 0.3)
       tzinfo (~> 2.0, >= 2.0.5)
       uri (>= 0.13.1)
-    addressable (2.9.0)
+    addressable (2.9.2)
       public_suffix (>= 2.0.2, < 8.0)
     afm (1.0.1)
     arel-helpers (2.17.0)
       activerecord (>= 3.1.0)
     aws-eventstream (1.4.1)
-    aws-partitions (1.1298.0)
-    aws-sdk-core (3.254.1)
-      aws-eventstream (~> 1, >= 1.3.0)
+    aws-partitions (1.1303.0)
+    aws-sdk-core (3.265.0)
+      aws-eventstream (~> 1, >= 1.4.1)
       aws-partitions (~> 1, >= 1.992.0)
       aws-sigv4 (~> 1.9)
       base64
       bigdecimal
       jmespath (~> 1, >= 1.6.1)
       logger
-    aws-sdk-ec2 (1.645.0)
-      aws-sdk-core (~> 3, >= 3.254.0)
+      rexml (~> 3.4, >= 3.4.2)
+    aws-sdk-ec2 (1.665.0)
+      aws-sdk-core (~> 3, >= 3.265.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-ec2instanceconnect (1.74.0)
-      aws-sdk-core (~> 3, >= 3.254.0)
+    aws-sdk-ec2instanceconnect (1.83.0)
+      aws-sdk-core (~> 3, >= 3.265.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-iam (1.152.0)
-      aws-sdk-core (~> 3, >= 3.254.0)
+    aws-sdk-iam (1.161.0)
+      aws-sdk-core (~> 3, >= 3.265.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-kms (1.130.0)
-      aws-sdk-core (~> 3, >= 3.254.0)
+    aws-sdk-kms (1.140.0)
+      aws-sdk-core (~> 3, >= 3.265.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-s3 (1.230.0)
-      aws-sdk-core (~> 3, >= 3.254.1)
+    aws-sdk-s3 (1.239.0)
+      aws-sdk-core (~> 3, >= 3.265.0)
       aws-sdk-kms (~> 1)
       aws-sigv4 (~> 1.5)
-    aws-sdk-ssm (1.220.0)
-      aws-sdk-core (~> 3, >= 3.254.0)
+    aws-sdk-ssm (1.230.0)
+      aws-sdk-core (~> 3, >= 3.265.0)
       aws-sigv4 (~> 1.5)
     aws-sigv4 (1.12.1)
       aws-eventstream (~> 1, >= 1.0.2)
@@ -207,9 +208,9 @@ GEM
     bcrypt (3.1.22)
     bcrypt_pbkdf (1.1.2)
     benchmark (0.5.0)
-    bigdecimal (4.1.3)
+    bigdecimal (3.3.1)
     bindata (2.4.15)
-    bootsnap (1.26.0)
+    bootsnap (1.26.1)
       msgpack (~> 1.5)
     bson (5.2.0)
     builder (3.3.0)
@@ -218,14 +219,14 @@ GEM
     connection_pool (3.0.2)
     cookiejar (0.3.4)
     crass (1.0.8)
-    csv (3.3.6)
+    csv (3.3.7)
     daemons (1.4.1)
     date (3.4.1)
     dnsruby (1.74.0)
       base64 (>= 0.2)
       logger (~> 1.6)
       simpleidn (~> 0.2.1)
-    domain_name (0.7.20261007)
+    domain_name (0.7.20261031)
     drb (2.2.3)
     ed25519 (1.4.0)
     elftools (2.2.0)
@@ -244,7 +245,7 @@ GEM
     eventmachine (1.2.7)
     faker (3.8.0)
       i18n (>= 1.8.11, < 2)
-    faraday (2.15.0)
+    faraday (2.15.1)
       faraday-net_http (>= 2.0, < 3.6)
       json
       logger
@@ -275,11 +276,11 @@ GEM
     http-cookie (1.1.6)
       domain_name (~> 0.5)
     http_parser.rb (0.8.1)
-    httpclient (2.9.0)
+    httpclient (2.10.0)
       mutex_m
     i18n (1.15.2)
       concurrent-ruby (~> 1.0)
-    io-console (0.9.4)
+    io-console (0.9.5)
     ipaddr (1.3.0)
     irb (1.18.0)
       pp (>= 0.6.0)
@@ -296,11 +297,11 @@ GEM
       regexp_parser (~> 2.0)
       simpleidn (~> 0.2)
     logger (1.7.0)
-    loofah (2.25.2)
+    loofah (2.25.3)
       crass (~> 1.0.2)
-      nokogiri (>= 1.12.0)
+      nokogiri (>= 1.19.5)
     lru_redux (1.1.0)
-    mcp (1.8.1)
+    mcp (1.9.0)
       json_schemer (>= 2.4)
     metasm (1.0.6)
     metasploit-concern (5.0.7)
@@ -349,12 +350,14 @@ GEM
     mime-types (3.7.0)
       logger
       mime-types-data (~> 3.2025, >= 3.2025.0507)
-    mime-types-data (3.2026.1020)
+    mime-types-data (3.2026.1103)
     mini_portile2 (2.8.9)
-    minitest (5.27.0)
+    minitest (6.1.0)
+      drb (~> 2.0)
+      prism (>= 1.5, < 3)
     mqtt (0.7.0)
       logger
-    msgpack (1.8.5)
+    msgpack (1.8.7)
     mustermann (3.1.1)
     mutex_m (0.3.0)
     nessus_rest (0.1.6)
@@ -369,18 +372,18 @@ GEM
       ostruct
     net-protocol (0.4.0)
       timeout
-    net-sftp (4.0.1)
+    net-sftp (4.1.1)
       net-ssh (>= 5.0.0, < 9.0.0)
     net-smtp (0.5.2)
       net-protocol
-    net-ssh (8.0.2)
+    net-ssh (8.1.1)
       logger
       openssl (>= 3.2.0)
     netrc (0.11.0)
     network_interface (0.0.4)
     nexpose (7.3.0)
     nio4r (2.7.5)
-    nokogiri (1.19.4)
+    nokogiri (1.19.7)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
     nori (2.9.1)
@@ -410,12 +413,12 @@ GEM
     pp (0.6.4)
       prettyprint
     prettyprint (0.2.1)
-    prism (2.0.0)
+    prism (2.1.0)
     public_suffix (7.0.5)
     puma (8.0.2)
       nio4r (~> 2.0)
     racc (1.8.1)
-    rack (3.2.7)
+    rack (3.2.8)
     rack-protection (4.2.1)
       base64 (>= 0.1.0)
       logger (>= 1.6.0)
@@ -431,12 +434,12 @@ GEM
       activesupport (>= 5.0.0)
       minitest
       nokogiri (>= 1.6)
-    rails-html-sanitizer (1.7.1)
-      loofah (~> 2.25, >= 2.25.2)
+    rails-html-sanitizer (1.7.2)
+      loofah (~> 2.25, >= 2.25.3)
       nokogiri (>= 1.15.7, != 1.16.7, != 1.16.6, != 1.16.5, != 1.16.4, != 1.16.3, != 1.16.2, != 1.16.1, != 1.16.0.rc1, != 1.16.0)
-    railties (8.0.5.1)
-      actionpack (= 8.0.5.1)
-      activesupport (= 8.0.5.1)
+    railties (8.0.5.2)
+      actionpack (= 8.0.5.2)
+      activesupport (= 8.0.5.2)
       irb (~> 1.13)
       rackup (>= 1.0.0)
       rake (>= 12.2)
@@ -522,7 +525,7 @@ GEM
       bigdecimal
     rex-zip (0.1.6)
       rex-text
-    rexml (3.4.1)
+    rexml (3.4.4)
     rinda (0.2.0)
       drb
       forwardable
@@ -553,7 +556,7 @@ GEM
       rack-protection (= 4.2.1)
       rack-session (>= 2.0.0, < 3)
       tilt (~> 2.0)
-    sqlite3 (2.10.1)
+    sqlite3 (2.10.2)
       mini_portile2 (~> 2.8.0)
     sshkey (3.0.0)
     stringio (3.1.1)
@@ -570,10 +573,11 @@ GEM
     tilt (2.9.0)
     timeout (0.6.1)
     tsort (0.2.0)
-    ttfunk (1.7.0)
+    ttfunk (1.8.0)
+      bigdecimal (~> 3.1)
     tzinfo (2.0.6)
       concurrent-ruby (~> 1.0)
-    tzinfo-data (1.2026.5)
+    tzinfo-data (1.2026.6)
       tzinfo (>= 1.0.0)
     unix-crypt (1.3.2)
     uri (1.1.2)
diff --git a/pkgs/by-name/me/metasploit/gemset.nix b/pkgs/by-name/me/metasploit/gemset.nix
index af1eae7227cd..04e7b60d067a 100644
--- a/pkgs/by-name/me/metasploit/gemset.nix
+++ b/pkgs/by-name/me/metasploit/gemset.nix
@@ -24,60 +24,60 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sx1r9qp72gygvgr1qaj6w6pd5y8g2mnafadvi6qhs2dhafmqnd5";
+      sha256 = "0qdxmqk9li4l5jg3pr92g5v6zmcjv7lgdd2720am8a8r86la15jv";
       type = "gem";
     };
-    version = "8.0.5.1";
+    version = "8.0.5.2";
   };
   actionview = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h0lrfwi0lh8y1bcaj0zh1srhqay0hlb02gzqd55qaf2kj5i0aj7";
+      sha256 = "1aqw4jp7a3vw98hmzz00cxxsfi06vqsw1wcv1pd5wmas2r58pflb";
       type = "gem";
     };
-    version = "8.0.5.1";
+    version = "8.0.5.2";
   };
   activemodel = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "197lvykj2v9j25n2gxwn5z9fpa888mnr5vqaxsivf3f4m4mf76sm";
+      sha256 = "0xgk2pvbwn3m8vxbpq864rjzjapa3pbch34x693nylf13mnziawa";
       type = "gem";
     };
-    version = "8.0.5.1";
+    version = "8.0.5.2";
   };
   activerecord = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19zf3qmmbmjq8qmy7vld5xzicwnl82j9h9092zmpaka0rs7rcllj";
+      sha256 = "052x0m33pnwcg8148kxpxv92bm5akli7qa522ybcm8lkhhlckazj";
       type = "gem";
     };
-    version = "8.0.5.1";
+    version = "8.0.5.2";
   };
   activesupport = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0447k5nm211n1ghhb8fv55wm450bigr9vjz2i8rwzkzvqj0456ij";
+      sha256 = "1lfdgg2sc9ymzsy37nq2in0pyp0gklx0xbnm0f511j1w2g1wwfk7";
       type = "gem";
     };
-    version = "8.0.5.1";
+    version = "8.0.5.2";
   };
   addressable = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1by7h2lwziiblizpd5yx87jsq8ppdhzvwf08ga34wzqgcv1nmpvz";
+      sha256 = "0456x4wxahdscbld1z2lqr6kamdf06agnhfffl7261zfsvkwf5wi";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.9.2";
   };
   afm = {
     groups = [ "default" ];
@@ -124,80 +124,80 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0f19g55kqvxisvxpf4allqdhs8fgfznph062naxn3rbin9x70af7";
+      sha256 = "174j69pvg2vfzv1q7236aq1bvfcdrf253xccwrzbhjjiir4bkssd";
       type = "gem";
     };
-    version = "1.1298.0";
+    version = "1.1303.0";
   };
   aws-sdk-core = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16yjk5b6vw9c1pwgbjz4x52nlm36p5zx0qzcsj64ghrl47iqk02i";
+      sha256 = "06mwznandlsbaaygayyd3z8ggvcpkyqxdgp5a59ibzylv6l10abf";
       type = "gem";
     };
-    version = "3.254.1";
+    version = "3.265.0";
   };
   aws-sdk-ec2 = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nh24bfv7wyffj4c5rmh8axwvxjyxda0msc25lf5rpz7ichqj1p6";
+      sha256 = "1dz9zb08r6psmaqnlirlcmg2dvsai0ivzcglq7r0f6rp4z83306x";
       type = "gem";
     };
-    version = "1.645.0";
+    version = "1.665.0";
   };
   aws-sdk-ec2instanceconnect = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rbkbpizy8l2mkpx2wn535qqy2hr49lvsill5mg84sz8y2vzh9qd";
+      sha256 = "1blp5n7yk3w9r0j7jffrhnjcvf6ajzj5j34zk938jl0wr7jx573j";
       type = "gem";
     };
-    version = "1.74.0";
+    version = "1.83.0";
   };
   aws-sdk-iam = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n5ac3zpy96vqkzaai5496g39k73fa8lvkz6k0brv0j5bxj84nq9";
+      sha256 = "0lcmivqj99a9zrk6738n2x2vz5pm8b2dwf6ig49gny951cfr6v4x";
       type = "gem";
     };
-    version = "1.152.0";
+    version = "1.161.0";
   };
   aws-sdk-kms = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jfpgjyhq3f7w67p3361f1racrc1m502zan934m7mdrir9i3ds52";
+      sha256 = "1jg1phcp66f61vbbbrqqzavd5w81r9m663d1858gx02nbrwwz9qv";
       type = "gem";
     };
-    version = "1.130.0";
+    version = "1.140.0";
   };
   aws-sdk-s3 = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wzwsfbxfxia6sa66frkq0iv8f8mhiflvklhb05jdn0gfsq5g4fg";
+      sha256 = "1l0sc99sbsj9wmvwf1568f2c1a5kj6imp8r57f3060bf0r9akhgn";
       type = "gem";
     };
-    version = "1.230.0";
+    version = "1.239.0";
   };
   aws-sdk-ssm = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hi74phkyzd0f0jkgij0siidm1imjwk7g7fbph8x50nywff554mg";
+      sha256 = "1g1krk7sfyqaqpjmsr1lpkvvww2nr9bnpzn11kz1mp2sr2ff0s2i";
       type = "gem";
     };
-    version = "1.220.0";
+    version = "1.230.0";
   };
   aws-sigv4 = {
     groups = [ "default" ];
@@ -254,10 +254,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rng45p4vc3f6nac44cnylwch7rj4zsff3icdz6c7garwpjy3sv1";
+      sha256 = "0612spks81fvpv2zrrv3371lbs6mwd7w6g5zafglyk75ici1x87a";
       type = "gem";
     };
-    version = "4.1.3";
+    version = "3.3.1";
   };
   bindata = {
     groups = [ "default" ];
@@ -274,10 +274,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06xz31vjlw3drpl27csk8q9ymi8ay0f85mb356h79kg62mq275na";
+      sha256 = "1qk4l833mslv3bnazhj8mi1yf9gawbxnzmf14y337shkiw7xjnsv";
       type = "gem";
     };
-    version = "1.26.0";
+    version = "1.26.1";
   };
   bson = {
     groups = [ "default" ];
@@ -354,10 +354,10 @@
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
   daemons = {
     groups = [ "default" ];
@@ -394,10 +394,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0724q26k3q2wswg1mwwxhfl1zfgx7363ml1knj8ykgbxhfmwcxh9";
+      sha256 = "1j8cbkf9z9fh324ym64q4y28nxdxrzmzkzpf97g044vqnk1g34b0";
       type = "gem";
     };
-    version = "0.7.20261007";
+    version = "0.7.20261031";
   };
   drb = {
     groups = [ "default" ];
@@ -494,10 +494,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zsz6ghll6hqsrnbfxagvln58nw4zvyfjygnnjhi7nby33qfzq1v";
+      sha256 = "13r8mjqk8slscc8rxfhfrqglks131sb78ay4dklcafd7xm6ia247";
       type = "gem";
     };
-    version = "2.15.0";
+    version = "2.15.1";
   };
   faraday-net_http = {
     groups = [ "default" ];
@@ -674,10 +674,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j4qwj1nv66v3n9s4xqf64x2galvjm630bwa5xngicllwic5jr2b";
+      sha256 = "1vd447rccs0cjdjpy9a88yvm6jg8r77gr5fw6wf9x2v1brdgc44c";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.10.0";
   };
   i18n = {
     groups = [ "default" ];
@@ -694,10 +694,10 @@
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
   ipaddr = {
     groups = [ "default" ];
@@ -774,10 +774,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "062r891hxis58j5q735kk9sj5srxx0rv813f8m95bilsjm3gf1r0";
+      sha256 = "0p0qn2srqbak6x75qp2igv0bfcijb46m6q7m1pl7sancy3p18psl";
       type = "gem";
     };
-    version = "2.25.2";
+    version = "2.25.3";
   };
   lru_redux = {
     groups = [ "default" ];
@@ -794,10 +794,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1152gj27al3fz20y7zqzx7gy42a9x1laz0609dd7f0fz3qn9108v";
+      sha256 = "15gjc93by7xfncmcw80fpacyjbzn53cbimfqrpibsalpml4hzpg4";
       type = "gem";
     };
-    version = "1.8.1";
+    version = "1.9.0";
   };
   metasm = {
     groups = [ "default" ];
@@ -834,12 +834,12 @@
     platforms = [ ];
     source = {
       fetchSubmodules = false;
-      rev = "5a727164751eaabedc82d61282df1983e65fefbd";
-      sha256 = "0f30cwqvkkmqmm47h0v8dskqj742plr6a0qa1g5b1xrizl80vqs6";
+      rev = "325ed80f5137c37d4b0b785721e1d1f8c76cca00";
+      sha256 = "0r4z6l9plz34a2xqrhp5yffq9i6mgcg75m4w35fkwcvwhbgph5h1";
       type = "git";
       url = "https://github.com/rapid7/metasploit-framework";
     };
-    version = "6.5.8";
+    version = "6.5.9";
   };
   metasploit-model = {
     groups = [ "default" ];
@@ -896,10 +896,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01hd3ry6slb4x7hf9k1za0mw3f9gw1kh8w17fwk92d8ydivwqfvb";
+      sha256 = "0r6w8jg4zdy84wd6qg8yhr61xlvf1s0fmb00w0rzvwcmv2aaz9yd";
       type = "gem";
     };
-    version = "3.2026.1020";
+    version = "3.2026.1103";
   };
   mini_portile2 = {
     groups = [ "default" ];
@@ -916,10 +916,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mbpz92ml19rcxxfjrj91gmkif9khb1xpzyw38f81rvglgw1ffrd";
+      sha256 = "0vh733a365lw2dpa8zvdmr35715kfrm9hqsli8g67248maakadzz";
       type = "gem";
     };
-    version = "5.27.0";
+    version = "6.1.0";
   };
   mqtt = {
     groups = [ "default" ];
@@ -936,10 +936,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fhpfl9fznn6wi39xh05crswigywvyiw3rn0cbjf7prmgfm9whcp";
+      sha256 = "0cyzl8cshfjkvhm980aak1fp5czli9zjqpfrx3k4g42z3dvfrvyz";
       type = "gem";
     };
-    version = "1.8.5";
+    version = "1.8.7";
   };
   mustermann = {
     groups = [ "default" ];
@@ -1016,10 +1016,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1l12s12q4wl7fa0lfibppi8br5qd2r7cazywkm51y5phrbmv1375";
+      sha256 = "0ws59sq6k8fd1phngf9m7615bv010b5i8vsp7fa54d9ykvjij86w";
       type = "gem";
     };
-    version = "4.0.1";
+    version = "4.1.1";
   };
   net-smtp = {
     groups = [ "default" ];
@@ -1036,10 +1036,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16y2s4ww969wzjx4c0q0rx6jm6yj8xvfgidaf32gayvgpari084d";
+      sha256 = "13aha95wri0ls7dpp6vwpfvxjb88sy47ivlnabjmq5c93xaam0w2";
       type = "gem";
     };
-    version = "8.0.2";
+    version = "8.1.1";
   };
   netrc = {
     groups = [ "default" ];
@@ -1090,10 +1090,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d9safb4dly6qmc2g06444l0zifby52yy6j1a5fa1g4j3ihm3jah";
+      sha256 = "1f4jz6yhzj7i8gl2zif4pld2plxalkf6pcbp4y3qzcacql3lbsdb";
       type = "gem";
     };
-    version = "1.19.4";
+    version = "1.19.7";
   };
   nori = {
     groups = [ "default" ];
@@ -1250,10 +1250,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fas79ghkr9pi3gj5yil9023h5fas85x9lgqbr2p3jn6y1318mgx";
+      sha256 = "1wq1fqa52h90hynqcbwf35iydnv4fl03y4pvj0rii4qfx9npq2hw";
       type = "gem";
     };
-    version = "2.0.0";
+    version = "2.1.0";
   };
   public_suffix = {
     groups = [ "default" ];
@@ -1290,10 +1290,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dwgab330lsv4qppw3f52mc4ihr8lagxgll53mkmcdgr4hf3xqck";
+      sha256 = "1isfvhl6r55ddxwq8qsmn6zbljfmzjgq5zszjhm7mg1y8rgciv0z";
       type = "gem";
     };
-    version = "3.2.7";
+    version = "3.2.8";
   };
   rack-protection = {
     groups = [ "default" ];
@@ -1350,20 +1350,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hi25xz5ijz3kjx4vsiywqbq05mlkas7di8pwc3p6mhyn34sg5z7";
+      sha256 = "0914z9493y3bjhm1c5hn4yp8djqlfma3qiw24a7gqfb6g9dz87m2";
       type = "gem";
     };
-    version = "1.7.1";
+    version = "1.7.2";
   };
   railties = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1iym8kbdzpkjk70h7w9pbmqj7czsywzinwpqla8ldc6sv7hmh6fs";
+      sha256 = "19lzj5mncy8r8w4jmicgib8pd0qyyrqrqrggv5yqifd16k0s4hsb";
       type = "gem";
     };
-    version = "8.0.5.1";
+    version = "8.0.5.2";
   };
   rake = {
     groups = [ "default" ];
@@ -1650,10 +1650,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      sha256 = "0hninnbvqd2pn40h863lbrn9p11gvdxp928izkag5ysx8b1s5q0r";
       type = "gem";
     };
-    version = "3.4.1";
+    version = "3.4.4";
   };
   rinda = {
     groups = [ "default" ];
@@ -1780,10 +1780,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x1zn43vs6g07ggpiv7h0qb89fyvs8kbsbadyhn8hrmpyn8jrrbs";
+      sha256 = "0r39asq48zjcvmh4lgac75zlxvyh9fgar25076gs9y476b6nispi";
       type = "gem";
     };
-    version = "2.10.1";
+    version = "2.10.2";
   };
   sshkey = {
     groups = [ "default" ];
@@ -1890,10 +1890,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15iaxz9iak5643bq2bc0jkbjv8w2zn649lxgvh5wg48q9d4blw13";
+      sha256 = "1ji0kn8jkf1rpskv3ijzxvqwixg4p6sk8kg0vmwyjinci7jcgjx7";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "1.8.0";
   };
   tzinfo = {
     groups = [ "default" ];
@@ -1910,10 +1910,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i8nm0ipv5w5g258x7lfdj3abl0br7jrnp3v7bvh85qbaid3rp0b";
+      sha256 = "0w4n63aya77a10hxl17my6qjxjr1n3756a2g8vbk0rzjl3as7zgy";
       type = "gem";
     };
-    version = "1.2026.5";
+    version = "1.2026.6";
   };
   unix-crypt = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/me/metasploit/package.nix b/pkgs/by-name/me/metasploit/package.nix
index bbfdee8686bd..62800696b7f4 100644
--- a/pkgs/by-name/me/metasploit/package.nix
+++ b/pkgs/by-name/me/metasploit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metasploit-framework";
-  version = "6.5.8";
+  version = "6.5.9";
 
   src = fetchFromGitHub {
     owner = "rapid7";
     repo = "metasploit-framework";
     tag = finalAttrs.version;
-    hash = "sha256-RuMNEP0x97DKCwoDZTK9ghyJp25oA3hIrbjOuTFnYDg=";
+    hash = "sha256-ARZ434J8Mz5dGZzUch571cSEnfPlwoy7UGR8ehM1n2Q=";
   };
 
   __structuredAttrs = true;
