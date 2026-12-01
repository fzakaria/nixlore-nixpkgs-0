From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] doing: add readline gem
Date: Tue, 01 Dec 2026 15:05:31 +0000
Message-ID: <596139.patch.2a97cc14ad9d@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/2a97cc14ad9dde501d8e1e21d2813bd80ba9a31a
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/do/doing/Gemfile      |  1 +
 pkgs/by-name/do/doing/Gemfile.lock |  3 +++
 pkgs/by-name/do/doing/gemset.nix   | 11 +++++++++++
 3 files changed, 15 insertions(+)

diff --git a/pkgs/by-name/do/doing/Gemfile b/pkgs/by-name/do/doing/Gemfile
index 0c9173d93143..7745b63093ff 100644
--- a/pkgs/by-name/do/doing/Gemfile
+++ b/pkgs/by-name/do/doing/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'doing'
+gem 'readline'
diff --git a/pkgs/by-name/do/doing/Gemfile.lock b/pkgs/by-name/do/doing/Gemfile.lock
index 285a38250cfd..3b3d9467e404 100644
--- a/pkgs/by-name/do/doing/Gemfile.lock
+++ b/pkgs/by-name/do/doing/Gemfile.lock
@@ -38,6 +38,8 @@ GEM
     pastel (0.8.0)
       tty-color (~> 0.5)
     plist (3.7.2)
+    readline (0.0.4)
+      reline
     reline (0.6.0)
       io-console (~> 0.5)
     rexml (3.4.1)
@@ -80,6 +82,7 @@ PLATFORMS
 
 DEPENDENCIES
   doing
+  readline
 
 BUNDLED WITH
    2.5.22
diff --git a/pkgs/by-name/do/doing/gemset.nix b/pkgs/by-name/do/doing/gemset.nix
index a7afc6c23117..ec38f9d60254 100644
--- a/pkgs/by-name/do/doing/gemset.nix
+++ b/pkgs/by-name/do/doing/gemset.nix
@@ -166,6 +166,17 @@
     };
     version = "3.7.2";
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
   reline = {
     dependencies = [ "io-console" ];
     groups = [ "default" ];
