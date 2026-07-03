From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsteg: 0.2.13 -> 0.2.14
Date: Fri, 03 Jul 2026 10:47:23 +0000
Message-ID: <538082.patch.d31519fbba6e@nixpkgs.nixlore.dev>
In-Reply-To: <538082@nixpkgs.nixlore.dev>
References: <538082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538082/commits/d31519fbba6e67a86fd2d5c7f110641a78fc958c
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsteg/Gemfile.lock | 18 ++++++++++--------
 pkgs/by-name/zs/zsteg/gemset.nix   | 25 ++++++++++++++-----------
 2 files changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/zs/zsteg/Gemfile.lock b/pkgs/by-name/zs/zsteg/Gemfile.lock
index ef7578657924..79f91b3e8b12 100644
--- a/pkgs/by-name/zs/zsteg/Gemfile.lock
+++ b/pkgs/by-name/zs/zsteg/Gemfile.lock
@@ -1,25 +1,27 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    forwardable (1.3.3)
-    iostruct (0.5.0)
-    prime (0.1.3)
+    forwardable (1.4.0)
+    iostruct (0.7.0)
+    prime (0.1.4)
       forwardable
       singleton
     rainbow (3.1.1)
     singleton (0.3.0)
-    zpng (0.4.5)
+    zpng (0.4.6)
+      iostruct (>= 0.7.0)
       rainbow (~> 3.1.1)
-    zsteg (0.2.13)
-      iostruct (>= 0.0.5)
+    zsteg (0.2.14)
+      iostruct (>= 0.7.0)
       prime
-      zpng (>= 0.4.5)
+      zpng (>= 0.4.6)
 
 PLATFORMS
   ruby
+  x86_64-linux
 
 DEPENDENCIES
   zsteg
 
 BUNDLED WITH
-   2.6.6
+   2.6.9
diff --git a/pkgs/by-name/zs/zsteg/gemset.nix b/pkgs/by-name/zs/zsteg/gemset.nix
index 37fa75cb8113..e278753a3874 100644
--- a/pkgs/by-name/zs/zsteg/gemset.nix
+++ b/pkgs/by-name/zs/zsteg/gemset.nix
@@ -4,20 +4,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b5g1i3xdvmxxpq4qp0z4v78ivqnazz26w110fh4cvzsdayz8zgi";
+      sha256 = "0f78rjpnhm4lgp1qzadnr6kr02b6afh1lvy7w607k4qjk3641kgi";
       type = "gem";
     };
-    version = "1.3.3";
+    version = "1.4.0";
   };
   iostruct = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pswyhjz9d90bympsz6s0rgv24b8nrd4lk5y16kz67vdw6vbaqbp";
+      sha256 = "1774p81hdx9wd678g4mnaffdhs1340zvvq7h8l80x6mplgz2ygz9";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "0.7.0";
   };
   prime = {
     dependencies = [
@@ -28,10 +28,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qsk9q2n4yb80f5mwslxzfzm2ckar25grghk95cj7sbc1p2k3w5s";
+      sha256 = "0pi2g9sd9ssyrpvbybh4skrgzqrv0rrd1q7ylgrsd519gjzmwxad";
       type = "gem";
     };
-    version = "0.1.3";
+    version = "0.1.4";
   };
   rainbow = {
     groups = [ "default" ];
@@ -54,15 +54,18 @@
     version = "0.3.0";
   };
   zpng = {
-    dependencies = [ "rainbow" ];
+    dependencies = [
+      "iostruct"
+      "rainbow"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xyr7ipgls7wci1gnsz340idm69jls0gind0q4f63ccjwgzsfkqw";
+      sha256 = "0vi4chg2k17ha6ax6wg2fa7bri0c85xzxkd55xk68j5cgngn5x20";
       type = "gem";
     };
-    version = "0.4.5";
+    version = "0.4.6";
   };
   zsteg = {
     dependencies = [
@@ -74,9 +77,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "128kbv9vsi288mj17zwvc45ijpzf3p116vk9kcvkz978hz0n6spm";
+      sha256 = "0vqg35sbicpb93zcwcjyvlqapijh64dfv1v1jh30cqqjhmdf67kn";
       type = "gem";
     };
-    version = "0.2.13";
+    version = "0.2.14";
   };
 }
