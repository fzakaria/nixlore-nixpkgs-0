From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] asmrepl: add fiddle and reline gems
Date: Tue, 01 Dec 2026 15:05:27 +0000
Message-ID: <596139.patch.c89c4f2c3d70@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/c89c4f2c3d707b72d4e5c3d8e44ba6745ded6ea0
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/as/asmrepl/Gemfile      |  2 ++
 pkgs/by-name/as/asmrepl/Gemfile.lock |  6 ++++++
 pkgs/by-name/as/asmrepl/gemset.nix   | 31 ++++++++++++++++++++++++++++
 3 files changed, 39 insertions(+)

diff --git a/pkgs/by-name/as/asmrepl/Gemfile b/pkgs/by-name/as/asmrepl/Gemfile
index 84934b784f2f..36f966d28579 100644
--- a/pkgs/by-name/as/asmrepl/Gemfile
+++ b/pkgs/by-name/as/asmrepl/Gemfile
@@ -3,3 +3,5 @@ source 'https://rubygems.org'
   # Extra dependencies
   gem 'racc', '~> 1.8'
   gem 'rbs', '~> 3.9'
+gem 'fiddle'
+gem 'reline'
diff --git a/pkgs/by-name/as/asmrepl/Gemfile.lock b/pkgs/by-name/as/asmrepl/Gemfile.lock
index 1fcbecc5cfee..86b4a9f3c200 100644
--- a/pkgs/by-name/as/asmrepl/Gemfile.lock
+++ b/pkgs/by-name/as/asmrepl/Gemfile.lock
@@ -3,12 +3,16 @@ GEM
   specs:
     asmrepl (1.2.0)
       fisk (~> 2.3.1)
+    fiddle (1.1.8)
     fisk (2.3.2)
+    io-console (0.9.5)
     logger (1.7.0)
     racc (1.8.1)
     rbs (3.10.3)
       logger
       tsort
+    reline (0.7.0)
+      io-console (~> 0.5)
     tsort (0.2.0)
 
 PLATFORMS
@@ -16,8 +20,10 @@ PLATFORMS
 
 DEPENDENCIES
   asmrepl
+  fiddle
   racc (~> 1.8)
   rbs (~> 3.9)
+  reline
 
 BUNDLED WITH
    2.7.2
diff --git a/pkgs/by-name/as/asmrepl/gemset.nix b/pkgs/by-name/as/asmrepl/gemset.nix
index 277e70efd539..d7be6e6be65b 100644
--- a/pkgs/by-name/as/asmrepl/gemset.nix
+++ b/pkgs/by-name/as/asmrepl/gemset.nix
@@ -10,6 +10,16 @@
     };
     version = "1.2.0";
   };
+  fiddle = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vifygrkw22gcd4wzh8gc4pv6h1zpk6kll6mmprrf5174wvfxa3z";
+      type = "gem";
+    };
+    version = "1.1.8";
+  };
   fisk = {
     groups = [ "default" ];
     platforms = [ ];
@@ -20,6 +30,16 @@
     };
     version = "2.3.2";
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
   logger = {
     groups = [ "default" ];
     platforms = [ ];
@@ -54,6 +74,17 @@
     };
     version = "3.10.3";
   };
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
   tsort = {
     groups = [ "default" ];
     platforms = [ ];
