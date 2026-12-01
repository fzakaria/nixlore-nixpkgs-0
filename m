From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] gollum: add ostruct gem
Date: Tue, 01 Dec 2026 15:05:34 +0000
Message-ID: <596139.patch.f6a70c2c06d6@nixpkgs.nixlore.dev>
In-Reply-To: <596139@nixpkgs.nixlore.dev>
References: <596139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596139/commits/f6a70c2c06d6cc6dd320104ae28064931ae77a27
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/go/gollum/Gemfile      |  1 +
 pkgs/by-name/go/gollum/Gemfile.lock |  2 ++
 pkgs/by-name/go/gollum/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/go/gollum/Gemfile b/pkgs/by-name/go/gollum/Gemfile
index 5a35216de1fb..8e55cfc998f0 100644
--- a/pkgs/by-name/go/gollum/Gemfile
+++ b/pkgs/by-name/go/gollum/Gemfile
@@ -8,3 +8,4 @@ gem 'creole'      # Creole
 gem 'wikicloth'   # MediaWiki
 gem 'org-ruby'    # Org
 gem 'RedCloth'    # Textile
+gem 'ostruct'
diff --git a/pkgs/by-name/go/gollum/Gemfile.lock b/pkgs/by-name/go/gollum/Gemfile.lock
index a8174d6d1b98..2fd81389f214 100644
--- a/pkgs/by-name/go/gollum/Gemfile.lock
+++ b/pkgs/by-name/go/gollum/Gemfile.lock
@@ -72,6 +72,7 @@ GEM
     octicons (19.25.0)
     org-ruby (0.9.12)
       rubypants (~> 0.2)
+    ostruct (0.6.3)
     psych (5.3.1)
       date
       stringio
@@ -144,6 +145,7 @@ DEPENDENCIES
   creole
   gollum
   org-ruby
+  ostruct
   wikicloth
 
 BUNDLED WITH
diff --git a/pkgs/by-name/go/gollum/gemset.nix b/pkgs/by-name/go/gollum/gemset.nix
index c7ecbe45f2af..0c37b468fec0 100644
--- a/pkgs/by-name/go/gollum/gemset.nix
+++ b/pkgs/by-name/go/gollum/gemset.nix
@@ -360,6 +360,16 @@
     };
     version = "0.9.12";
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
   psych = {
     dependencies = [
       "date"
