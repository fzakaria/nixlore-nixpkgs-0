From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] _3llo: add readline gem
Date: Tue, 01 Dec 2026 15:05:26 +0000
Message-ID: <596139.patch.aa651d428e80@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/aa651d428e808bede921f810d35e638cd07874a0
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/_3/_3llo/Gemfile      |  1 +
 pkgs/by-name/_3/_3llo/Gemfile.lock |  6 ++++++
 pkgs/by-name/_3/_3llo/gemset.nix   | 32 ++++++++++++++++++++++++++++++
 3 files changed, 39 insertions(+)

diff --git a/pkgs/by-name/_3/_3llo/Gemfile b/pkgs/by-name/_3/_3llo/Gemfile
index 7ad7c5aab15a..f9fa4ae5e98d 100644
--- a/pkgs/by-name/_3/_3llo/Gemfile
+++ b/pkgs/by-name/_3/_3llo/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem '3llo', '1.3.1'
+gem 'readline'
diff --git a/pkgs/by-name/_3/_3llo/Gemfile.lock b/pkgs/by-name/_3/_3llo/Gemfile.lock
index 76926d648aff..1d4ffe8f0662 100644
--- a/pkgs/by-name/_3/_3llo/Gemfile.lock
+++ b/pkgs/by-name/_3/_3llo/Gemfile.lock
@@ -3,8 +3,13 @@ GEM
   specs:
     3llo (1.3.1)
       tty-prompt (~> 0.20)
+    io-console (0.9.5)
     pastel (0.8.0)
       tty-color (~> 0.5)
+    readline (0.0.4)
+      reline
+    reline (0.7.0)
+      io-console (~> 0.5)
     tty-color (0.6.0)
     tty-cursor (0.7.1)
     tty-prompt (0.23.1)
@@ -22,6 +27,7 @@ PLATFORMS
 
 DEPENDENCIES
   3llo (= 1.3.1)
+  readline
 
 BUNDLED WITH
    2.2.33
diff --git a/pkgs/by-name/_3/_3llo/gemset.nix b/pkgs/by-name/_3/_3llo/gemset.nix
index dc13928c4b9d..03ec7543b89e 100644
--- a/pkgs/by-name/_3/_3llo/gemset.nix
+++ b/pkgs/by-name/_3/_3llo/gemset.nix
@@ -10,6 +10,16 @@
     };
     version = "1.3.1";
   };
+  io-console = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1m8lcj26n7qchw21iaafk96mzsqj8b6kjnr455k430269jzrppc3";
+      type = "gem";
+    };
+    version = "0.9.5";
+  };
   pastel = {
     dependencies = [ "tty-color" ];
     groups = [ "default" ];
@@ -21,6 +31,28 @@
     };
     version = "0.8.0";
   };
+  readline = {
+    dependencies = [ "reline" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0shxkj3kbwl43rpg490k826ibdcwpxiymhvjnsc85fg2ggqywf31";
+      type = "gem";
+    };
+    version = "0.0.4";
+  };
+  reline = {
+    dependencies = [ "io-console" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0gaq2lc463ap1srz7y5kh2p4dxazs7vjrpiby58d9yfvan72s0av";
+      type = "gem";
+    };
+    version = "0.7.0";
+  };
   tty-color = {
     groups = [ "default" ];
     platforms = [ ];
