From: "74k1" <git.t@betsumei.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_sure:_0.7.2_=E2=86=92_v0.7.5-hotfix.2?=
Date: Tue, 20 Oct 2026 09:03:59 +0000
Message-ID: <576301.patch.a8852459f800@nixpkgs.nixlore.dev>
In-Reply-To: <576301@nixpkgs.nixlore.dev>
References: <576301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576301/commits/a8852459f800de635f3b31f598ddbad0d7f9cb55
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sure/package.nix          |   8 --
 pkgs/by-name/su/sure/rubyEnv/Gemfile      |   9 +-
 pkgs/by-name/su/sure/rubyEnv/Gemfile.lock |  69 +++++-----
 pkgs/by-name/su/sure/rubyEnv/gemset.nix   | 147 ++++++++++++++--------
 pkgs/by-name/su/sure/sources.json         |   4 +-
 pkgs/by-name/su/sure/update.sh            |   2 +-
 6 files changed, 139 insertions(+), 100 deletions(-)

diff --git a/pkgs/by-name/su/sure/package.nix b/pkgs/by-name/su/sure/package.nix
index c8701585de15..cc23bc6e5424 100644
--- a/pkgs/by-name/su/sure/package.nix
+++ b/pkgs/by-name/su/sure/package.nix
@@ -3,7 +3,6 @@
   lib,
   bundlerEnv,
   fetchFromGitHub,
-  fetchpatch,
   ruby_3_4,
   stdenv,
   tailwindcss_4,
@@ -21,13 +20,6 @@ let
         ;
       tag = sources.version;
     };
-    patches = [
-      (fetchpatch {
-        name = "CVE-2026-66066.patch";
-        url = "https://github.com/we-promise/sure/commit/40a678fe8f774bb144e023c2abab1ac37f7c8d36.patch";
-        hash = "sha256-ocm4CZonT+J8jLw6Ftr36Fb/rguP0nATnW5aGSpUizY=";
-      })
-    ];
     postPatch = ''
       cp -f ${./rubyEnv/Gemfile} ./Gemfile
       cp -f ${./rubyEnv/Gemfile.lock} ./Gemfile.lock
diff --git a/pkgs/by-name/su/sure/rubyEnv/Gemfile b/pkgs/by-name/su/sure/rubyEnv/Gemfile
index 37c9aa31e278..e50aa0bd9646 100644
--- a/pkgs/by-name/su/sure/rubyEnv/Gemfile
+++ b/pkgs/by-name/su/sure/rubyEnv/Gemfile
@@ -59,6 +59,7 @@ gem "image_processing", ">= 1.2"
 gem "ostruct"
 gem "bcrypt", "~> 3.1"
 gem "jwt"
+gem "apnotic", "~> 1.8"
 gem "jbuilder"
 gem "countries"
 
@@ -75,19 +76,19 @@ gem "octokit"
 gem "pagy"
 gem "rails-i18n"
 gem "rails-settings-cached"
-gem "tzinfo-data"
+gem "tzinfo-data", platforms: %i[mswin mswin64 mingw x64_mingw jruby]
 gem "csv"
 gem "rchardet" # Character encoding detection
 gem "redcarpet"
 gem "stripe"
 gem "plaid"
-gem "snaptrade", "~> 2.0"
 gem "httparty"
 gem "rotp", "~> 6.3"
 gem "rqrcode", "~> 3.0"
 gem "webauthn", "~> 3.4"
+gem "websocket-driver", "~> 0.8"
 gem "activerecord-import"
-gem "rubyzip", "~> 2.3"
+gem "rubyzip", "~> 3.4"
 gem "pdf-reader", "~> 2.12"
 
 # OpenID Connect, OAuth & SAML authentication
@@ -108,7 +109,7 @@ gem "anthropic", "~> 1.0"
 gem "langfuse-ruby", "~> 0.1.4", require: "langfuse"
 
 group :development, :test do
-  gem "debug"
+  gem "debug", platforms: %i[mri mswin mswin64 mingw x64_mingw]
   gem "brakeman", require: false
   gem "rubocop-rails-omakase", require: false
   gem "i18n-tasks"
