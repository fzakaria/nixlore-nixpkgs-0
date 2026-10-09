From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasploit: 6.5.3 -> 6.5.6
Date: Fri, 09 Oct 2026 05:24:29 +0000
Message-ID: <571998.patch.d41489f2dd65@nixpkgs.nixlore.dev>
In-Reply-To: <571998@nixpkgs.nixlore.dev>
References: <571998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571998/commits/d41489f2dd6538c1d41f07b7e4afb96de0e87b61
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metasploit/Gemfile      |   2 +-
 pkgs/by-name/me/metasploit/Gemfile.lock | 116 ++++++++-------
 pkgs/by-name/me/metasploit/gemset.nix   | 190 +++++++++++-------------
 pkgs/by-name/me/metasploit/package.nix  |   4 +-
 4 files changed, 152 insertions(+), 160 deletions(-)

diff --git a/pkgs/by-name/me/metasploit/Gemfile b/pkgs/by-name/me/metasploit/Gemfile
index 34c487f58803..bdea526f7199 100644
--- a/pkgs/by-name/me/metasploit/Gemfile
+++ b/pkgs/by-name/me/metasploit/Gemfile
@@ -1,7 +1,7 @@
 # frozen_string_literal: true
 source "https://rubygems.org"
 
-gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.3"
+gem "metasploit-framework", git: "https://github.com/rapid7/metasploit-framework", ref: "refs/tags/6.5.6"
 
 gem "getoptlong"
 gem "syslog", "~> 0.3.0"
diff --git a/pkgs/by-name/me/metasploit/Gemfile.lock b/pkgs/by-name/me/metasploit/Gemfile.lock
index 901264754f9e..f012e9f9c139 100644
--- a/pkgs/by-name/me/metasploit/Gemfile.lock
+++ b/pkgs/by-name/me/metasploit/Gemfile.lock
@@ -1,9 +1,9 @@
 GIT
   remote: https://github.com/rapid7/metasploit-framework
-  revision: 852d34c265298ab4fe8136d3b73e7639d61cd69e
-  ref: refs/tags/6.5.3
+  revision: c9f124a1cc4f3c4c62c43322733b7ff8736767d1
+  ref: refs/tags/6.5.6
   specs:
-    metasploit-framework (6.5.3)
+    metasploit-framework (6.5.6)
       aarch64
       abbrev
       actionpack (~> 8.0.5)
@@ -44,7 +44,7 @@ GIT
       jsobfu
       json
       lru_redux
-      mcp (= 0.13.0)
+      mcp
       metasm
       metasploit-concern
       metasploit-credential (>= 6.0.21)
@@ -53,7 +53,7 @@ GIT
       metasploit_data_models (>= 6.0.15)
       metasploit_payloads-mettle (= 1.0.48)
       mqtt
-      msgpack (~> 1.6.0)
+      msgpack
       mutex_m
       nessus_rest
       net-imap
@@ -92,7 +92,7 @@ GIT
       rex-mime
       rex-nop
       rex-ole
-      rex-powershell
+      rex-powershell (>= 0.1.105)
       rex-random_identifier
       rex-registry
       rex-rop_builder
@@ -173,7 +173,7 @@ GEM
     arel-helpers (2.17.0)
       activerecord (>= 3.1.0)
     aws-eventstream (1.4.0)
-    aws-partitions (1.1283.0)
+    aws-partitions (1.1293.0)
     aws-sdk-core (3.254.1)
       aws-eventstream (~> 1, >= 1.3.0)
       aws-partitions (~> 1, >= 1.992.0)
@@ -182,7 +182,7 @@ GEM
       bigdecimal
       jmespath (~> 1, >= 1.6.1)
       logger
-    aws-sdk-ec2 (1.644.0)
+    aws-sdk-ec2 (1.645.0)
       aws-sdk-core (~> 3, >= 3.254.0)
       aws-sigv4 (~> 1.5)
     aws-sdk-ec2instanceconnect (1.74.0)
