From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] procodile: add logger gem
Date: Tue, 01 Dec 2026 15:05:41 +0000
Message-ID: <596139.patch.e17944792a01@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/e17944792a015be7e0c81097bf335af2cfb68bab
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/procodile/Gemfile      |  1 +
 pkgs/by-name/pr/procodile/Gemfile.lock |  2 ++
 pkgs/by-name/pr/procodile/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/pr/procodile/Gemfile b/pkgs/by-name/pr/procodile/Gemfile
index 77e4bb430e96..54176cc67b09 100644
--- a/pkgs/by-name/pr/procodile/Gemfile
+++ b/pkgs/by-name/pr/procodile/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'procodile'
+gem 'logger'
diff --git a/pkgs/by-name/pr/procodile/Gemfile.lock b/pkgs/by-name/pr/procodile/Gemfile.lock
index 1efd63725204..abfbe635b792 100644
--- a/pkgs/by-name/pr/procodile/Gemfile.lock
+++ b/pkgs/by-name/pr/procodile/Gemfile.lock
@@ -2,6 +2,7 @@ GEM
   remote: https://rubygems.org/
   specs:
     json (2.12.2)
+    logger (1.7.0)
     procodile (1.0.26)
       json
 
@@ -9,6 +10,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  logger
   procodile
 
 BUNDLED WITH
diff --git a/pkgs/by-name/pr/procodile/gemset.nix b/pkgs/by-name/pr/procodile/gemset.nix
index 015ac84b9a0f..84f08dc34b65 100644
--- a/pkgs/by-name/pr/procodile/gemset.nix
+++ b/pkgs/by-name/pr/procodile/gemset.nix
@@ -9,6 +9,16 @@
     };
     version = "2.12.2";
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
   procodile = {
     dependencies = [ "json" ];
     groups = [ "default" ];
