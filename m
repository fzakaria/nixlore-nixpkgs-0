From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] showoff: add logger gem
Date: Tue, 01 Dec 2026 15:05:47 +0000
Message-ID: <596139.patch.284f97aba7d1@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/284f97aba7d1a9d5125a782a246f06a0bb1db4dd
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sh/showoff/Gemfile      |  1 +
 pkgs/by-name/sh/showoff/Gemfile.lock |  2 ++
 pkgs/by-name/sh/showoff/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/sh/showoff/Gemfile b/pkgs/by-name/sh/showoff/Gemfile
index f25b166e154d..6318926cf0b8 100644
--- a/pkgs/by-name/sh/showoff/Gemfile
+++ b/pkgs/by-name/sh/showoff/Gemfile
@@ -4,3 +4,4 @@ gem 'showoff'
 gem "rexml", "~> 3.4"
 
 gem "pdfkit", "~> 0.8.7"
+gem 'logger'
diff --git a/pkgs/by-name/sh/showoff/Gemfile.lock b/pkgs/by-name/sh/showoff/Gemfile.lock
index 13f4cbf0e269..fa80ddea6f28 100644
--- a/pkgs/by-name/sh/showoff/Gemfile.lock
+++ b/pkgs/by-name/sh/showoff/Gemfile.lock
@@ -21,6 +21,7 @@ GEM
     iso-639 (0.3.8)
       csv
     json (2.11.3)
+    logger (1.7.0)
     mini_portile2 (2.8.8)
     mustermann (2.0.2)
       ruby2_keywords (~> 0.0.1)
@@ -75,6 +76,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  logger
   pdfkit (~> 0.8.7)
   rexml (~> 3.4)
   showoff
diff --git a/pkgs/by-name/sh/showoff/gemset.nix b/pkgs/by-name/sh/showoff/gemset.nix
index fbda14752da3..263efc45f5b9 100644
--- a/pkgs/by-name/sh/showoff/gemset.nix
+++ b/pkgs/by-name/sh/showoff/gemset.nix
@@ -138,6 +138,16 @@
     };
     version = "2.11.3";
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