@@ -194,7 +194,7 @@ GEM
     aws-sdk-kms (1.130.0)
       aws-sdk-core (~> 3, >= 3.254.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-s3 (1.229.0)
+    aws-sdk-s3 (1.230.0)
       aws-sdk-core (~> 3, >= 3.254.1)
       aws-sdk-kms (~> 1)
       aws-sigv4 (~> 1.5)
@@ -207,7 +207,7 @@ GEM
     bcrypt (3.1.22)
     bcrypt_pbkdf (1.1.2)
     benchmark (0.5.0)
-    bigdecimal (4.1.2)
+    bigdecimal (4.1.3)
     bindata (2.4.15)
     bootsnap (1.26.0)
       msgpack (~> 1.5)
@@ -225,10 +225,10 @@ GEM
       base64 (>= 0.2)
       logger (~> 1.6)
       simpleidn (~> 0.2.1)
-    domain_name (0.6.20260902)
+    domain_name (0.6.20260921)
     drb (2.2.3)
     ed25519 (1.4.0)
-    elftools (2.1.0)
+    elftools (2.2.0)
       bindata (>= 2, < 4)
     em-http-request (1.1.7)
       addressable (>= 2.3.4)
@@ -244,7 +244,7 @@ GEM
     eventmachine (1.2.7)
     faker (3.8.0)
       i18n (>= 1.8.11, < 2)
-    faraday (2.14.3)
+    faraday (2.14.4)
       faraday-net_http (>= 2.0, < 3.5)
       json
       logger
@@ -265,6 +265,7 @@ GEM
     gyoku (1.4.0)
       builder (>= 2.1.2)
       rexml (~> 3.0)
+    hana (1.3.7)
     hashery (2.1.2)
     hrr_rb_ssh (0.4.2)
     hrr_rb_ssh-ed25519 (0.4.2)
@@ -278,7 +279,7 @@ GEM
       mutex_m
     i18n (1.15.2)
       concurrent-ruby (~> 1.0)
-    io-console (0.9.2)
+    io-console (0.9.4)
     ipaddr (1.2.9)
     irb (1.18.0)
       pp (>= 0.6.0)
@@ -288,28 +289,26 @@ GEM
     jmespath (1.6.2)
     jsobfu (0.4.2)
       rkelly-remix
-    json (2.21.2)
-    json-schema (6.2.0)
-      addressable (~> 2.8)
-      bigdecimal (>= 3.1, < 5)
-    little-plugger (1.1.4)
+    json (3.0.2)
+    json_schemer (2.5.0)
+      bigdecimal
+      hana (~> 1.3)
+      regexp_parser (~> 2.0)
+      simpleidn (~> 0.2)
     logger (1.7.0)
-    logging (2.4.0)
-      little-plugger (~> 1.1)
-      multi_json (~> 1.14)
     loofah (2.25.2)
       crass (~> 1.0.2)
       nokogiri (>= 1.12.0)
     lru_redux (1.1.0)
-    mcp (0.13.0)
-      json-schema (>= 4.1)
+    mcp (1.7.0)
+      json_schemer (>= 2.4)
     metasm (1.0.6)
-    metasploit-concern (5.0.6)
-      activemodel (>= 7.0, < 8.1)
-      activesupport (>= 7.0, < 8.1)
+    metasploit-concern (5.0.7)
+      activemodel (>= 7.0, < 9.0)
+      activesupport (>= 7.0, < 9.0)
       drb
       mutex_m
-      railties (>= 7.0, < 8.1)
+      railties (>= 7.0, < 9.0)
       zeitwerk
     metasploit-credential (6.0.26)
       bigdecimal
@@ -325,17 +324,17 @@ GEM
       rex-socket
       rubyntlm
       rubyzip (>= 3.1.1, < 4.0)
-    metasploit-model (5.0.5)
-      activemodel (>= 7.0, < 8.1)
-      activesupport (>= 7.0, < 8.1)
+    metasploit-model (5.0.6)
+      activemodel (>= 7.0, < 9.0)
+      activesupport (>= 7.0, < 9.0)
       bigdecimal
       drb
       mutex_m
-      railties (>= 7.0, < 8.1)
+      railties (>= 7.0, < 9.0)
     metasploit-payloads (2.0.247)
-    metasploit_data_models (6.0.18)
-      activerecord (>= 7.0, < 8.1)
-      activesupport (>= 7.0, < 8.1)
+    metasploit_data_models (6.0.19)
+      activerecord (>= 7.0, < 9.0)
+      activesupport (>= 7.0, < 9.0)
       arel-helpers
       bigdecimal
       drb
@@ -343,40 +342,40 @@ GEM
       metasploit-model (>= 5.0.4)
       mutex_m
       pg
-      railties (>= 7.0, < 8.1)
+      railties (>= 7.0, < 9.0)
       recog
       webrick
     metasploit_payloads-mettle (1.0.48)
     mime-types (3.7.0)
       logger
       mime-types-data (~> 3.2025, >= 3.2025.0507)
-    mime-types-data (3.2026.0701)
+    mime-types-data (3.2026.1006)
     mini_portile2 (2.8.9)
     minitest (6.0.6)
       drb (~> 2.0)
       prism (~> 1.5)
     mqtt (0.7.0)
       logger
-    msgpack (1.6.1)
-    multi_json (1.21.1)
+    msgpack (1.8.5)
     mustermann (3.1.1)
     mutex_m (0.3.0)
     nessus_rest (0.1.6)
-    net-http (0.9.1)
+    net-http (0.10.0)
+      net-protocol (>= 0.3.0)
       uri (>= 0.11.1)
-    net-imap (0.6.6)
+    net-imap (0.6.7)
       date
       net-protocol
     net-ldap (0.20.0)
       base64
       ostruct
-    net-protocol (0.3.0)
+    net-protocol (0.4.0)
       timeout
     net-sftp (4.0.0)
       net-ssh (>= 5.0.0, < 8.0.0)
-    net-smtp (0.5.1)
+    net-smtp (0.5.2)
       net-protocol
-    net-ssh (7.3.3)
+    net-ssh (7.3.6)
     netrc (0.11.0)
     network_interface (0.0.4)
     nexpose (7.3.0)
@@ -399,7 +398,7 @@ GEM
     ostruct (0.6.3)
     packetfu (2.0.0)
       pcaprub (~> 0.13.1)
-    parallel (2.1.0)
+    parallel (2.3.0)
     patch_finder (1.0.2)
     pcaprub (0.13.3)
     pdf-reader (2.16.0)
@@ -407,10 +406,10 @@ GEM
       afm (>= 0.2.1, < 2)
       hashery (~> 2.0)
       ttfunk
-    pg (1.6.3)
+    pg (1.7.0)
     pp (0.6.4)
       prettyprint
-    prettyprint (0.2.0)
+    prettyprint (0.2.1)
     prism (1.9.0)
     public_suffix (7.0.5)
     puma (8.0.2)
@@ -452,14 +451,15 @@ GEM
       logger
       prism (>= 1.6.0)
       tsort
-    rdoc (8.0.0)
+    rdoc (8.1.0)
       erb
       prism (>= 1.6.0)
       rbs (>= 4.0.0)
       tsort
-    recog (3.1.35)
+    recog (3.1.36)
       nokogiri
     redcarpet (3.6.1)
+    regexp_parser (2.13.1)
     reline (0.7.0)
       io-console (~> 0.5)
     rest-client (2.1.0)
@@ -528,18 +528,19 @@ GEM
       forwardable
       ipaddr
     rkelly-remix (0.0.7)
-    ruby-macho (6.0.0)
+    ruby-macho (7.0.0)
     ruby-mysql (4.2.1)
     ruby-rc4 (0.1.5)
-    ruby_smb (3.3.22)
+    ruby_smb (3.3.25)
       bindata (= 2.4.15)
       openssl-ccm
       openssl-cmac
+      rasn1 (>= 0.12)
       rubyntlm (>= 0.6.5)
       windows_error (>= 0.1.4)
-    rubyntlm (0.6.5)
+    rubyntlm (0.6.8)
       base64
-    rubyzip (3.6.0)
+    rubyzip (3.7.0)
     sawyer (0.9.3)
       addressable (>= 2.3.5)
       faraday (>= 0.17.3, < 3)
@@ -572,10 +573,10 @@ GEM
     ttfunk (1.7.0)
     tzinfo (2.0.6)
       concurrent-ruby (~> 1.0)
-    tzinfo-data (1.2026.3)
+    tzinfo-data (1.2026.5)
       tzinfo (>= 1.0.0)
     unix-crypt (1.3.2)
-    uri (1.1.1)
+    uri (1.1.2)
     useragent (0.16.11)
     warden (1.2.9)
       rack (>= 2.0.9)
@@ -586,13 +587,14 @@ GEM
     websocket-extensions (0.1.5)
     win32api (0.1.0)
     windows_error (0.1.6)
-    winrm (2.3.9)
+    winrm (2.4.1)
+      base64 (~> 0.2)
       builder (>= 2.1.2)
       erubi (~> 1.8)
       gssapi (~> 1.2)
       gyoku (~> 1.0)
       httpclient (~> 2.2, >= 2.2.0.2)
-      logging (>= 1.6.1, < 3.0)
+      logger (~> 1.6)
       nori (~> 2.0, >= 2.7.1)
       rexml (~> 3.0)
       rubyntlm (~> 0.6.0, >= 0.6.3)
diff --git a/pkgs/by-name/me/metasploit/gemset.nix b/pkgs/by-name/me/metasploit/gemset.nix
index e2be5fab2c37..3f9bb632852c 100644
--- a/pkgs/by-name/me/metasploit/gemset.nix
+++ b/pkgs/by-name/me/metasploit/gemset.nix
@@ -124,10 +124,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ppin425pfd6agxbyqmav7vb60yl0k94f6h4laqc4zpbcp5sjnqj";
+      sha256 = "0p3jrq8g5r6q8ifwsppvwrl459hmlc8b6dgvb91mpix7hy004g6m";
       type = "gem";
     };
