From: "melurann" <fruroa21@htl-kaindorf.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cewl: fix missing getoptlong gem
Date: Thu, 26 Mar 2026 19:58:51 +0000
Message-ID: <503839.patch.9d16d54f2c36@nixpkgs.nixlore.dev>
In-Reply-To: <503839@nixpkgs.nixlore.dev>
References: <503839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503839/commits/9d16d54f2c36739c2d1f4bbdcfb0aa630b55b0dc
X-GitHub-Login: Melurann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cewl/Gemfile      |  1 +
 pkgs/by-name/ce/cewl/Gemfile.lock |  2 ++
 pkgs/by-name/ce/cewl/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/ce/cewl/Gemfile b/pkgs/by-name/ce/cewl/Gemfile
index 97d9ae757acc..26e2741e627e 100644
--- a/pkgs/by-name/ce/cewl/Gemfile
+++ b/pkgs/by-name/ce/cewl/Gemfile
@@ -1,4 +1,5 @@
 source 'https://rubygems.org'
+gem 'getoptlong'
 gem 'mime'
 gem 'mime-types', ">=3.3.1"
 gem 'mini_exiftool'
diff --git a/pkgs/by-name/ce/cewl/Gemfile.lock b/pkgs/by-name/ce/cewl/Gemfile.lock
index 6f9bd20b1e0f..92df12d3d70e 100644
--- a/pkgs/by-name/ce/cewl/Gemfile.lock
+++ b/pkgs/by-name/ce/cewl/Gemfile.lock
@@ -1,6 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
+    getoptlong (0.2.1)
     logger (1.7.0)
     mime (0.4.4)
     mime-types (3.7.0)
@@ -25,6 +26,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  getoptlong
   mime
   mime-types (>= 3.3.1)
   mini_exiftool
diff --git a/pkgs/by-name/ce/cewl/gemset.nix b/pkgs/by-name/ce/cewl/gemset.nix
index 1fc11621b17b..3430f892e3b3 100644
--- a/pkgs/by-name/ce/cewl/gemset.nix
+++ b/pkgs/by-name/ce/cewl/gemset.nix
@@ -1,4 +1,14 @@
 {
+  getoptlong = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "198vy9dxyzibqdbw9jg8p2ljj9iknkyiqlyl229vz55rjxrz08zx";
+      type = "gem";
+    };
+    version = "0.2.1";
+  };
   logger = {
     groups = [ "default" ];
     platforms = [ ];
