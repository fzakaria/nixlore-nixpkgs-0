From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] evil-winrm: 3.7 -> 4.1
Date: Mon, 28 Sep 2026 08:49:29 +0000
Message-ID: <567783.patch.7422910228e1@nixpkgs.nixlore.dev>
In-Reply-To: <567783@nixpkgs.nixlore.dev>
References: <567783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567783/commits/7422910228e12828a7123a53cd2b729357aa140f
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the packaged source and regenerate the Bundler environment for the v4.1 release. The lock refresh records
the current compatible Ruby dependency set: winrm 2.3.9 -> 2.4.1 replaces the logging gem with logger, and
winrm-fs 1.3.5 -> 1.3.7 moves from rubyzip 2.x to 3.7.0. v4.1 also declares readline-ext, which its release notes
require for remote path completion on Ruby 3.3 and newer, so the Gemfile gains that gem.

Validation: nix-build -A evil-winrm, with versionCheckHook reporting v4.1
---
 pkgs/by-name/ev/evil-winrm/Gemfile      |  1 +
 pkgs/by-name/ev/evil-winrm/Gemfile.lock | 38 +++++-----
 pkgs/by-name/ev/evil-winrm/gemset.nix   | 93 ++++++++++---------------
 pkgs/by-name/ev/evil-winrm/package.nix  |  4 +-
 4 files changed, 59 insertions(+), 77 deletions(-)

diff --git a/pkgs/by-name/ev/evil-winrm/Gemfile b/pkgs/by-name/ev/evil-winrm/Gemfile
index 2105c75d7aaa..7b54219f188b 100644
--- a/pkgs/by-name/ev/evil-winrm/Gemfile
+++ b/pkgs/by-name/ev/evil-winrm/Gemfile
@@ -5,6 +5,7 @@ gem 'csv'
 gem 'fileutils'
 gem 'logger'
 gem 'readline'
+gem 'readline-ext'
 gem 'stringio'
 gem 'syslog'
 gem 'winrm'
diff --git a/pkgs/by-name/ev/evil-winrm/Gemfile.lock b/pkgs/by-name/ev/evil-winrm/Gemfile.lock
index ed156fecffc3..6992f9352979 100644
--- a/pkgs/by-name/ev/evil-winrm/Gemfile.lock
+++ b/pkgs/by-name/ev/evil-winrm/Gemfile.lock
@@ -3,12 +3,12 @@ GEM
   specs:
     base64 (0.3.0)
     benchmark (0.5.0)
-    bigdecimal (3.3.1)
+    bigdecimal (4.1.3)
     builder (3.3.0)
     csv (3.3.6)
     erubi (1.13.1)
-    ffi (1.17.2)
-    fileutils (1.7.3)
+    ffi (1.17.4)
+    fileutils (1.8.0)
     gssapi (1.3.1)
       ffi (>= 1.0.1)
     gyoku (1.4.0)
@@ -17,40 +17,39 @@ GEM
     httpclient (2.9.0)
       mutex_m
     io-console (0.9.4)
-    little-plugger (1.1.4)
     logger (1.7.0)
-    logging (2.4.0)
-      little-plugger (~> 1.1)
-      multi_json (~> 1.14)
-    multi_json (1.17.0)
     mutex_m (0.3.0)
-    nori (2.7.1)
+    nori (2.9.1)
       bigdecimal
+      stringio
     readline (0.0.4)
       reline
+    readline-ext (0.2.0)
     reline (0.7.0)
       io-console (~> 0.5)
     rexml (3.4.4)
-    rubyntlm (0.6.5)
+    rubyntlm (0.6.8)
       base64
-    rubyzip (2.4.1)
-    stringio (3.1.7)
+    rubyzip (3.7.0)
+    stringio (3.2.0)
     syslog (0.4.0)
       logger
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
-    winrm-fs (1.3.5)
-      erubi (~> 1.8)
-      logging (>= 1.6.1, < 3.0)
-      rubyzip (~> 2.0)
+    winrm-fs (1.3.7)
+      benchmark
+      csv (~> 3.3)
+      logger
+      rubyzip (~> 3.4)
       winrm (~> 2.0)
 
 PLATFORMS
@@ -62,10 +61,11 @@ DEPENDENCIES
   fileutils
   logger
   readline
+  readline-ext
   stringio
   syslog
   winrm
   winrm-fs
 
 BUNDLED WITH
-   2.6.9
+   2.7.2
diff --git a/pkgs/by-name/ev/evil-winrm/gemset.nix b/pkgs/by-name/ev/evil-winrm/gemset.nix
index f72aefb0a5a7..4f5cf7c1e358 100644
--- a/pkgs/by-name/ev/evil-winrm/gemset.nix
+++ b/pkgs/by-name/ev/evil-winrm/gemset.nix
@@ -24,10 +24,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0612spks81fvpv2zrrv3371lbs6mwd7w6g5zafglyk75ici1x87a";
+      sha256 = "0rng45p4vc3f6nac44cnylwch7rj4zsff3icdz6c7garwpjy3sv1";
       type = "gem";
     };