-    version = "1.1283.0";
+    version = "1.1293.0";
   };
   aws-sdk-core = {
     groups = [ "default" ];
@@ -144,10 +144,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "177514whbsdapxn2svmwwvjdzji6zy784v7l3p40df9kjvhf4jwq";
+      sha256 = "1nh24bfv7wyffj4c5rmh8axwvxjyxda0msc25lf5rpz7ichqj1p6";
       type = "gem";
     };
-    version = "1.644.0";
+    version = "1.645.0";
   };
   aws-sdk-ec2instanceconnect = {
     groups = [ "default" ];
@@ -184,10 +184,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15pma52a4n5rzgkr8kixvfxc3dmals1s78605rfm1cvm308imlbx";
+      sha256 = "0wzwsfbxfxia6sa66frkq0iv8f8mhiflvklhb05jdn0gfsq5g4fg";
       type = "gem";
     };
-    version = "1.229.0";
+    version = "1.230.0";
   };
   aws-sdk-ssm = {
     groups = [ "default" ];
@@ -254,10 +254,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g9zi8c4i7g8zz0c3hxrw6mblrjvgn7akys60clb9si7c1k1gljk";
+      sha256 = "0rng45p4vc3f6nac44cnylwch7rj4zsff3icdz6c7garwpjy3sv1";
       type = "gem";
     };