diff --git a/pkgs/by-name/su/sure/rubyEnv/Gemfile.lock b/pkgs/by-name/su/sure/rubyEnv/Gemfile.lock
index 2a7be71e680d..39ed37b6ffa9 100644
--- a/pkgs/by-name/su/sure/rubyEnv/Gemfile.lock
+++ b/pkgs/by-name/su/sure/rubyEnv/Gemfile.lock
@@ -92,8 +92,14 @@ GEM
       cgi
       connection_pool
       standardwebhooks
+    apnotic (1.8.0)
+      base64
+      connection_pool (>= 2, < 4)
+      net-http2 (>= 0.18.3, < 2)
     ast (2.4.3)
     attr_required (1.0.2)
+    auth-sanitizer (0.2.3)
+      version_gem (~> 1.1, >= 1.1.14)
     aws-eventstream (1.4.0)
     aws-partitions (1.1196.0)
     aws-sdk-core (3.240.0)
@@ -157,12 +163,13 @@ GEM
     crack (1.0.0)
       bigdecimal
       rexml
-    crass (1.0.6)
+    crass (1.0.7)
     cronex (0.15.0)
       tzinfo
       unicode (>= 0.4.4.5)
-    css_parser (1.22.0)
+    css_parser (3.0.0)
       addressable
+      ssrf_filter (~> 1.5)
     csv (3.3.5)
     date (3.5.1)
     debug (1.11.0)
@@ -283,7 +290,8 @@ GEM
       signet (>= 0.16, < 2.a)
     hashdiff (1.2.0)
     hashery (2.1.2)
-    hashie (5.0.0)
+    hashie (5.1.0)
+      logger
     heapy (0.2.0)
       thor
     highline (3.1.2)
@@ -299,6 +307,7 @@ GEM
       turbo-rails (>= 1.2)
     htmlbeautifier (1.4.3)
     htmlentities (4.3.4)
+    http-2 (1.2.1)
     httparty (0.24.0)
       csv
       mini_mime (>= 1.0.0)
@@ -336,7 +345,7 @@ GEM
       actionview (>= 5.0.0)
       activesupport (>= 5.0.0)
     jmespath (1.6.2)
-    json (2.19.9)
+    json (2.21.2)
     json-jwt (1.16.7)
       activesupport (>= 4.2)
       aes_key_wrap
@@ -347,7 +356,7 @@ GEM
     json-schema (5.2.2)
       addressable (~> 2.8)
       bigdecimal (~> 3.1)
-    jwt (2.10.2)
+    jwt (2.10.3)
       base64
     langfuse-ruby (0.1.4)
       concurrent-ruby (~> 1.0)
@@ -377,7 +386,7 @@ GEM
       logtail (~> 0.1, >= 0.1.14)
       logtail-rack (~> 0.1)
       railties (>= 5.0.0)
-    loofah (2.25.1)
+    loofah (2.25.2)
       crass (~> 1.0.2)
       nokogiri (>= 1.12.0)
     lookbook (2.3.11)
@@ -394,7 +403,7 @@ GEM
       zeitwerk (~> 2.5)
     lucide-rails (0.7.3)
       railties (>= 4.1.0)
-    mail (2.9.0)
+    mail (2.9.1)
       logger
       mini_mime (>= 0.1.1)
       net-imap
@@ -412,20 +421,22 @@ GEM
     minitest (5.27.0)
     mocha (2.7.1)
       ruby2_keywords (>= 0.0.5)
-    msgpack (1.8.0)
+    msgpack (1.8.2)
     multi_json (1.20.1)
-    multi_xml (0.8.0)
+    multi_xml (0.9.1)
       bigdecimal (>= 3.1, < 5)
     multipart-post (2.4.1)
     mutex_m (0.3.0)
     net-http (0.9.1)
       uri (>= 0.11.1)
-    net-imap (0.6.4.1)
+    net-http2 (0.19.0)
+      http-2 (>= 1.0)
+    net-imap (0.6.6)
       date
       net-protocol
     net-pop (0.1.2)
       net-protocol
-    net-protocol (0.2.2)
+    net-protocol (0.3.0)
       timeout
     net-smtp (0.5.1)
       net-protocol
@@ -449,14 +460,15 @@ GEM
       racc (~> 1.4)
     nokogiri (1.19.4-x86_64-linux-musl)
       racc (~> 1.4)
