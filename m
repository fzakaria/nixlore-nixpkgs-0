From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] one_gadget: add logger gem
Date: Tue, 01 Dec 2026 15:05:40 +0000
Message-ID: <596139.patch.9a68ed7fca62@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/9a68ed7fca62b9726f99972518d496a55547cbe7
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/on/one_gadget/Gemfile      |  1 +
 pkgs/by-name/on/one_gadget/Gemfile.lock |  2 ++
 pkgs/by-name/on/one_gadget/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/on/one_gadget/Gemfile b/pkgs/by-name/on/one_gadget/Gemfile
index bf4378d58ce2..218442e032e0 100644
--- a/pkgs/by-name/on/one_gadget/Gemfile
+++ b/pkgs/by-name/on/one_gadget/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'one_gadget'
+gem 'logger'
diff --git a/pkgs/by-name/on/one_gadget/Gemfile.lock b/pkgs/by-name/on/one_gadget/Gemfile.lock
index 0a62128d508d..67affb6a3ede 100644
--- a/pkgs/by-name/on/one_gadget/Gemfile.lock
+++ b/pkgs/by-name/on/one_gadget/Gemfile.lock
@@ -4,6 +4,7 @@ GEM
     bindata (2.5.0)
     elftools (1.1.3)
       bindata (~> 2)
+    logger (1.7.0)
     one_gadget (1.9.0)
       elftools (>= 1.0.2, < 1.2.0)
 
@@ -11,6 +12,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  logger
   one_gadget
 
 BUNDLED WITH
diff --git a/pkgs/by-name/on/one_gadget/gemset.nix b/pkgs/by-name/on/one_gadget/gemset.nix
index 856aaa446cca..11148381e22c 100644
--- a/pkgs/by-name/on/one_gadget/gemset.nix
+++ b/pkgs/by-name/on/one_gadget/gemset.nix
@@ -20,6 +20,16 @@
     };
     version = "1.1.3";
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
   one_gadget = {
     dependencies = [ "elftools" ];
     groups = [ "default" ];