-    version = "4.1.2";
+    version = "4.1.3";
   };
   bindata = {
     groups = [ "default" ];
@@ -394,10 +394,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hm08nyab376ix98d2mb6ka47q9qzzg4ylzn0bn8bp3p1a77zb2g";
+      sha256 = "0vgfimffni6yryk76k7grvixisaikbhc925fs3z07rpsd6gr8ddk";
       type = "gem";
     };
-    version = "0.6.20260902";
+    version = "0.6.20260921";
   };
   drb = {
     groups = [ "default" ];
@@ -424,10 +424,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x0abdmccikmnahfhcyfzd23lkzs1m8kbq5c4q0y5y6ri5rr64f1";
+      sha256 = "1n9j3j68s5g77sr7lddnllnbqdgfj7slcn96x4sa529vpxa7vqc6";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "2.2.0";
   };
   em-http-request = {
     groups = [ "default" ];
@@ -494,10 +494,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y7j6yzv07zggic6g0p2v1ivnvkzsbqjnfdl4215qqb6cxz290hq";
+      sha256 = "0vmb5wpiz7mf2r6vjvhvfp38rrfvqjzmv7m3max0s6v28j641d4v";
       type = "gem";
     };
-    version = "2.14.3";
+    version = "2.14.4";
   };
   faraday-net_http = {
     groups = [ "default" ];
@@ -599,6 +599,16 @@
     };
     version = "1.4.0";
   };