-    oauth2 (2.0.18)
+    oauth2 (2.0.22)
+      auth-sanitizer (~> 0.2, >= 0.2.1)
       faraday (>= 0.17.3, < 4.0)
       jwt (>= 1.0, < 4.0)
       logger (~> 1.2)
       multi_xml (~> 0.5)
       rack (>= 1.2, < 4)
-      snaky_hash (~> 2.0, >= 2.0.3)
-      version_gem (~> 1.1, >= 1.1.9)
+      snaky_hash (~> 2.0, >= 2.0.5)
+      version_gem (~> 1.1, >= 1.1.11)
     octokit (10.0.0)
       faraday (>= 1, < 3)
       sawyer (~> 0.9)
@@ -585,8 +597,8 @@ GEM
       activesupport (>= 5.0.0)
       minitest
       nokogiri (>= 1.6)
-    rails-html-sanitizer (1.7.0)
-      loofah (~> 2.25)
+    rails-html-sanitizer (1.7.1)
+      loofah (~> 2.25, >= 2.25.2)
       nokogiri (>= 1.15.7, != 1.16.7, != 1.16.6, != 1.16.5, != 1.16.4, != 1.16.3, != 1.16.2, != 1.16.1, != 1.16.0.rc1, != 1.16.0)
     rails-i18n (8.1.0)
       i18n (>= 0.7, < 2)
@@ -711,18 +723,18 @@ GEM
       ffi (~> 1.12)
       logger
     ruby2_keywords (0.0.5)
-    rubyzip (2.4.1)
+    rubyzip (3.4.0)
     safety_net_attestation (0.5.0)
       jwt (>= 2.0, < 4.0)
     sawyer (0.9.2)
       addressable (>= 2.3.5)
       faraday (>= 0.17.3, < 3)
     securerandom (0.4.1)
-    selenium-webdriver (4.34.0)
+    selenium-webdriver (4.49.0)
       base64 (~> 0.2)
       logger (~> 1.4)
       rexml (~> 3.2, >= 3.2.5)
-      rubyzip (>= 1.2.2, < 3.0)
+      rubyzip (>= 1.2.2, < 4.0)
       websocket (~> 1.0)
     sentry-rails (5.26.0)
       railties (>= 5.0)
@@ -762,12 +774,10 @@ GEM
     skylight (6.0.4)
       activesupport (>= 5.2.0)
     smart_properties (1.17.0)
-    snaky_hash (2.0.3)
+    snaky_hash (2.0.7)
       hashie (>= 0.1.0, < 6)
-      version_gem (>= 1.1.8, < 3)
-    snaptrade (2.0.156)
-      faraday (>= 1.0.1, < 3.0)
-      faraday-multipart (~> 1.0, >= 1.0.4)
+      version_gem (~> 1.1, >= 1.1.14)
+    ssrf_filter (1.5.0)
     stackprof (0.2.27)
     standardwebhooks (1.1.0)
     stimulus-rails (1.3.4)
@@ -806,8 +816,6 @@ GEM
       railties (>= 7.1.0)
     tzinfo (2.0.6)
       concurrent-ruby (~> 1.0)
-    tzinfo-data (1.2026.3)
-      tzinfo (>= 1.0.0)
     uber (0.1.0)
     unaccent (0.4.0)
     unicode (0.4.4.5)
@@ -822,7 +830,7 @@ GEM
     vcr (6.3.1)
       base64
     vernier (1.8.0)
-    version_gem (1.1.9)
+    version_gem (1.1.14)
     view_component (4.12.0)
       actionview (>= 7.1.0)
       activesupport (>= 7.1.0)
@@ -849,7 +857,7 @@ GEM
       crack (>= 0.3.2)
       hashdiff (>= 0.4.0, < 2.0.0)
     websocket (1.2.11)
-    websocket-driver (0.8.1)
+    websocket-driver (0.8.2)
       base64
       websocket-extensions (>= 0.1.0)
     websocket-extensions (0.1.5)
@@ -874,6 +882,7 @@ DEPENDENCIES
   activerecord-import
   after_commit_everywhere (~> 1.0)
   anthropic (~> 1.0)
+  apnotic (~> 1.8)
   aws-sdk-s3 (~> 1.208.0)
   bcrypt (~> 3.1)
   benchmark-ips
