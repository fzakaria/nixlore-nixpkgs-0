From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] watson-ruby: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:48 +0000
Message-ID: <596139.patch.4d3be12afcaa@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/4d3be12afcaa0526db5349c103525f932cd73ace
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/wa/watson-ruby/Gemfile      |  1 +
 pkgs/by-name/wa/watson-ruby/Gemfile.lock |  2 ++
 pkgs/by-name/wa/watson-ruby/gemset.nix   | 11 +++++++++++
 3 files changed, 14 insertions(+)

diff --git a/pkgs/by-name/wa/watson-ruby/Gemfile b/pkgs/by-name/wa/watson-ruby/Gemfile
index fc739389e84e..3d6ddc998e3c 100644
--- a/pkgs/by-name/wa/watson-ruby/Gemfile
+++ b/pkgs/by-name/wa/watson-ruby/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'watson-ruby'
+gem 'ostruct'
diff --git a/pkgs/by-name/wa/watson-ruby/Gemfile.lock b/pkgs/by-name/wa/watson-ruby/Gemfile.lock
index 9e3c166400f3..072fdb365c64 100644
--- a/pkgs/by-name/wa/watson-ruby/Gemfile.lock
+++ b/pkgs/by-name/wa/watson-ruby/Gemfile.lock
@@ -2,6 +2,7 @@ GEM
   remote: https://rubygems.org/
   specs:
     json (2.1.0)
+    ostruct (0.6.3)
     watson-ruby (1.6.3)
       json
 
@@ -9,6 +10,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  ostruct
   watson-ruby
 
 BUNDLED WITH
diff --git a/pkgs/by-name/wa/watson-ruby/gemset.nix b/pkgs/by-name/wa/watson-ruby/gemset.nix
index ccd5709b23b7..282f328d56ae 100644
--- a/pkgs/by-name/wa/watson-ruby/gemset.nix
+++ b/pkgs/by-name/wa/watson-ruby/gemset.nix
@@ -7,7 +7,18 @@
     };
     version = "2.1.0";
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
   watson-ruby = {
+    dependencies = [ "json" ];
     source = {
       remotes = [ "https://rubygems.org" ];
       sha256 = "1d5m29nr0i030q8ygmbapwri5ndcg2q6lf8a15bk79lfcp9xyj9w";