+  hana = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "03cvrv2wl25j9n4n509hjvqnmwa60k92j741b64a1zjisr1dn9al";
+      type = "gem";
+    };
+    version = "1.3.7";
+  };
   hashery = {
     groups = [ "default" ];
     platforms = [ ];
@@ -684,10 +694,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "026v93kja19bfslnwi9xfq2dj4r89kkwdprim4whjg6h3n4lz9zg";
+      sha256 = "1cgvhm0d4awr8j42b8v1nl1jfgx45ihv8mylargfi3lj697k00x4";
       type = "gem";
     };
-    version = "0.9.2";
+    version = "0.9.4";
   };
   ipaddr = {
     groups = [ "default" ];
@@ -734,30 +744,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0shwgjqbj856mb6m9kgkpy08nhym2gdvc2yaprlimfmky9y3n78z";
+      sha256 = "1pqrpn0wkxvhcrwm4i0z9ailjj7if45zkkih0hij2k1q25xpwvcf";
       type = "gem";
     };
-    version = "2.21.2";
-  };
-  json-schema = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0rinh4347nvl9jm0r4mk7gi1zh1iz367w3dxn8d2r8j5v1pg9gz8";
-      type = "gem";
-    };
-    version = "6.2.0";
+    version = "3.0.2";
   };
-  little-plugger = {
+  json_schemer = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1frilv82dyxnlg8k1jhrvyd73l6k17mxc5vwxx080r4x1p04gwym";
+      sha256 = "15p31bq932bfpsi1wgrkgwm71l7z1h1w53q6vl44w6kjrr6gn09g";
       type = "gem";
     };
-    version = "1.1.4";
+    version = "2.5.0";
   };
   logger = {
     groups = [ "default" ];
@@ -769,16 +769,6 @@
     };
     version = "1.7.0";
   };
-  logging = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jqcq2yxh973f3aw63nd3wxhqyhkncz3pf8v2gs3df0iqair725s";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
   loofah = {
     groups = [ "default" ];
     platforms = [ ];
@@ -804,10 +794,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mdigs4shvxkbs7fyhw8fss9fn4wd1lv9921iq27ply8kkn74plf";
+      sha256 = "1dzb1j5iismzshkd20hchf24rxnmm9bpq93gg9vv0j5rfw8jdwxx";
       type = "gem";
     };
-    version = "0.13.0";
+    version = "1.7.0";
   };
   metasm = {
     groups = [ "default" ];
@@ -824,10 +814,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11frhqg5vh9dqk3q3lv5grdd3r8yhxz2qpq87wrr3cl31569bg1p";
+      sha256 = "04x0pj4ks26ix65h4pgb49k4h4ql13p9n8y7nypd2cn20cxv89zg";
       type = "gem";
     };
-    version = "5.0.6";
+    version = "5.0.7";
   };
   metasploit-credential = {
     groups = [ "default" ];
@@ -844,22 +834,22 @@
     platforms = [ ];
     source = {
       fetchSubmodules = false;
-      rev = "852d34c265298ab4fe8136d3b73e7639d61cd69e";
-      sha256 = "17v4vc38ah60b8kbpsmn0gv6qn4i91schc1bgldgs8hr3hmd53di";
+      rev = "c9f124a1cc4f3c4c62c43322733b7ff8736767d1";
+      sha256 = "0v2vqqa0d6lfykk96f13v2zia5a3a2ygf2z7p1vmhszwwbpdldfk";
       type = "git";
       url = "https://github.com/rapid7/metasploit-framework";
     };
-    version = "6.5.3";
+    version = "6.5.6";
   };
   metasploit-model = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0b6d18pd56ghcvkkzxdda9g0m3ydmppv8fjjpppzplnx18ccs1sj";
