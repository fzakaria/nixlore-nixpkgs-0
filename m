From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] fpm: add ostruct and logger gems
Date: Tue, 01 Dec 2026 15:05:25 +0000
Message-ID: <596139.patch.61ecefb10b23@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/61ecefb10b2318c5f018adaea6b396c9646d7fcd
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fp/fpm/Gemfile      |  2 ++
 pkgs/by-name/fp/fpm/Gemfile.lock |  4 ++++
 pkgs/by-name/fp/fpm/gemset.nix   | 20 ++++++++++++++++++++
 3 files changed, 26 insertions(+)

diff --git a/pkgs/by-name/fp/fpm/Gemfile b/pkgs/by-name/fp/fpm/Gemfile
index 17ed0a0cb2af..705ed433a91e 100644
--- a/pkgs/by-name/fp/fpm/Gemfile
+++ b/pkgs/by-name/fp/fpm/Gemfile
@@ -1,3 +1,5 @@
 source 'https://rubygems.org'
 
 gem 'fpm'
+gem 'ostruct'
+gem 'logger'
diff --git a/pkgs/by-name/fp/fpm/Gemfile.lock b/pkgs/by-name/fp/fpm/Gemfile.lock
index ab4520e7bdd8..7151978f4c56 100644
--- a/pkgs/by-name/fp/fpm/Gemfile.lock
+++ b/pkgs/by-name/fp/fpm/Gemfile.lock
@@ -15,7 +15,9 @@ GEM
       rexml
       stud
     insist (1.0.0)
+    logger (1.7.0)
     mustache (0.99.8)
+    ostruct (0.6.3)
     pleaserun (0.0.32)
       cabin (> 0)
       clamp
@@ -31,6 +33,8 @@ PLATFORMS
 
 DEPENDENCIES
   fpm
+  logger
+  ostruct
 
 BUNDLED WITH
    2.6.2
diff --git a/pkgs/by-name/fp/fpm/gemset.nix b/pkgs/by-name/fp/fpm/gemset.nix
index 877c7eafe1b5..070d4b4059bb 100644
--- a/pkgs/by-name/fp/fpm/gemset.nix
+++ b/pkgs/by-name/fp/fpm/gemset.nix
@@ -78,6 +78,16 @@
     };
     version = "1.0.0";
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
   mustache = {
     groups = [ "default" ];
     platforms = [ ];
@@ -88,6 +98,16 @@
     };
     version = "0.99.8";
   };
+  ostruct = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "04nrir9wdpc4izqwqbysxyly8y7hsfr4fsv69rw91lfi9d5fv8lm";
+      type = "gem";
+    };
+    version = "0.6.3";
+  };
   pleaserun = {
     dependencies = [
       "cabin"