-    version = "3.3.1";
+    version = "4.1.3";
   };
   builder = {
     groups = [ "default" ];
@@ -64,20 +64,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19kdyjg3kv7x0ad4xsd4swy5izsbb1vl1rpb6qqcqisr5s23awi9";
+      sha256 = "1kqasqvy8d7r09ri4n6bkdwbk63j7afd9ilsw34nzlgh0qp69ldw";
       type = "gem";
     };
-    version = "1.17.2";
+    version = "1.17.4";
   };
   fileutils = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nmmbvqxssmn9cav5x5sxcw9ab3vqpskdy3nbmsqfjk99f2iw9sp";
+      sha256 = "00kf7icj8r5w9cwlsaymp9qallw8yy5g0n4jyfrbsh159vsisswc";
       type = "gem";
     };
-    version = "1.7.3";
+    version = "1.8.0";
   };
   gssapi = {
     dependencies = [ "ffi" ];
@@ -125,16 +125,6 @@
     };
     version = "0.9.4";
   };
-  little-plugger = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1frilv82dyxnlg8k1jhrvyd73l6k17mxc5vwxx080r4x1p04gwym";
-      type = "gem";
-    };
-    version = "1.1.4";
-  };
   logger = {
     groups = [ "default" ];
     platforms = [ ];
@@ -145,30 +135,6 @@
     };
     version = "1.7.0";
   };
-  logging = {
-    dependencies = [
-      "little-plugger"
-      "multi_json"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jqcq2yxh973f3aw63nd3wxhqyhkncz3pf8v2gs3df0iqair725s";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  multi_json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06sabsvnw0x1aqdcswc6bqrqz6705548bfd8z22jxgxfjrn1yn3n";
-      type = "gem";
-    };
-    version = "1.17.0";
-  };
   mutex_m = {
     groups = [ "default" ];
     platforms = [ ];
@@ -180,15 +146,18 @@
     version = "0.3.0";
   };
   nori = {
-    dependencies = [ "bigdecimal" ];
+    dependencies = [
+      "bigdecimal"
+      "stringio"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qb84bbi74q0zgs09sdkq750jf2ri3lblbry0xi4g1ard4rwsrk1";
+      sha256 = "01p6ns6fxrjba8q8yj624pjqmh0wmgcf9hk64k1n4gyb1i115pbj";
       type = "gem";
     };
-    version = "2.7.1";
+    version = "2.9.1";
   };
   readline = {
     dependencies = [ "reline" ];
@@ -201,6 +170,16 @@
     };
     version = "0.0.4";
   };
+  readline-ext = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1a7aqd7cgrd5j8v639wzfnjawqac6vfz5djxn1acahs2afjx82j9";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
   reline = {
     dependencies = [ "io-console" ];
     groups = [ "default" ];
@@ -228,30 +207,30 @@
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
-      sha256 = "05an0wz87vkmqwcwyh5rjiaavydfn5f4q1lixcsqkphzvj7chxw5";
+      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "3.7.0";
   };
   stringio = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yh78pg6lm28c3k0pfd2ipskii1fsraq46m6zjs5yc9a4k5vfy2v";
+      sha256 = "1q92y9627yisykyscv0bdsrrgyaajc2qr56dwlzx7ysgigjv4z63";
       type = "gem";
     };
-    version = "3.1.7";
+    version = "3.2.0";
   };
   syslog = {
     dependencies = [ "logger" ];
@@ -266,12 +245,13 @@
   };
   winrm = {
     dependencies = [
+      "base64"
       "builder"
       "erubi"
       "gssapi"
       "gyoku"
       "httpclient"
-      "logging"
+      "logger"
       "nori"
       "rexml"
       "rubyntlm"
@@ -280,15 +260,16 @@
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
   winrm-fs = {
     dependencies = [
-      "erubi"
-      "logging"
+      "benchmark"
+      "csv"
+      "logger"
       "rubyzip"
       "winrm"
     ];
@@ -296,9 +277,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gb91k6s1yjqw387x4w1nkpnxblq3pjdqckayl0qvz5n3ygdsb0d";
+      sha256 = "0pz016q33zg2wn9hf02n3llhlah5ylab946cqnsv32kvaw2p2cch";
       type = "gem";
     };
-    version = "1.3.5";
+    version = "1.3.7";
   };
 }
diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
index 4aa8b7b892ab..72b72bd73bbd 100644
--- a/pkgs/by-name/ev/evil-winrm/package.nix
+++ b/pkgs/by-name/ev/evil-winrm/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "evil-winrm";
-  version = "3.7";
+  version = "4.1";
 
   src = fetchFromGitHub {
     owner = "Hackplayers";
     repo = "evil-winrm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jr8glS732UvSt+qFkhhLFZUB7OIRpRj3SzXm6mVikrE=";
+    hash = "sha256-DOfK0n/qp+Fn3nhM7GWIa3XiIU3jLF1DSeyAfOkOEMk=";
   };
 
   nativeBuildInputs = [
