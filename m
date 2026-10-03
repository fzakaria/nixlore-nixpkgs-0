From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] evil-winrm: add readline-ext dependency for remote path completion
Date: Sat, 03 Oct 2026 18:31:00 +0000
Message-ID: <569920.patch.abc890bed55e@nixpkgs.nixlore.dev>
In-Reply-To: <569920@nixpkgs.nixlore.dev>
References: <569920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569920/commits/abc890bed55e37d9a8564c4bff0d24e4771b2ba3
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-winrm/Gemfile      |  1 +
 pkgs/by-name/ev/evil-winrm/Gemfile.lock |  4 +++-
 pkgs/by-name/ev/evil-winrm/gemset.nix   | 10 ++++++++++
 3 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evil-winrm/Gemfile b/pkgs/by-name/ev/evil-winrm/Gemfile
index 2105c75d7aaa..7b54219f188b 100644
--- a/pkgs/by-name/ev/evil-winrm/Gemfile
+++ b/pkgs/by-name/ev/evil-winrm/Gemfile
@@ -5,6 +5,7 @@ gem 'csv'
 gem 'fileutils'
 gem 'logger'
 gem 'readline'
+gem 'readline-ext'
 gem 'stringio'
 gem 'syslog'
 gem 'winrm'
diff --git a/pkgs/by-name/ev/evil-winrm/Gemfile.lock b/pkgs/by-name/ev/evil-winrm/Gemfile.lock
index ed156fecffc3..11deee570414 100644
--- a/pkgs/by-name/ev/evil-winrm/Gemfile.lock
+++ b/pkgs/by-name/ev/evil-winrm/Gemfile.lock
@@ -28,6 +28,7 @@ GEM
       bigdecimal
     readline (0.0.4)
       reline
+    readline-ext (0.2.0)
     reline (0.7.0)
       io-console (~> 0.5)
     rexml (3.4.4)
@@ -62,10 +63,11 @@ DEPENDENCIES
   fileutils
   logger
   readline
+  readline-ext
   stringio
   syslog
   winrm
   winrm-fs
 
 BUNDLED WITH
-   2.6.9
+   2.7.2
diff --git a/pkgs/by-name/ev/evil-winrm/gemset.nix b/pkgs/by-name/ev/evil-winrm/gemset.nix
index f72aefb0a5a7..fb5aad362f81 100644
--- a/pkgs/by-name/ev/evil-winrm/gemset.nix
+++ b/pkgs/by-name/ev/evil-winrm/gemset.nix
@@ -201,6 +201,16 @@
     };
     version = "0.0.4";
   };
+  readline-ext = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1a7aqd7cgrd5j8v639wzfnjawqac6vfz5djxn1acahs2afjx82j9";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
   reline = {
     dependencies = [ "io-console" ];
     groups = [ "default" ];
