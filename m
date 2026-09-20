From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polar: unstable-2021-01-12 -> 0-unstable-2026-06-25
Date: Sun, 20 Sep 2026 20:10:32 +0000
Message-ID: <565328.patch.6565cee2ab03@nixpkgs.nixlore.dev>
In-Reply-To: <565328@nixpkgs.nixlore.dev>
References: <565328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565328/commits/6565cee2ab033a407edb68d769fd2581d16188ed
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upgrade to latest master
- Fix google-protobuf API incompatibility
- Package works again
- Add recommended 0 prefix to the version
---
 pkgs/by-name/po/polar/Gemfile      |  6 +--
 pkgs/by-name/po/polar/Gemfile.lock | 75 +++++-------------------------
 pkgs/by-name/po/polar/gemset.nix   | 37 +++++----------
 pkgs/by-name/po/polar/package.nix  |  8 ++--
 4 files changed, 30 insertions(+), 96 deletions(-)

diff --git a/pkgs/by-name/po/polar/Gemfile b/pkgs/by-name/po/polar/Gemfile
index 65e27d167030..d586034bd7f6 100644
--- a/pkgs/by-name/po/polar/Gemfile
+++ b/pkgs/by-name/po/polar/Gemfile
@@ -1,7 +1,7 @@
 source 'https://rubygems.org'
 
-gem 'google-protobuf'
+gem 'google-protobuf', '< 4'
 gem 'libusb'
-gem 'rubyserial'
 gem 'nokogiri'
-
+gem 'rake'
+gem 'serialport'
diff --git a/pkgs/by-name/po/polar/Gemfile.lock b/pkgs/by-name/po/polar/Gemfile.lock
index 38219becc984..8374bea1661d 100644
--- a/pkgs/by-name/po/polar/Gemfile.lock
+++ b/pkgs/by-name/po/polar/Gemfile.lock
@@ -1,84 +1,33 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    bigdecimal (3.1.9)
     ffi (1.17.1)
-    ffi (1.17.1-aarch64-linux-gnu)
-    ffi (1.17.1-aarch64-linux-musl)
-    ffi (1.17.1-arm-linux-gnu)
-    ffi (1.17.1-arm-linux-musl)
-    ffi (1.17.1-arm64-darwin)
-    ffi (1.17.1-x86-linux-gnu)
-    ffi (1.17.1-x86-linux-musl)
-    ffi (1.17.1-x86_64-darwin)
     ffi (1.17.1-x86_64-linux-gnu)
-    ffi (1.17.1-x86_64-linux-musl)
-    google-protobuf (4.30.0)
-      bigdecimal
-      rake (>= 13)
-    google-protobuf (4.30.0-aarch64-linux)
-      bigdecimal
-      rake (>= 13)
-    google-protobuf (4.30.0-arm64-darwin)
-      bigdecimal
-      rake (>= 13)
-    google-protobuf (4.30.0-x86-linux)
-      bigdecimal
-      rake (>= 13)
-    google-protobuf (4.30.0-x86_64-darwin)
-      bigdecimal
-      rake (>= 13)
-    google-protobuf (4.30.0-x86_64-linux)
-      bigdecimal
-      rake (>= 13)
+    google-protobuf (3.25.5)
+    google-protobuf (3.25.5-x86_64-linux)
     libusb (0.7.2)
       ffi (~> 1.0)
       mini_portile2 (~> 2.1)
-    mini_portile2 (2.8.8)
-    nokogiri (1.18.3)
+    mini_portile2 (2.8.9)
+    nokogiri (1.19.4)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
-    nokogiri (1.18.3-aarch64-linux-gnu)
-      racc (~> 1.4)
-    nokogiri (1.18.3-aarch64-linux-musl)
-      racc (~> 1.4)
-    nokogiri (1.18.3-arm-linux-gnu)
-      racc (~> 1.4)
-    nokogiri (1.18.3-arm-linux-musl)
-      racc (~> 1.4)
-    nokogiri (1.18.3-arm64-darwin)
-      racc (~> 1.4)
-    nokogiri (1.18.3-x86_64-darwin)
-      racc (~> 1.4)
-    nokogiri (1.18.3-x86_64-linux-gnu)
-      racc (~> 1.4)
-    nokogiri (1.18.3-x86_64-linux-musl)
+    nokogiri (1.19.4-x86_64-linux-gnu)
       racc (~> 1.4)
     racc (1.8.1)
-    rake (13.2.1)
-    rubyserial (0.6.0)
-      ffi (~> 1.9, >= 1.9.3)
+    rake (13.3.1)
+    serialport (1.4.0)
 
 PLATFORMS