@@ -944,7 +953,7 @@ DEPENDENCIES
   rubocop-rails-omakase
   ruby-lsp-rails
   ruby-openai
-  rubyzip (~> 2.3)
+  rubyzip (~> 3.4)
   selenium-webdriver
   sentry-rails
   sentry-ruby
@@ -954,7 +963,6 @@ DEPENDENCIES
   sidekiq-unique-jobs
   simplecov
   skylight
-  snaptrade (~> 2.0)
   stackprof
   stimulus-rails
   stripe
@@ -967,6 +975,7 @@ DEPENDENCIES
   web-console
   webauthn (~> 3.4)
   webmock
+  websocket-driver (~> 0.8)
 
 RUBY VERSION
    ruby 3.4.9p82
diff --git a/pkgs/by-name/su/sure/rubyEnv/gemset.nix b/pkgs/by-name/su/sure/rubyEnv/gemset.nix
index 083b632eef01..c2957c0be226 100644
--- a/pkgs/by-name/su/sure/rubyEnv/gemset.nix
+++ b/pkgs/by-name/su/sure/rubyEnv/gemset.nix
@@ -316,6 +316,21 @@
     };
     version = "1.43.0";
   };
+  apnotic = {
+    dependencies = [
+      "base64"
+      "connection_pool"
+      "net-http2"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1s8262bvm4s3sk8j6dn14cw7vf3vwkg8plvcqi7yjaks1n1d4f16";
+      type = "gem";
+    };
+    version = "1.8.0";
+  };
   Ascii85 = {
     groups = [ "default" ];
     platforms = [ ];
@@ -350,6 +365,17 @@
     };
     version = "1.0.2";
   };
+  auth-sanitizer = {
+    dependencies = [ "version_gem" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0g1yjdchydvk44v4303rjhb5sfb73nzbrvipnr5cdr7v5k4sl46v";
+      type = "gem";
+    };
+    version = "0.2.3";
+  };
   aws-eventstream = {
     groups = [ "default" ];
     platforms = [ ];
@@ -737,10 +763,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pfl5c0pyqaparxaqxi6s4gfl21bdldwiawrc0aknyvflli60lfw";
+      sha256 = "15djj19ynz3sbw54fsf8n7y3sha8a333f2mgvjfwhr46jhcqg1ll";
       type = "gem";
     };
-    version = "1.0.6";
+    version = "1.0.7";
   };
   cronex = {
     dependencies = [
@@ -757,15 +783,18 @@
     version = "0.15.0";
   };
   css_parser = {
-    dependencies = [ "addressable" ];
+    dependencies = [
+      "addressable"
+      "ssrf_filter"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ha0bcz71z48ahdvc0dp71apnbqnnpgffq0dac2q65y68259hx7j";
+      sha256 = "119q8j23xyb9pifka1n6jjrw04099zpwwdajh5pd10fm7wlfkw7a";
       type = "gem";
     };
-    version = "1.22.0";
+    version = "3.0.0";
   };
   csv = {
     groups = [ "default" ];
@@ -1309,14 +1338,15 @@
     version = "2.1.2";
   };
   hashie = {
+    dependencies = [ "logger" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nh3arcrbz1rc1cr59qm53sdhqm137b258y8rcb4cvd3y98lwv4x";
+      sha256 = "0w1qrab701d3a63aj2qavwc2fpcqmkzzh1w2x93c88zkjqc4frn2";
       type = "gem";
     };
-    version = "5.0.0";
+    version = "5.1.0";
   };
   heapy = {
     dependencies = [ "thor" ];
@@ -1398,6 +1428,16 @@
     };
     version = "4.3.4";
   };
