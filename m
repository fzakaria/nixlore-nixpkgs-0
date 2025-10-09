From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rubyPackages: add levenshtein-ffi
Date: Thu, 09 Oct 2025 10:04:54 +0000
Message-ID: <450234.patch.5ca6837206e0@nixpkgs.nixlore.dev>
In-Reply-To: <450234@nixpkgs.nixlore.dev>
References: <450234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450234/commits/5ca6837206e050241811f2ef8a35148f4fa10e45
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in preparation to pipal package init
---
 pkgs/development/ruby-modules/with-packages/Gemfile |  1 +
 pkgs/top-level/ruby-packages.nix                    | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index a3a066031825..ea17c701993f 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -87,6 +87,7 @@ gem 'jekyll-webmention_io'
 gem 'jmespath'
 gem 'jwt'
 gem 'kramdown-rfc2629'
+gem 'levenshtein-ffi'
 gem 'libxml-ruby'
 gem 'mail'
 gem 'magic'
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 7d5d53b82af6..d6b7b824aa4f 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -2001,6 +2001,17 @@
     };
     version = "2.4.3";
   };
+  levenshtein-ffi = {
+    dependencies = [ "ffi" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l56819iq5jqyzqr0p7bhikfnj12gny6z8afkmgxnnk7jfjd5ah9";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
   libxml-ruby = {
     groups = [ "default" ];
     platforms = [ ];