-  aarch64-linux
-  aarch64-linux-gnu
-  aarch64-linux-musl
-  arm-linux-gnu
-  arm-linux-musl
-  arm64-darwin
   ruby
-  x86-linux
-  x86-linux-gnu
-  x86-linux-musl
-  x86_64-darwin
-  x86_64-linux-gnu
-  x86_64-linux-musl
+  x86_64-linux
 
 DEPENDENCIES
-  google-protobuf
+  google-protobuf (< 4)
   libusb
   nokogiri
-  rubyserial
+  rake
+  serialport
 
 BUNDLED WITH
-   2.6.2
+   2.7.2
diff --git a/pkgs/by-name/po/polar/gemset.nix b/pkgs/by-name/po/polar/gemset.nix
index da13d2227b13..b86885bcae3a 100644
--- a/pkgs/by-name/po/polar/gemset.nix
+++ b/pkgs/by-name/po/polar/gemset.nix
@@ -1,14 +1,4 @@
 {
-  bigdecimal = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1k6qzammv9r6b2cw3siasaik18i6wjc5m0gw5nfdc6jj64h79z1g";
-      type = "gem";
-    };
-    version = "3.1.9";
-  };
   ffi = {
     groups = [ "default" ];
     platforms = [ ];
@@ -20,18 +10,14 @@
     version = "1.17.1";
   };
   google-protobuf = {
-    dependencies = [
-      "bigdecimal"
-      "rake"
-    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sa2v1fffc0yc3alpqz4a35gjc0n3mavskdwci6yrc6crad289s4";
+      sha256 = "0fanhdf3vzghma51w1hqpp8s585mwzxgqkwvxj5is4q9j0pgwcs3";
       type = "gem";
     };
-    version = "4.30.0";
+    version = "3.25.5";
   };
   libusb = {
     dependencies = [
@@ -52,10 +38,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
+      sha256 = "12f2830x7pq3kj0v8nz0zjvaw02sv01bqs1zwdrc04704kwcgmqc";
       type = "gem";
     };
-    version = "2.8.8";
+    version = "2.8.9";
   };
   nokogiri = {
     dependencies = [
@@ -66,10 +52,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0npx535cs8qc33n0lpbbwl0p9fi3a5bczn6ayqhxvknh9yqw77vb";
+      sha256 = "1d9safb4dly6qmc2g06444l0zifby52yy6j1a5fa1g4j3ihm3jah";
       type = "gem";
     };
-    version = "1.18.3";
+    version = "1.19.4";
   };
   racc = {
     groups = [ "default" ];
@@ -86,20 +72,19 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
+      sha256 = "175iisqb211n0qbfyqd8jz2g01q6xj038zjf4q0nm8k6kz88k7lc";
       type = "gem";
     };
-    version = "13.2.1";
+    version = "13.3.1";
   };
-  rubyserial = {
-    dependencies = [ "ffi" ];
+  serialport = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vj5yan6srbvkf5vfp9d9b9z8wyygd0zxcy54c35yhkjl6kwd22q";
+      sha256 = "0sccny8x12ydvxyvg0sm5vpfj8simw2m4qkkk6fyaj944nzr19x9";
       type = "gem";
     };
-    version = "0.6.0";
+    version = "1.4.0";
   };
 }
diff --git a/pkgs/by-name/po/polar/package.nix b/pkgs/by-name/po/polar/package.nix
index bc11d1f99ca8..2d7fe84ab350 100644
--- a/pkgs/by-name/po/polar/package.nix
+++ b/pkgs/by-name/po/polar/package.nix
@@ -9,7 +9,7 @@
 let
 
   # To create Gemfile.lock and gemset.nix
-  # > nix-shell -p bundix bundler zlib
+  # > NIX_CFLAGS_COMPILE="-Wno-error=format-security" nix-shell -p bundix bundler zlib
   # > bundle install
   # > bundix
   gems = bundlerEnv {
@@ -23,13 +23,13 @@ stdenv.mkDerivation {
 
   pname = "polar";
   # The package has no releases so let's use the latest commit
-  version = "unstable-2021-01-12";
+  version = "0-unstable-2026-06-25";
 
   src = fetchFromGitHub {
     owner = "cmaion";
     repo = "polar";
-    rev = "be15f5f897f8a919dd639009873147dca2a9cea0";
-    sha256 = "0gqkqfrqnrsy6avg372xwqj22yz8g6r2hnzbw6197b1rf7zr1il7";
+    rev = "f5adbd57fa74dc808999b1589237258d6cf10558";
+    sha256 = "sha256-ileJGlnphUBBShyHXLR5gMAPnTqQ8GCBYFzxyPhX5qM=";
   };
 
   prePatch = ''
