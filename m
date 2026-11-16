From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxidized: 0.37.0 -> 0.38.0
Date: Mon, 16 Nov 2026 13:04:49 +0000
Message-ID: <589003.patch.f6de9c859473@nixpkgs.nixlore.dev>
In-Reply-To: <589003@nixpkgs.nixlore.dev>
References: <589003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589003/commits/f6de9c8594738132b091be038d279583232ee465
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxidized/Gemfile      |  2 +-
 pkgs/by-name/ox/oxidized/Gemfile.lock | 21 +++++++--------
 pkgs/by-name/ox/oxidized/gemset.nix   | 37 +++++++++++++++------------
 3 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ox/oxidized/Gemfile b/pkgs/by-name/ox/oxidized/Gemfile
index af1bf8eafce3..3640733e6585 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile
+++ b/pkgs/by-name/ox/oxidized/Gemfile
@@ -1,6 +1,6 @@
 source 'https://rubygems.org'
 
-gem 'oxidized', '0.37.0'
+gem 'oxidized', '0.38.0'
 gem 'oxidized-web', '0.18.1'
 gem 'oxidized-script', '0.7.0'
 gem 'psych', '~> 5.0'
diff --git a/pkgs/by-name/ox/oxidized/Gemfile.lock b/pkgs/by-name/ox/oxidized/Gemfile.lock
index 70b3ae65075d..a31199cf6b6e 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile.lock
+++ b/pkgs/by-name/ox/oxidized/Gemfile.lock
@@ -7,7 +7,6 @@ GEM
     charlock_holmes (0.7.9)
     concurrent-ruby (1.3.6)
     date (3.5.1)
-    ed25519 (1.4.0)
     emk-sinatra-url-for (0.2.1)
       sinatra (>= 0.9.1.1)
     haml (6.4.0)
@@ -25,22 +24,24 @@ GEM
     net-http-digest_auth (1.4.1)
     net-protocol (0.2.2)
       timeout
-    net-scp (4.1.0)
-      net-ssh (>= 2.6.5, < 8.0.0)
-    net-ssh (7.3.2)
+    net-scp (4.2.2)
+      net-ssh (>= 2.6.5, < 9.0.0)
+    net-ssh (8.1.2)
+      logger
+      openssl (>= 3.2.0)
     net-telnet (0.2.0)
     nio4r (2.7.5)
-    oxidized (0.37.0)
+    openssl (4.0.2)
+    oxidized (0.38.0)
       asetus (~> 0.4)
       bcrypt_pbkdf (~> 1.0)
-      ed25519 (~> 1.2)
       net-ftp (~> 0.2)
       net-http-digest_auth (~> 1.4)
-      net-ssh (~> 7.3)
+      net-ssh (~> 8.1)
       net-telnet (~> 0.2)
       psych (~> 5.0)
-      rugged (~> 1.6)
-      semantic_logger (~> 4.17)
+      rugged (~> 1.9)
+      semantic_logger (>= 4.17, < 6)
       slop (~> 4.6)
       syslog (~> 0.3)
       syslog_protocol (~> 0.9)
@@ -103,7 +104,7 @@ PLATFORMS
 
 DEPENDENCIES
   net-scp (~> 4.1)
-  oxidized (= 0.37.0)
+  oxidized (= 0.38.0)
   oxidized-script (= 0.7.0)
   oxidized-web (= 0.18.1)
   psych (~> 5.0)
diff --git a/pkgs/by-name/ox/oxidized/gemset.nix b/pkgs/by-name/ox/oxidized/gemset.nix
index b5f2946faa97..3dfa6de48a10 100644
--- a/pkgs/by-name/ox/oxidized/gemset.nix
+++ b/pkgs/by-name/ox/oxidized/gemset.nix
@@ -59,16 +59,6 @@
     };
     version = "3.5.1";
   };
-  ed25519 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "01n5rbyws1ijwc5dw7s88xx3zzacxx9k97qn8x11b6k8k18pzs8n";
-      type = "gem";
-    };
-    version = "1.4.0";
-  };
   emk-sinatra-url-for = {
     dependencies = [ "sinatra" ];
     groups = [ "default" ];
@@ -186,20 +176,24 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0p8s7l4pr6hkn0l6rxflsc11alwi1kfg5ysgvsq61lz5l690p6x9";
+      sha256 = "18im3nigwlmwzbs6i2f297x5ijjyd005s2g0fwz5mzmidx9zl9mg";
       type = "gem";
     };
-    version = "4.1.0";
+    version = "4.2.2";
   };
   net-ssh = {
+    dependencies = [
+      "logger"
+      "openssl"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1m1d6rs40rjvdb6df34fi3za1c2ajdiydv4jzpjj03iq7hhrw0k5";
+      sha256 = "13kp4bp2plxsayya3xpycah0p7imgxd36sr2nvdbidbhp9d29kkq";
       type = "gem";
     };
-    version = "7.3.2";
+    version = "8.1.2";
   };
   net-telnet = {
     groups = [ "default" ];
@@ -221,11 +215,20 @@
     };
     version = "2.7.5";
   };
+  openssl = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1hj7wwp4r3jhvnyd8ik85wbs25cq1w61r28pv6ddyn5fd0lasdqh";
+      type = "gem";
+    };
+    version = "4.0.2";
+  };
   oxidized = {
     dependencies = [
       "asetus"
       "bcrypt_pbkdf"
-      "ed25519"
       "net-ftp"
       "net-http-digest_auth"
       "net-ssh"
@@ -241,10 +244,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0apg5psqdkc0h71qpgiq52qnifr41g57agvgyxiq10335gh6c2v0";
+      sha256 = "1qh0lgbcfc006i1qnzxydi440vsx9x1dd8w6866n95n0yxg5ph1b";
       type = "gem";
     };
-    version = "0.37.0";
+    version = "0.38.0";
   };
   oxidized-script = {
     dependencies = [
