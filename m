From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] serverspec: add logger gem
Date: Tue, 01 Dec 2026 15:05:46 +0000
Message-ID: <596139.patch.5fae6cbe6d8b@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/5fae6cbe6d8bf6ecd8405957ba502923644df028
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/se/serverspec/Gemfile      |  1 +
 pkgs/by-name/se/serverspec/Gemfile.lock |  2 ++
 pkgs/by-name/se/serverspec/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/se/serverspec/Gemfile b/pkgs/by-name/se/serverspec/Gemfile
index 97bc14a34e9f..b7f8f93edbc3 100644
--- a/pkgs/by-name/se/serverspec/Gemfile
+++ b/pkgs/by-name/se/serverspec/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'serverspec'
+gem 'logger'
diff --git a/pkgs/by-name/se/serverspec/Gemfile.lock b/pkgs/by-name/se/serverspec/Gemfile.lock
index 0cb8e0b64470..0e69e0c0352f 100644
--- a/pkgs/by-name/se/serverspec/Gemfile.lock
+++ b/pkgs/by-name/se/serverspec/Gemfile.lock
@@ -3,6 +3,7 @@ GEM
   specs:
     base64 (0.3.0)
     diff-lcs (1.6.2)
+    logger (1.7.0)
     multi_json (1.21.1)
     net-scp (4.1.0)
       net-ssh (>= 2.6.5, < 8.0.0)
@@ -41,6 +42,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  logger
   serverspec
 
 BUNDLED WITH
diff --git a/pkgs/by-name/se/serverspec/gemset.nix b/pkgs/by-name/se/serverspec/gemset.nix
index 387dbd1f82a1..5a7d7ca0aa9b 100644
--- a/pkgs/by-name/se/serverspec/gemset.nix
+++ b/pkgs/by-name/se/serverspec/gemset.nix
@@ -19,6 +19,16 @@
     };
     version = "1.6.2";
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
   multi_json = {
     groups = [ "default" ];
     platforms = [ ];
