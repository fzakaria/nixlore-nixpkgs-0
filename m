From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages: pin mini_magick to 5.2.0
Date: Mon, 24 Nov 2025 19:38:32 +0000
Message-ID: <464673.patch.33b53302d324@nixpkgs.nixlore.dev>
In-Reply-To: <464673@nixpkgs.nixlore.dev>
References: <464673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464673/commits/33b53302d324b4f736d54786f4e543575c7cf198
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a regression in jekyll-favicon where mini_magick 5.3.1 caused build failures due to changed argument handling in MiniMagick::Tool.new.

Fixes #464647
The mini_magick version is pinned to 5.2.0 in the Gemfile that generates the shared ruby-packages.nix.
---
 .../ruby-modules/with-packages/Gemfile        |  2 +-
 pkgs/top-level/ruby-packages.nix              | 39 +++++++++++--------
 2 files changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 15beee6b0113..ef2a3aebab4f 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -102,7 +102,7 @@ gem 'mail'
 gem 'magic'
 gem 'markaby'
 gem 'method_source'
-gem 'mini_magick'
+gem 'mini_magick', '~> 5.2.0' # https://github.com/NixOS/nixpkgs/issues/464647
 gem 'msgpack'
 gem 'mysql2'
 # gem 'mysql' deprecated
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index ab8da86f2c5c..7dac73d78369 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -2860,15 +2860,18 @@
     version = "3.2025.0924";
   };
   mini_magick = {
-    dependencies = [ "logger" ];
+    dependencies = [
+      "benchmark"
+      "logger"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1i2ilgjfjqc6sw4cwa4g9w3ngs41yvvazr9y82vapp5sfvymsf99";
+      sha256 = "0jiz4jqsrmgnkyvpmsq2vicmvdqa6q2ibzx93lnj8f0xvfzzymr7";
       type = "gem";
     };
-    version = "5.3.1";
+    version = "5.2.0";
   };
   mini_mime = {
     groups = [ "default" ];
@@ -2910,10 +2913,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15jskd97qz3zsmyvfqb4shb557560qqdlfrc6jx0n8wf4za66spi";
+      sha256 = "1qyda32pf9jivaw2m7yymxshqxxd0fhjn7zpbagvmfc5c65128gh";
       type = "gem";
     };
-    version = "5.26.1";
+    version = "5.26.2";
   };
   molinillo = {
     groups = [ "default" ];
@@ -3259,10 +3262,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rflz4di59qd2y8vxq8hr1kv3kyyvyd5aasa924riq4pw95kvac1";
+      sha256 = "0y3cs1c6bvrbpdwdvjhs8qx256xkipfmr1418bxr23k63qqqjz23";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "2.2.0";
   };
   pango = {
     dependencies = [
@@ -4062,10 +4065,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x5bv4yrm02ma8qy5127arz3zx0y7cjmw7mrnffijp6gxw7z71b4";
+      sha256 = "157hg99cq6ys670sw8xbggnvxc9yl50h1zhllki925kkihlwrdbg";
       type = "gem";
     };
-    version = "1.80.2";
+    version = "1.81.7";
   };
   rubocop-ast = {
     dependencies = [
@@ -4141,10 +4144,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10b93m34plp7rssbvdcci2k1zqlranmrpgmygsch6c6fh1n8pll0";
+      sha256 = "1xx96yfi5aqm1d3aps2nl5mls0vnm8xwvw75vy1ik3vc0rm09cqw";
       type = "gem";
     };
-    version = "0.26.3";
+    version = "0.26.4";
   };
   ruby-lxc = {
     groups = [ "default" ];
@@ -4344,15 +4347,19 @@
     version = "3.1.0";
   };
   seccomp-tools = {
-    dependencies = [ "os" ];
+    dependencies = [
+      "logger"
+      "os"
+      "racc"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0v5zyby5glih0prddxm8wp6gn2glrnvf7y4r64k4iqfpdazdpsa3";
+      sha256 = "1w12yvg1zdd6kkmgcwnblnj5s8jr4qzjh7nfffbibxi066nb8vn2";
       type = "gem";
     };
-    version = "1.6.1";
+    version = "1.6.2";
   };
   securerandom = {
     groups = [ "default" ];
@@ -4584,10 +4591,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wpshw7v55hrh4izmaqp9f9vncj6hsf3syzkjc1ncvf2zahrh3bd";
+      sha256 = "0xm0yr9y3dj7mp1fgwydg9plgnpdlxnzjgns82zglccf49ihw1gc";
       type = "gem";
     };
-    version = "1.51.1";
+    version = "1.52.0";
   };
   standard-custom = {
     dependencies = [