+  http-2 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1dxr01pd43mgmpz9imgr9pn76g1405n30q12rpl8n2x7vavz746j";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
   httparty = {
     dependencies = [
       "csv"
@@ -1565,10 +1605,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16mp8vzgxa8nsa81np042za453j8b0ihpjkf666s7byxrnvjb44v";
+      sha256 = "0shwgjqbj856mb6m9kgkpy08nhym2gdvc2yaprlimfmky9y3n78z";
       type = "gem";
     };
-    version = "2.19.9";
+    version = "2.21.2";
   };
   json-jwt = {
     dependencies = [
@@ -1611,10 +1651,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x64l31nkqjwfv51s2vsm0yqq4cwzrlnji12wvaq761myx3fxq9i";
+      sha256 = "115ll278g3zdvff7b05gfxqc9n74vw9xfzcc8jkv22bkphpkbng4";
       type = "gem";
     };
-    version = "2.10.2";
+    version = "2.10.3";
   };
   langfuse-ruby = {
     dependencies = [
@@ -1776,10 +1816,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "011fdngxzr1p9dq2hxqz7qq1glj2g44xnhaadjqlf48cplywfdnl";
+      sha256 = "062r891hxis58j5q735kk9sj5srxx0rv813f8m95bilsjm3gf1r0";
       type = "gem";
     };
-    version = "2.25.1";
+    version = "2.25.2";
   };
   lookbook = {
     dependencies = [
@@ -1827,10 +1867,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ha9sgkfqna62c1basc17dkx91yk7ppgjq32k4nhrikirlz6g9kg";
+      sha256 = "1s30l5z7jkazgi4m6l6mh80rgsyhh2pp1pa5h70xclsj8z54wmq6";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.9.1";
   };
   marcel = {
     groups = [ "default" ];
@@ -1953,10 +1993,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cnpnbn2yivj9gxkh8mjklbgnpx6nf7b8j2hky01dl0040hy0k76";
+      sha256 = "098d9njb36sdffyhpisp8c1bmh8q6m6bgzn4zfrfipynk4fd2h74";
       type = "gem";
     };
-    version = "1.8.0";
+    version = "1.8.2";
   };
   multi_json = {
     groups = [ "default" ];
@@ -1974,10 +2014,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wyzwvch1a4c77g5zjwjhgf9z5inzngq42b197dm9qzqjb8dqjld";
+      sha256 = "0msflv26i6i3jr9w761k4qdl7cp9zbhymjkn57b1w90pkjsndrvw";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.9.1";
   };
   multipart-post = {
     groups = [ "default" ];
@@ -2013,6 +2053,17 @@
     };
     version = "0.9.1";
   };
+  net-http2 = {
+    dependencies = [ "http-2" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1cla0ii3cizl22ysarczw5inkkalhli8r586zzvjxs7ppy6kph44";
+      type = "gem";
+    };
+    version = "0.19.0";
+  };
   net-imap = {
     dependencies = [
       "date"
@@ -2022,10 +2073,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03ga2h4i5hsk8pdlicyfvqfsbh55vrbikb0nkx9x7vx7fl6kdw19";
+      sha256 = "1px886qvws5zvqphy5cysj8vg01lym0w7vs9wq1h41pk1pjlxaln";
       type = "gem";
     };
-    version = "0.6.4.1";
+    version = "0.6.6";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -2044,10 +2095,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a32l4x73hz200cm587bc29q8q9az278syw3x6fkc9d1lv5y0wxa";
+      sha256 = "0wklahcafcib6jwrr3angj7zzcb9csq3c0xj3axldb8w9wyhqcds";
       type = "gem";
     };