+      sha256 = "1wpmi8b9w9yj8yvysq8p5b7ymb2jbxlzskba0l3g4vgj9xzyq063";
       type = "gem";
     };
-    version = "5.0.5";
+    version = "5.0.6";
   };
   metasploit-payloads = {
     groups = [ "default" ];
@@ -876,10 +866,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13f5kn8q6p7wvxyi1pxdlf9v0nmfh2fc93n4fwms6g83xc30sdmh";
+      sha256 = "00nvk6y0n4x8cy78r9qd51h8y6rzfy6nhfvjzl9x70b6d4n1rq71";
       type = "gem";
     };
-    version = "6.0.18";
+    version = "6.0.19";
   };
   metasploit_payloads-mettle = {
     groups = [ "default" ];
@@ -906,10 +896,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03vkd9g09jnxsp8mdacvjbplrrqfl5l26n50kd4kdn49zghi326d";
+      sha256 = "0bxfwiafwy50qlq5pz9kc61mcx21jg8gj1afb29z8mzqzprp6yb5";
       type = "gem";
     };
-    version = "3.2026.0701";
+    version = "3.2026.1006";
   };
   mini_portile2 = {
     groups = [ "default" ];
@@ -946,20 +936,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jr9grsdnlb8wgd9by7mhsc9c1wixijh9an4m4yq1ph0jg26x9rk";
+      sha256 = "1fhpfl9fznn6wi39xh05crswigywvyiw3rn0cbjf7prmgfm9whcp";
       type = "gem";
     };
-    version = "1.6.1";
-  };
-  multi_json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1040lr5y2phn7avdyam6zw6ikprlmk77biw3yhclsfwfh0qnl4p6";
-      type = "gem";
-    };
-    version = "1.21.1";
+    version = "1.8.5";
   };
   mustermann = {
     groups = [ "default" ];
@@ -996,20 +976,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15k96fj6qwbaiv6g52l538ass95ds1qwgynqdridz29yqrkhpfi5";
+      sha256 = "09vwk1kab811q2qyk9yh9imc6naz22zzfarzqirljwh5gbizcbqs";
       type = "gem";
     };
-    version = "0.9.1";
+    version = "0.10.0";
   };
   net-imap = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1px886qvws5zvqphy5cysj8vg01lym0w7vs9wq1h41pk1pjlxaln";
+      sha256 = "0q1nq8mx22v9sn1296s45nm6dni42y3m3s1f4pg5dn3mx4xmgjdm";
       type = "gem";
     };
-    version = "0.6.6";
+    version = "0.6.7";
   };
   net-ldap = {
     groups = [ "default" ];
@@ -1026,10 +1006,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wklahcafcib6jwrr3angj7zzcb9csq3c0xj3axldb8w9wyhqcds";
+      sha256 = "0ly8x39gr23blbmfwfyy14lb2v9kg8bj5x0b2r2llyb4dy60rygr";
       type = "gem";
     };
-    version = "0.3.0";
+    version = "0.4.0";
   };
   net-sftp = {
     groups = [ "default" ];
@@ -1046,20 +1026,20 @@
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
   net-ssh = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sp8hvrk1jkkb3wpizhrkkl0s8agglwjj3f0dvvcw7f5n9cfy7c3";
+      sha256 = "0jyf11l0p7nqkd5hwwz46gkshwfqh049gbhj3qigbfajwzfdwr1k";
       type = "gem";
     };
