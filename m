From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] riemann-dash: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:44 +0000
Message-ID: <596139.patch.5c23c03b7a0f@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/5c23c03b7a0f1a512bae80809c8944fcf0b47cdf
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ri/riemann-dash/Gemfile      |  1 +
 pkgs/by-name/ri/riemann-dash/Gemfile.lock |  2 ++
 pkgs/by-name/ri/riemann-dash/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/ri/riemann-dash/Gemfile b/pkgs/by-name/ri/riemann-dash/Gemfile
index 9abae119ca87..aabadbdff9cb 100644
--- a/pkgs/by-name/ri/riemann-dash/Gemfile
+++ b/pkgs/by-name/ri/riemann-dash/Gemfile
@@ -1,3 +1,4 @@
 source 'https://rubygems.org'
 
 gem "riemann-dash", "0.2.14"
+gem 'ostruct'
diff --git a/pkgs/by-name/ri/riemann-dash/Gemfile.lock b/pkgs/by-name/ri/riemann-dash/Gemfile.lock
index 51c45911462e..2dfb0016f19c 100644
--- a/pkgs/by-name/ri/riemann-dash/Gemfile.lock
+++ b/pkgs/by-name/ri/riemann-dash/Gemfile.lock
@@ -14,6 +14,7 @@ GEM
     ffi (1.17.1-x86_64-linux-gnu)
     ffi (1.17.1-x86_64-linux-musl)
     multi_json (1.3.6)
+    ostruct (0.6.3)
     rack (1.6.13)
     rack-protection (1.5.5)
       rack
@@ -52,6 +53,7 @@ PLATFORMS
   x86_64-linux-musl
 
 DEPENDENCIES
+  ostruct
   riemann-dash (= 0.2.14)
 
 BUNDLED WITH
diff --git a/pkgs/by-name/ri/riemann-dash/gemset.nix b/pkgs/by-name/ri/riemann-dash/gemset.nix
index 65246bba7ef2..ee24b60d466d 100644
--- a/pkgs/by-name/ri/riemann-dash/gemset.nix
+++ b/pkgs/by-name/ri/riemann-dash/gemset.nix
@@ -29,6 +29,16 @@
     };
     version = "1.3.6";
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
   rack = {
     groups = [ "default" ];
     platforms = [ ];
