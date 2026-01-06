From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asciidoctor-with-extensions: add 'tilt' gem
Date: Tue, 06 Jan 2026 20:16:42 +0000
Message-ID: <477540.patch.fe9c2192dce4@nixpkgs.nixlore.dev>
In-Reply-To: <477540@nixpkgs.nixlore.dev>
References: <477540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477540/commits/fe9c2192dce4b80476ad3d6c536de56fbd5ceed1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tilt was added to asciidoctor in 2023, and I think it's good to sync up
asciidoctor-with-extensions, so that it becomes a *superset* of the base
asciidoctor package.

tilt is a dependency for
https://docs.asciidoctor.org/asciidoctor/latest/convert/templates/.

(cherry picked from commit 77313b3184cf0f39f930938fcdb65e92ecf13476)
---
 pkgs/by-name/as/asciidoctor-with-extensions/Gemfile    |  1 +
 .../as/asciidoctor-with-extensions/Gemfile.lock        |  2 ++
 pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
index a13c8e6750bc..1aa6e1cd4dc3 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
@@ -11,3 +11,4 @@ gem 'asciidoctor-revealjs'
 gem 'coderay'
 gem 'pygments.rb'
 gem 'rouge'
+gem 'tilt'
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
index 8983362c91ec..c9222a82c88e 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
@@ -129,6 +129,7 @@ GEM
       rb-inotify (~> 0.9, >= 0.9.7)
     stringio (3.1.8)
     thread_safe (0.3.6)
+    tilt (2.6.1)
     time (0.4.1)
       date
     treetop (1.6.18)
@@ -152,6 +153,7 @@ DEPENDENCIES
   coderay
   pygments.rb
   rouge
+  tilt
 
 BUNDLED WITH
    2.7.2
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix b/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
index a1f70de4e910..bc1f0bc87758 100644
--- a/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
@@ -676,6 +676,16 @@
     };
     version = "0.3.6";
   };
+  tilt = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0w27v04d7rnxjr3f65w1m7xyvr6ch6szjj2v5wv1wz6z5ax9pa9m";
+      type = "gem";
+    };
+    version = "2.6.1";
+  };
   time = {
     dependencies = [ "date" ];
     groups = [ "default" ];
