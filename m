From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] riemann-tools: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:45 +0000
Message-ID: <596139.patch.3660aa3a5a58@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/3660aa3a5a585f045234a9c4add85e48aa855152
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ri/riemann-tools/Gemfile      |  1 +
 pkgs/by-name/ri/riemann-tools/Gemfile.lock |  2 ++
 pkgs/by-name/ri/riemann-tools/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/ri/riemann-tools/Gemfile b/pkgs/by-name/ri/riemann-tools/Gemfile
index b2e34d5120e0..cf3675bb4f81 100644
--- a/pkgs/by-name/ri/riemann-tools/Gemfile
+++ b/pkgs/by-name/ri/riemann-tools/Gemfile
@@ -1,3 +1,4 @@
 source 'https://rubygems.org'
 
 gem "riemann-tools"
+gem 'ostruct'
diff --git a/pkgs/by-name/ri/riemann-tools/Gemfile.lock b/pkgs/by-name/ri/riemann-tools/Gemfile.lock
index a3e1ea62a8c5..95a7ae052d29 100644
--- a/pkgs/by-name/ri/riemann-tools/Gemfile.lock
+++ b/pkgs/by-name/ri/riemann-tools/Gemfile.lock
@@ -5,6 +5,7 @@ GEM
     json (1.8.6)
     mtrc (0.0.4)
     optimist (3.0.0)
+    ostruct (0.6.3)
     riemann-client (0.2.6)
       beefcake (>= 0.3.5, <= 1.0.0)
       mtrc (>= 0.0.4)
@@ -19,6 +20,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  ostruct
   riemann-tools
 
 BUNDLED WITH
diff --git a/pkgs/by-name/ri/riemann-tools/gemset.nix b/pkgs/by-name/ri/riemann-tools/gemset.nix
index ddc328b0a2c3..edbf2291e1aa 100644
--- a/pkgs/by-name/ri/riemann-tools/gemset.nix
+++ b/pkgs/by-name/ri/riemann-tools/gemset.nix
@@ -39,6 +39,16 @@
     };
     version = "3.0.0";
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
   riemann-client = {
     dependencies = [
       "beefcake"