-    version = "7.3.3";
+    version = "7.3.6";
   };
   netrc = {
     groups = [ "default" ];
@@ -1200,10 +1180,10 @@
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
   patch_finder = {
     groups = [ "default" ];
@@ -1240,10 +1220,10 @@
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
   pp = {
     groups = [ "default" ];
@@ -1260,10 +1240,10 @@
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
@@ -1430,20 +1410,20 @@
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
   recog = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jwgzwr6j1bcjcmjdk14j50yf58dqja7z3msn1w3bi0kzsh2j9qk";
+      sha256 = "0bb1l8aj2m6dyr3ifa0rvya9rza42b5bhga4y2d40iivldsa1ppk";
       type = "gem";
     };
-    version = "3.1.35";
+    version = "3.1.36";
   };
   redcarpet = {
     groups = [ "default" ];
@@ -1455,6 +1435,16 @@
     };
     version = "3.6.1";
   };
+  regexp_parser = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jxl6c5cagjz5i5n9jplhdy2izad6wapmwgfhqggb22nqfvvdvas";
+      type = "gem";
+    };
+    version = "2.13.1";
+  };
   reline = {
     groups = [ "default" ];
     platforms = [ ];
@@ -1690,10 +1680,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13hcq278vzf5pfswxdc0dvqhkgww0i3kwlj5l1167l34apzibbkv";
+      sha256 = "0adm87959axamsbh9z7hbfgb4g2pvaqwg6y68vsss7lgx5hxwr42";
       type = "gem";
     };
-    version = "6.0.0";
+    version = "7.0.0";
   };
   ruby-mysql = {
     groups = [ "default" ];
@@ -1720,30 +1710,30 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rp8zvi7skm9i5fl8p7rr0fnriprfx28g84l08ii6pn9qgf3zgp8";
+      sha256 = "1hq6pvwih3s3ng42blvl2ghhr4zr3k2ps774h0af98k7r5kfnc4h";
       type = "gem";
     };
-    version = "3.3.22";
+    version = "3.3.25";
   };
   rubyntlm = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x8l0d1v88m40mby4jvgal46137cv8gga2lk7zlrxqlsp41380a7";
+      sha256 = "1md07jjlpw2ifywa509iffl7lhj03yj1vr6k410dnh5fzigs8jh5";
       type = "gem";
     };
-    version = "0.6.5";
+    version = "0.6.8";
   };
   rubyzip = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15dnb2admqpyw6ipxbaqj4cnfwldwkm11gwrzlf2sa329pa99296";
+      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
       type = "gem";
     };
-    version = "3.6.0";
+    version = "3.7.0";
   };
   sawyer = {
     groups = [ "default" ];
@@ -1920,10 +1910,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ygpikd3hdqsi16gqh33r5al1b9xdwrv2wl3rw210g7iar9vr3s7";
+      sha256 = "0i8nm0ipv5w5g258x7lfdj3abl0br7jrnp3v7bvh85qbaid3rp0b";
       type = "gem";
     };
-    version = "1.2026.3";
+    version = "1.2026.5";
   };
   unix-crypt = {
     groups = [ "default" ];
@@ -1940,10 +1930,10 @@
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
     groups = [ "default" ];
@@ -2020,10 +2010,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01jxpshw5kx5ha21ymaaj14vibv5bvm0dd80ccc6xl3jaxy7cszg";
+      sha256 = "0whmmxvjancs90npw4rgca99i5wvpprk7nzg350q7wqqxih7m3wz";
       type = "gem";
     };
-    version = "2.3.9";
+    version = "2.4.1";
   };
   xdr = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/me/metasploit/package.nix b/pkgs/by-name/me/metasploit/package.nix
index c13a9ed5a9cd..51eb43f40d73 100644
--- a/pkgs/by-name/me/metasploit/package.nix
+++ b/pkgs/by-name/me/metasploit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metasploit-framework";
-  version = "6.5.3";
+  version = "6.5.6";
 
   src = fetchFromGitHub {
     owner = "rapid7";
     repo = "metasploit-framework";
     tag = finalAttrs.version;
-    hash = "sha256-sY3SKhwZIv0afSswyHRIkVhs9gO26rsmWsBAhQbbZJ8=";
+    hash = "sha256-0zXa7uL8a1h3uOcL97xQQxUVv9gjOJPm9I6aBhTGW2w=";
   };
 
   __structuredAttrs = true;
