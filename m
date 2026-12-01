From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] html-proofer: add logger and benchmark gems
Date: Tue, 01 Dec 2026 15:05:37 +0000
Message-ID: <596139.patch.83e8a34a2f6a@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/83e8a34a2f6a2fa473cfe73e43951c1fc47a6088
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ht/html-proofer/Gemfile      |  2 ++
 pkgs/by-name/ht/html-proofer/Gemfile.lock |  4 ++++
 pkgs/by-name/ht/html-proofer/gemset.nix   | 20 ++++++++++++++++++++
 3 files changed, 26 insertions(+)

diff --git a/pkgs/by-name/ht/html-proofer/Gemfile b/pkgs/by-name/ht/html-proofer/Gemfile
index a7c369cc6804..3f857622e175 100644
--- a/pkgs/by-name/ht/html-proofer/Gemfile
+++ b/pkgs/by-name/ht/html-proofer/Gemfile
@@ -1,2 +1,4 @@
 source 'https://rubygems.org'
 gem 'html-proofer'
+gem 'logger'
+gem 'benchmark'
diff --git a/pkgs/by-name/ht/html-proofer/Gemfile.lock b/pkgs/by-name/ht/html-proofer/Gemfile.lock
index 8f50d842308e..cc3933944281 100644
--- a/pkgs/by-name/ht/html-proofer/Gemfile.lock
+++ b/pkgs/by-name/ht/html-proofer/Gemfile.lock
@@ -10,6 +10,7 @@ GEM
       fiber-annotation
       io-event (~> 1.1)
       timers (~> 4.1)
+    benchmark (0.5.0)
     console (1.23.1)
       fiber-annotation
       fiber-local
@@ -29,6 +30,7 @@ GEM
       yell (~> 2.0)
       zeitwerk (~> 2.5)
     io-event (1.2.3)
+    logger (1.7.0)
     mini_portile2 (2.8.4)
     nokogiri (1.16.0)
       mini_portile2 (~> 2.8.2)
@@ -54,7 +56,9 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  benchmark
   html-proofer
+  logger
 
 BUNDLED WITH
    2.4.17
diff --git a/pkgs/by-name/ht/html-proofer/gemset.nix b/pkgs/by-name/ht/html-proofer/gemset.nix
index 6594aa0cc551..d330fa7cc7e7 100644
--- a/pkgs/by-name/ht/html-proofer/gemset.nix
+++ b/pkgs/by-name/ht/html-proofer/gemset.nix
@@ -46,6 +46,16 @@
     };
     version = "2.6.3";
   };
+  benchmark = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0v1337j39w1z7x9zs4q7ag0nfv4vs4xlsjx2la0wpv8s6hig2pa6";
+      type = "gem";
+    };
+    version = "0.5.0";
+  };
   console = {
     dependencies = [
       "fiber-annotation"
@@ -141,6 +151,16 @@
     };
     version = "1.2.3";
   };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
   mini_portile2 = {
     groups = [ "default" ];
     platforms = [ ];