-    version = "0.2.2";
+    version = "0.3.0";
   };
   net-smtp = {
     dependencies = [ "net-protocol" ];
@@ -2093,6 +2144,7 @@
   };
   oauth2 = {
     dependencies = [
+      "auth-sanitizer"
       "faraday"
       "jwt"
       "logger"
@@ -2105,10 +2157,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11rj80dgjz05x5xx93y4bfk9rcn7fl56srj8fgqn7ffzf3j13kxs";
+      sha256 = "19igd2jv3vqrqpqqdf36740g1sln16ibv1npgvdzcsfyr3q6jilg";
       type = "gem";
     };
-    version = "2.0.18";
+    version = "2.0.22";
   };
   octokit = {
     dependencies = [
@@ -2725,10 +2777,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "128y5g3fyi8fds41jasrr4va1jrs7hcamzklk1523k7rxb64bc98";
+      sha256 = "1hi25xz5ijz3kjx4vsiywqbq05mlkas7di8pwc3p6mhyn34sg5z7";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "1.7.1";
   };
   rails-i18n = {
     dependencies = [
@@ -3393,10 +3445,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05an0wz87vkmqwcwyh5rjiaavydfn5f4q1lixcsqkphzvj7chxw5";
+      sha256 = "0yzmmwya4zis5f7zkhhp8p92m1xh2sg6rlbnlhsvc0m3xg4rpqvd";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "3.4.0";
   };
   safety_net_attestation = {
     dependencies = [ "jwt" ];
@@ -3450,10 +3502,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07i7ifp8vpgsn9y9smvndnbx1bkcl9mmxjnq8yrf4vz6rccbfyzc";
+      sha256 = "12fwks0kf5byamizamckh4bv11gkwkh34qbgdcsvpfnalf8z0c5l";
       type = "gem";
     };
-    version = "4.34.0";
+    version = "4.49.0";
   };
   sentry-rails = {
     dependencies = [
@@ -3636,24 +3688,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mnllrwhs7psw6xxs8x5yx85k12qjfdgs8zs0bxm70bfascx58r5";
+      sha256 = "0kfbrd4sgajhnjwhqpk1mb4h10whfx2h5kb0i3j35yd3280cf0kx";
       type = "gem";
     };
-    version = "2.0.3";
+    version = "2.0.7";
   };
-  snaptrade = {
-    dependencies = [
-      "faraday"
-      "faraday-multipart"
-    ];
+  ssrf_filter = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19c6vj1g6iy81czg0z9r28w7mqzfqxp4isg3fzpxgq8x4ihi5s3x";
+      sha256 = "1xlpb8y555frl82cx4q2i922mps36mmn0ajk21kpy3bks6wwsgg0";
       type = "gem";
     };
-    version = "2.0.156";
+    version = "1.5.0";
   };
   stackprof = {
     groups = [ "development" ];
@@ -3869,17 +3917,6 @@
     };
     version = "2.0.6";
   };
-  tzinfo-data = {
-    dependencies = [ "tzinfo" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ygpikd3hdqsi16gqh33r5al1b9xdwrv2wl3rw210g7iar9vr3s7";
-      type = "gem";
-    };
-    version = "1.2026.3";
-  };
   uber = {
     groups = [ "default" ];
     platforms = [ ];
@@ -4003,10 +4040,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "195r5qylwxwqbllnpli9c2pzin0lky6h3fw912h88g2lmri0j6hc";
+      sha256 = "04snz16b89rwmqjw6v7j8jwfqb2f8jrim631fl30cva1x73hcwvb";
       type = "gem";
     };
-    version = "1.1.9";
+    version = "1.1.14";
   };
   view_component = {
     dependencies = [
@@ -4113,10 +4150,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15idgibqpdaj97f734drx8a7k1jcc8wvxlk2nbafac72ihikicjs";
+      sha256 = "0ij19k6034x0c4hw0ywa7wnk5s912r8aq0hhjss10d5z36q5dicp";
       type = "gem";
     };
-    version = "0.8.1";
+    version = "0.8.2";
   };
   websocket-extensions = {
     groups = [
diff --git a/pkgs/by-name/su/sure/sources.json b/pkgs/by-name/su/sure/sources.json
index a46595a67e80..3f99d1746cec 100644
--- a/pkgs/by-name/su/sure/sources.json
+++ b/pkgs/by-name/su/sure/sources.json
@@ -1,6 +1,6 @@
 {
   "owner": "we-promise",
   "repo": "sure",
-  "version": "v0.7.2",
-  "hash": "sha256-YS3aQzvEodbuI2bNZJNgnf28Dzsa8WyxNxILu4YMMyo="
+  "version": "v0.7.5-hotfix.2",
+  "hash": "sha256-79Hw21DN/iyBMjlitfNpM1Y1NCQDsX9omLAL3FqIjYg="
 }
diff --git a/pkgs/by-name/su/sure/update.sh b/pkgs/by-name/su/sure/update.sh
index 73322a076208..c5cbb34e6c7e 100755
--- a/pkgs/by-name/su/sure/update.sh
+++ b/pkgs/by-name/su/sure/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p bundix curl jq nix-update nix-prefetch-github ruby_3_4
+#! nix-shell -i bash -p bundix curl jq nix-update nix-prefetch-github nixfmt ruby_3_4
 set -e
 set -o pipefail
 
