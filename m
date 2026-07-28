From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dawarich: bump rails to 8.1.3.1 to fix CVE-2026-66066
Date: Tue, 28 Jul 2026 17:28:21 +0000
Message-ID: <546764.patch.3f8c8fd95629@nixpkgs.nixlore.dev>
In-Reply-To: <546764@nixpkgs.nixlore.dev>
References: <546764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546764/commits/3f8c8fd95629d1d6b97088680e30776e3615628e
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dawarich/0002-rails-CVE-2026-66066.diff   | 180 ++++++++++++++++++
 pkgs/by-name/da/dawarich/gemset.nix           |  52 ++---
 pkgs/by-name/da/dawarich/package.nix          |   5 +
 3 files changed, 211 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/da/dawarich/0002-rails-CVE-2026-66066.diff

diff --git a/pkgs/by-name/da/dawarich/0002-rails-CVE-2026-66066.diff b/pkgs/by-name/da/dawarich/0002-rails-CVE-2026-66066.diff
new file mode 100644
index 000000000000..08feece3072b
--- /dev/null
+++ b/pkgs/by-name/da/dawarich/0002-rails-CVE-2026-66066.diff
@@ -0,0 +1,180 @@
+diff --git a/Gemfile b/Gemfile
+index 538d7431..3e53d850 100644
+--- a/Gemfile
++++ b/Gemfile
+@@ -51,7 +51,7 @@ gem 'pundit', '>= 2.5.1'
+ gem 'rack-attack'
+ gem 'rack-cors'
+ gem 'rack-session', '>= 2.1.2'
+-gem 'rails', '~> 8.1.3'
++gem 'rails', '~> 8.1.3.1'
+ gem 'rails_icons'
+ gem 'redis'
+ gem 'resolv-replace', '~> 0.2.0'
+diff --git a/Gemfile.lock b/Gemfile.lock
+index 49b5e58c..0ad5f2a0 100644
+--- a/Gemfile.lock
++++ b/Gemfile.lock
+@@ -12,29 +12,29 @@ GEM
+   specs:
+     action_text-trix (2.1.19)
+       railties
+-    actioncable (8.1.3)
+-      actionpack (= 8.1.3)
+-      activesupport (= 8.1.3)
++    actioncable (8.1.3.1)
++      actionpack (= 8.1.3.1)
++      activesupport (= 8.1.3.1)
+       nio4r (~> 2.0)
+       websocket-driver (>= 0.6.1)
+       zeitwerk (~> 2.6)
+-    actionmailbox (8.1.3)
+-      actionpack (= 8.1.3)
+-      activejob (= 8.1.3)
+-      activerecord (= 8.1.3)
+-      activestorage (= 8.1.3)
+-      activesupport (= 8.1.3)
++    actionmailbox (8.1.3.1)
++      actionpack (= 8.1.3.1)
++      activejob (= 8.1.3.1)
++      activerecord (= 8.1.3.1)
++      activestorage (= 8.1.3.1)
++      activesupport (= 8.1.3.1)
+       mail (>= 2.8.0)
+-    actionmailer (8.1.3)
+-      actionpack (= 8.1.3)
+-      actionview (= 8.1.3)
+-      activejob (= 8.1.3)
+-      activesupport (= 8.1.3)
++    actionmailer (8.1.3.1)
++      actionpack (= 8.1.3.1)
++      actionview (= 8.1.3.1)
++      activejob (= 8.1.3.1)
++      activesupport (= 8.1.3.1)
+       mail (>= 2.8.0)
+       rails-dom-testing (~> 2.2)
+-    actionpack (8.1.3)
+-      actionview (= 8.1.3)
+-      activesupport (= 8.1.3)
++    actionpack (8.1.3.1)
++      actionview (= 8.1.3.1)
++      activesupport (= 8.1.3.1)
+       nokogiri (>= 1.8.5)
+       rack (>= 2.2.4)
+       rack-session (>= 1.0.1)
+@@ -42,39 +42,39 @@ GEM
+       rails-dom-testing (~> 2.2)
+       rails-html-sanitizer (~> 1.6)
+       useragent (~> 0.16)
+-    actiontext (8.1.3)
++    actiontext (8.1.3.1)
+       action_text-trix (~> 2.1.15)
+-      actionpack (= 8.1.3)
+-      activerecord (= 8.1.3)
+-      activestorage (= 8.1.3)
+-      activesupport (= 8.1.3)
++      actionpack (= 8.1.3.1)
++      activerecord (= 8.1.3.1)
++      activestorage (= 8.1.3.1)
++      activesupport (= 8.1.3.1)
+       globalid (>= 0.6.0)
+       nokogiri (>= 1.8.5)
+-    actionview (8.1.3)
+-      activesupport (= 8.1.3)
++    actionview (8.1.3.1)
++      activesupport (= 8.1.3.1)
+       builder (~> 3.1)
+       erubi (~> 1.11)
+       rails-dom-testing (~> 2.2)
+       rails-html-sanitizer (~> 1.6)
+-    activejob (8.1.3)
+-      activesupport (= 8.1.3)
++    activejob (8.1.3.1)
++      activesupport (= 8.1.3.1)
+       globalid (>= 0.3.6)
+-    activemodel (8.1.3)
+-      activesupport (= 8.1.3)
+-    activerecord (8.1.3)
+-      activemodel (= 8.1.3)
+-      activesupport (= 8.1.3)
++    activemodel (8.1.3.1)
++      activesupport (= 8.1.3.1)
++    activerecord (8.1.3.1)
++      activemodel (= 8.1.3.1)
++      activesupport (= 8.1.3.1)
+       timeout (>= 0.4.0)
+     activerecord-postgis-adapter (11.1.1)
+       activerecord (~> 8.1.0)
+       rgeo-activerecord (~> 8.1.0)
+-    activestorage (8.1.3)
+-      actionpack (= 8.1.3)
+-      activejob (= 8.1.3)
+-      activerecord (= 8.1.3)
+-      activesupport (= 8.1.3)
++    activestorage (8.1.3.1)
++      actionpack (= 8.1.3.1)
++      activejob (= 8.1.3.1)
++      activerecord (= 8.1.3.1)
++      activesupport (= 8.1.3.1)
+       marcel (~> 1.0)
+-    activesupport (8.1.3)
++    activesupport (8.1.3.1)
+       base64
+       bigdecimal
+       concurrent-ruby (~> 1.0, >= 1.3.1)
+@@ -457,20 +457,20 @@ GEM
+       rack (>= 1.3)
+     rackup (2.3.1)
+       rack (>= 3)
+-    rails (8.1.3)
+-      actioncable (= 8.1.3)
+-      actionmailbox (= 8.1.3)
+-      actionmailer (= 8.1.3)
+-      actionpack (= 8.1.3)
+-      actiontext (= 8.1.3)
+-      actionview (= 8.1.3)
+-      activejob (= 8.1.3)
+-      activemodel (= 8.1.3)
+-      activerecord (= 8.1.3)
+-      activestorage (= 8.1.3)
+-      activesupport (= 8.1.3)
++    rails (8.1.3.1)
++      actioncable (= 8.1.3.1)
++      actionmailbox (= 8.1.3.1)
++      actionmailer (= 8.1.3.1)
++      actionpack (= 8.1.3.1)
++      actiontext (= 8.1.3.1)
++      actionview (= 8.1.3.1)
++      activejob (= 8.1.3.1)
++      activemodel (= 8.1.3.1)
++      activerecord (= 8.1.3.1)
++      activestorage (= 8.1.3.1)
++      activesupport (= 8.1.3.1)
+       bundler (>= 1.15.0)
+-      railties (= 8.1.3)
++      railties (= 8.1.3.1)
+     rails-dom-testing (2.3.0)
+       activesupport (>= 5.0.0)
+       minitest
+@@ -481,9 +481,9 @@ GEM
+     rails_icons (1.9.0)
+       icons (~> 0.9.0)
+       rails (>= 7.0)
+-    railties (8.1.3)
+-      actionpack (= 8.1.3)
+-      activesupport (= 8.1.3)
++    railties (8.1.3.1)
++      actionpack (= 8.1.3.1)
++      activesupport (= 8.1.3.1)
+       irb (~> 1.13)
+       rackup (>= 1.0.0)
+       rake (>= 12.2)
+@@ -780,7 +780,7 @@ DEPENDENCIES
+   rack-attack
+   rack-cors
+   rack-session (>= 2.1.2)
+-  rails (~> 8.1.3)
++  rails (~> 8.1.3.1)
+   rails_icons
+   redis
+   resolv-replace (~> 0.2.0)
diff --git a/pkgs/by-name/da/dawarich/gemset.nix b/pkgs/by-name/da/dawarich/gemset.nix
index 417eef6ac26f..870212ff4057 100644
--- a/pkgs/by-name/da/dawarich/gemset.nix
+++ b/pkgs/by-name/da/dawarich/gemset.nix
@@ -22,10 +22,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1w40bbkjd0lds57bfr24hbj9qfkwj9v33x6457g24sjfwispzg75";
+      sha256 = "06yrlf0a6jnlcigvnhdsdskvf368cwi0ypz2vzps6y68jn154673";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   actionmailbox = {
     dependencies = [
@@ -40,10 +40,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ndf98dpzmz8xs6m253zpwnhyfrvxdkfyvssxps0vrx0x9sa8zfz";
+      sha256 = "071b1103h7xsrrx73wbdj8mp7b0x99lr6pj3ivg3m13x15r4jw2z";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   actionmailer = {
     dependencies = [
@@ -58,10 +58,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13a4329lgrda8s9mqrfbaakvc90i6ak82rfpljmd0w5vj54747w3";
+      sha256 = "0g64lm550x0sx2ad5sgwmx19jg9acj98hih6q33a00pz50dl9sl8";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   actionpack = {
     dependencies = [
@@ -84,10 +84,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18r93ii2ayw8n60qsx259dy8nwgbfxf3ndncla0xbia79np8r6dg";
+      sha256 = "1l13fy0y55h5c5ccm7c94mwfhf6bk5xj83qv1d3izs288lavfk4p";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   actiontext = {
     dependencies = [
@@ -103,10 +103,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ln7mwflqf7nsgkj9lm1p7bmc6h8yqaa47q1cdj9xsp102f034fj";
+      sha256 = "1wlam4mqrxfsylsyf01yc7907ramis3kisgfn7frr8ni6gc2k9sx";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   actionview = {
     dependencies = [
@@ -125,10 +125,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pgxl9p2q2zbwb6626yw7rgpbmv2bvxykq2w1h83inrygy6chiqk";
+      sha256 = "1dng2b5bbjm4c1bcpak7q9w4zh71mz2nkknipszl6yy42j28p9id";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   activejob = {
     dependencies = [
@@ -139,10 +139,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lz8bxb6pcf9yvxwyj6355aws3ylxi5rwc577ly4q858d9vb2jd1";
+      sha256 = "0jlm75lxj7bjd67jkgclzlrhlm9sj4ywdzngxq6z83ckvxsx538w";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   activemodel = {
     dependencies = [ "activesupport" ];
@@ -153,10 +153,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06c23jww82grgvxw19g4bi9c957aj5hh24wzyyw4jdpg9jz5rh4h";
+      sha256 = "124gi0hlvkabkl5fzfn90ylj7gbyg22rv5208k8p3hxf5z705k4r";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   activerecord = {
     dependencies = [
@@ -171,10 +171,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1avhmih54xqyj14zrv6ciw2ndpb11bmkwq0fcwm0mfk64ixvw0w0";
+      sha256 = "0fs0q1c35k2bh079kj1xbx9pvqx7q2z4k9d32fqgcf29iz1bcbqa";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   activerecord-postgis-adapter = {
     dependencies = [
@@ -202,10 +202,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k9q8sdlf576r8rp2hgdxy5lpr8f157bpq8mfsk52f8l169wwr05";
+      sha256 = "1vv3c41nfsii6j2nl80mbgffld96s4ak3zfjk6jgy73v717jamgm";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   activesupport = {
     dependencies = [
@@ -231,10 +231,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03m2vjhq3nmc8c3hpivxhvkjd8igg16nmv0p2fgdsgacppgy1991";
+      sha256 = "0xhkhdx8svhaf439y398yixik0snzarnnsy43688p92yy9jqfic5";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   addressable = {
     dependencies = [ "public_suffix" ];
@@ -2357,10 +2357,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lww7i686rm9s50d34hb596y2kfl46dida2kjy8gr64c6jjpn0bd";
+      sha256 = "0an5r7sxc6011kkalh78vp4w14ff1r6d31fmcsfbywf1pwv1mlfc";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   rails-dom-testing = {
     dependencies = [
@@ -2434,10 +2434,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08nyhsigcvjpj9i3r0s73yi8zm16sxmr2x7xgxlaq2jjrghb0gli";
+      sha256 = "11s4n3zqd7bry5ndraq02f641hskhmnfcza8lkzcw04sawra5213";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.3.1";
   };
   rainbow = {
     groups = [
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index bb841683497d..c68bc1547b37 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
     patches = [
       # bundix and bundlerEnv fail with system-specific gems
       ./0001-build-ffi-gem.diff
+      # Ensure fix for CVE-2026-66066
+      # https://github.com/rails/rails/security/advisories/GHSA-xr9x-r78c-5hrm
+      # While Dawarich 1.10.3 already unintentionally patches this vulnerability,
+      # it is safer to bump rails to a fixed version.
+      ./0002-rails-CVE-2026-66066.diff
     ];
     postPatch = ''
       substituteInPlace ./Gemfile \
