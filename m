From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asciidoctor-with-extensions: add 'text-hyphen' gem
Date: Tue, 06 Jan 2026 20:16:43 +0000
Message-ID: <477540.patch.03f2122eac9e@nixpkgs.nixlore.dev>
In-Reply-To: <477540@nixpkgs.nixlore.dev>
References: <477540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477540/commits/03f2122eac9e74bb5ccbc682e5c34d4c5a309d6b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to control hyphenation in the PDF backend[1], or else:

  asciidoctor: WARNING: optional gem 'text-hyphen' is not available (reason: cannot load 'text/hyphen'). Functionality disabled.

[1] https://docs.asciidoctor.org/pdf-converter/latest/asciidoc-attributes/

(cherry picked from commit 2da1afa6a892e62d5d96ddb754567cfe001c28f0)
---
 pkgs/by-name/as/asciidoctor-with-extensions/Gemfile    |  1 +
 .../as/asciidoctor-with-extensions/Gemfile.lock        |  2 ++
 pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
index 1aa6e1cd4dc3..148ef6846b2b 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
@@ -11,4 +11,5 @@ gem 'asciidoctor-revealjs'
 gem 'coderay'
 gem 'pygments.rb'
 gem 'rouge'
+gem 'text-hyphen'
 gem 'tilt'
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
index c9222a82c88e..38b0dcc0a794 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
@@ -128,6 +128,7 @@ GEM
       rb-fsevent (~> 0.9, >= 0.9.4)
       rb-inotify (~> 0.9, >= 0.9.7)
     stringio (3.1.8)
+    text-hyphen (1.5.0)
     thread_safe (0.3.6)
     tilt (2.6.1)
     time (0.4.1)
@@ -153,6 +154,7 @@ DEPENDENCIES
   coderay
   pygments.rb
   rouge
+  text-hyphen
   tilt
 
 BUNDLED WITH
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix b/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
index bc1f0bc87758..9b396bb6b7b0 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
@@ -666,6 +666,16 @@
     };
     version = "3.1.8";
   };
+  text-hyphen = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01js0wxz84cc5hzxgqbcqnsa0y6crhdi6plmgkzyfm55p0rlajn4";
+      type = "gem";
+    };
+    version = "1.5.0";
+  };
   thread_safe = {
     groups = [ "default" ];
     platforms = [ ];
