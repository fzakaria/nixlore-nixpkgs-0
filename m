From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiera-eyaml: 3.0.0 -> 4.3.0
Date: Thu, 14 Aug 2025 00:50:19 +0000
Message-ID: <433525.patch.262b00e073f4@nixpkgs.nixlore.dev>
In-Reply-To: <433525@nixpkgs.nixlore.dev>
References: <433525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433525/commits/262b00e073f445e428c5f10c579d55d3ebf053f2
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiera-eyaml/Gemfile      |  1 +
 pkgs/by-name/hi/hiera-eyaml/Gemfile.lock | 18 ++++++----
 pkgs/by-name/hi/hiera-eyaml/gemset.nix   | 46 ++++++++++++++++++++----
 3 files changed, 53 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/hi/hiera-eyaml/Gemfile b/pkgs/by-name/hi/hiera-eyaml/Gemfile
index 2c2e8f27e403..caa2412dd3d6 100644
--- a/pkgs/by-name/hi/hiera-eyaml/Gemfile
+++ b/pkgs/by-name/hi/hiera-eyaml/Gemfile
@@ -1,3 +1,4 @@
 source 'https://rubygems.org'
 
 gem 'hiera-eyaml'
+gem 'base64' # Needed with ruby >= 3.4.0 since it got removed from stdlib
diff --git a/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock b/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock
index 918df753a382..4a923a15c89c 100644
--- a/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock
+++ b/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock
@@ -1,17 +1,23 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    hiera-eyaml (3.0.0)
-      highline (~> 1.6.19)
-      optimist
-    highline (1.6.21)
-    optimist (3.0.0)
+    base64 (0.3.0)
+    hiera-eyaml (4.3.0)
+      highline (>= 2.1, < 4)
+      optimist (~> 3.1)
+    highline (3.1.2)
+      reline
+    io-console (0.8.1)
+    optimist (3.2.1)
+    reline (0.6.2)
+      io-console (~> 0.5)
 
 PLATFORMS
   ruby
 
 DEPENDENCIES
+  base64
   hiera-eyaml
 
 BUNDLED WITH
-   2.1.4
+   2.5.22
diff --git a/pkgs/by-name/hi/hiera-eyaml/gemset.nix b/pkgs/by-name/hi/hiera-eyaml/gemset.nix
index 605b14da800d..b792953637ab 100644
--- a/pkgs/by-name/hi/hiera-eyaml/gemset.nix
+++ b/pkgs/by-name/hi/hiera-eyaml/gemset.nix
@@ -1,4 +1,14 @@
 {
+  base64 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0yx9yn47a8lkfcjmigk79fykxvr80r4m1i35q82sxzynpbm7lcr7";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
   hiera-eyaml = {
     dependencies = [
       "highline"
@@ -8,27 +18,51 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "049rxnwyivqgyjl0sjg7cb2q44ic0wsml288caspd1ps8v31gl18";
+      sha256 = "02mb113yjzwb6jkckybzsiq803c688r9xpv4w1nxbckhkpma5sqr";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "4.3.0";
   };
   highline = {
+    dependencies = [ "reline" ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06bml1fjsnrhd956wqq5k3w8cyd09rv1vixdpa3zzkl6xs72jdn1";
+      sha256 = "0jmvyhjp2v3iq47la7w6psrxbprnbnmzz0hxxski3vzn356x7jv7";
       type = "gem";
     };
-    version = "1.6.21";
+    version = "3.1.2";
+  };
+  io-console = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jszj95hazqqpnrjjzr326nn1j32xmsc9xvd97mbcrrgdc54858y";
+      type = "gem";
+    };
+    version = "0.8.1";
   };
   optimist = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05jxrp3nbn5iilc1k7ir90mfnwc5abc9h78s5rpm3qafwqxvcj4j";
+      sha256 = "0kp3f8g7g7cbw5vfkmpdv71pphhpcxk3lpc892mj9apkd7ys1y4c";
+      type = "gem";
+    };
+    version = "3.2.1";
+  };
+  reline = {
+    dependencies = [ "io-console" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ii8l0q5zkang3lxqlsamzfz5ja7jc8ln905isfdawl802k2db8x";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "0.6.2";
   };
 }
