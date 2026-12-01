From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxidized-web: 0.18.1 -> 0.19.0
Date: Tue, 01 Dec 2026 09:07:21 +0000
Message-ID: <596024.patch.8153e5024d04@nixpkgs.nixlore.dev>
In-Reply-To: <596024@nixpkgs.nixlore.dev>
References: <596024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596024/commits/8153e5024d0489152bcd8e79f6a33097bf211e50
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxidized/Gemfile      |  2 +-
 pkgs/by-name/ox/oxidized/Gemfile.lock | 21 ++++--------
 pkgs/by-name/ox/oxidized/gemset.nix   | 48 ++++-----------------------
 3 files changed, 14 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/ox/oxidized/Gemfile b/pkgs/by-name/ox/oxidized/Gemfile
index 3640733e6585..b8a3c1b4c992 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile
+++ b/pkgs/by-name/ox/oxidized/Gemfile
@@ -1,7 +1,7 @@
 source 'https://rubygems.org'
 
 gem 'oxidized', '0.38.0'
-gem 'oxidized-web', '0.18.1'
+gem 'oxidized-web', '0.19.0'
 gem 'oxidized-script', '0.7.0'
 gem 'psych', '~> 5.0'
 gem 'net-scp', '~> 4.1'
diff --git a/pkgs/by-name/ox/oxidized/Gemfile.lock b/pkgs/by-name/ox/oxidized/Gemfile.lock
index a31199cf6b6e..78b58040d9e2 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile.lock
+++ b/pkgs/by-name/ox/oxidized/Gemfile.lock
@@ -9,11 +9,7 @@ GEM
     date (3.5.1)
     emk-sinatra-url-for (0.2.1)
       sinatra (>= 0.9.1.1)
-    haml (6.4.0)
-      temple (>= 0.8.2)
-      thor
-      tilt
-    htmlentities (4.4.2)
+    erubi (1.13.1)
     json (2.19.5)
     logger (1.7.0)
     multi_json (1.21.1)
@@ -48,14 +44,13 @@ GEM
     oxidized-script (0.7.0)
       oxidized (~> 0.29)
       slop (~> 4.6)
-    oxidized-web (0.18.1)
+    oxidized-web (0.19.0)
       charlock_holmes (~> 0.7)
       emk-sinatra-url-for (~> 0.2)
-      haml (>= 6, < 7)
-      htmlentities (~> 4.3)
-      json (~> 2.3)
-      oxidized (>= 0.34.1)
-      puma (>= 6.6, < 8)
+      erubi (~> 1.12)
+      json (>= 2.3, < 4.0)
+      oxidized (>= 0.38.0)
+      puma (>= 6.6, < 9)
       sinatra (~> 4.1)
       sinatra-contrib (~> 4.1)
     psych (5.3.1)
@@ -92,8 +87,6 @@ GEM
     syslog (0.4.0)
       logger
     syslog_protocol (0.9.2)
-    temple (0.10.4)
-    thor (1.5.0)
     tilt (2.7.0)
     time (0.4.2)
       date
@@ -106,7 +99,7 @@ DEPENDENCIES
   net-scp (~> 4.1)
   oxidized (= 0.38.0)
   oxidized-script (= 0.7.0)
-  oxidized-web (= 0.18.1)
+  oxidized-web (= 0.19.0)
   psych (~> 5.0)
 
 BUNDLED WITH
diff --git a/pkgs/by-name/ox/oxidized/gemset.nix b/pkgs/by-name/ox/oxidized/gemset.nix
index 3dfa6de48a10..5623f7d9db32 100644
--- a/pkgs/by-name/ox/oxidized/gemset.nix
+++ b/pkgs/by-name/ox/oxidized/gemset.nix
@@ -70,30 +70,15 @@
     };
     version = "0.2.1";
   };
-  haml = {
-    dependencies = [
-      "temple"
-      "thor"
-      "tilt"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0sngjyk3gmgsvrf1m3p7qhpyh1yh390zzs18wcxrmb2jpr90dqmj";
-      type = "gem";
-    };
-    version = "6.4.0";
-  };
-  htmlentities = {
+  erubi = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hy5jvzd4wagk0k0yq7bjm6fa7ba7vjggzjfpri95jifkzvbvbxv";
+      sha256 = "1naaxsqkv5b3vklab5sbb9sdpszrjzlfsbqpy7ncbnw510xi10m0";
       type = "gem";
     };
-    version = "4.4.2";
+    version = "1.13.1";
   };
   json = {
     groups = [ "default" ];
@@ -267,8 +252,7 @@
     dependencies = [
       "charlock_holmes"
       "emk-sinatra-url-for"
-      "haml"
-      "htmlentities"
+      "erubi"
       "json"
       "oxidized"
       "puma"
@@ -279,10 +263,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yx8q8v5ri2j7h7slpkk4plnrgc098l9avxnaavibj14fri3z26n";
+      sha256 = "1ani755whl25s6jqkrd57idibfif952c51fjzvn2qglx321ipdgj";
       type = "gem";
     };
-    version = "0.18.1";
+    version = "0.19.0";
   };
   psych = {
     dependencies = [
@@ -445,26 +429,6 @@
     };
     version = "0.9.2";
   };
-  temple = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0b7pzx45f1vg6f53midy70ndlmb0k4k03zp4nsq8l0q9dx5yk8dp";
-      type = "gem";
-    };
-    version = "0.10.4";
-  };
-  thor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0wsy88vg2mazl039392hqrcwvs5nb9kq8jhhrrclir2px1gybag3";
-      type = "gem";
-    };
-    version = "1.5.0";
-  };
   tilt = {
     groups = [ "default" ];
     platforms = [ ];
