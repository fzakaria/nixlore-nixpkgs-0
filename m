From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxidized: 0.33.0 -> 0.34.3
Date: Wed, 06 Aug 2025 09:17:57 +0000
Message-ID: <431397.patch.5ad70481a3f3@nixpkgs.nixlore.dev>
In-Reply-To: <431397@nixpkgs.nixlore.dev>
References: <431397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431397/commits/5ad70481a3f3b7dd6bc4db77e0372da1fac057eb
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxidized/Gemfile      |   4 +-
 pkgs/by-name/ox/oxidized/Gemfile.lock |  61 ++++++++--------
 pkgs/by-name/ox/oxidized/gemset.nix   | 101 +++++++++++++++++---------
 3 files changed, 100 insertions(+), 66 deletions(-)

diff --git a/pkgs/by-name/ox/oxidized/Gemfile b/pkgs/by-name/ox/oxidized/Gemfile
index 6ce79a159835..b53b3a66b17a 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile
+++ b/pkgs/by-name/ox/oxidized/Gemfile
@@ -1,6 +1,6 @@
 source 'https://rubygems.org'
 
-gem 'oxidized', '0.33.0'
-gem 'oxidized-web', '0.16.0'
+gem 'oxidized', '0.34.3'
+gem 'oxidized-web', '0.17.1'
 gem 'oxidized-script', '0.7.0'
 gem 'psych', '~> 5.0'
diff --git a/pkgs/by-name/ox/oxidized/Gemfile.lock b/pkgs/by-name/ox/oxidized/Gemfile.lock
index 84ab95bf8dd6..d07391659612 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile.lock
+++ b/pkgs/by-name/ox/oxidized/Gemfile.lock
@@ -2,11 +2,10 @@ GEM
   remote: https://rubygems.org/
   specs:
     asetus (0.4.0)
-    base64 (0.2.0)
+    base64 (0.3.0)
     bcrypt_pbkdf (1.1.1)
-    bcrypt_pbkdf (1.1.1-arm64-darwin)
-    bcrypt_pbkdf (1.1.1-x86_64-darwin)
     charlock_holmes (0.7.9)
+    concurrent-ruby (1.3.5)
     date (3.4.1)
     ed25519 (1.4.0)
     emk-sinatra-url-for (0.2.1)
@@ -16,10 +15,10 @@ GEM
       thor
       tilt
     htmlentities (4.3.4)
-    json (2.12.0)
+    json (2.13.2)
     logger (1.7.0)
-    multi_json (1.15.0)
-    mustermann (3.0.3)
+    multi_json (1.17.0)
+    mustermann (3.0.4)
       ruby2_keywords (~> 0.0.1)
     net-ftp (0.3.8)
       net-protocol
@@ -32,8 +31,7 @@ GEM
     net-ssh (7.3.0)
     net-telnet (0.2.0)
     nio4r (2.7.4)
-    ostruct (0.6.1)
-    oxidized (0.33.0)
+    oxidized (0.34.3)
       asetus (~> 0.4)
       bcrypt_pbkdf (~> 1.0)
       ed25519 (~> 1.2)
@@ -42,30 +40,31 @@ GEM
       net-scp (~> 4.1)
       net-ssh (~> 7.3)
       net-telnet (~> 0.2)
-      ostruct (~> 0.6)
       psych (~> 5.0)
       rugged (~> 1.6)
+      semantic_logger (~> 4.17.0)
       slop (~> 4.6)
+      syslog (~> 0.3.0)
+      syslog_protocol (~> 0.9.2)
     oxidized-script (0.7.0)
       oxidized (~> 0.29)
       slop (~> 4.6)
-    oxidized-web (0.16.0)
-      charlock_holmes (~> 0.7.5)
+    oxidized-web (0.17.1)
+      charlock_holmes (>= 0.7.5, < 0.8.0)
       emk-sinatra-url-for (~> 0.2)
-      haml (~> 6.0)
-      htmlentities (~> 4.3)
-      json (~> 2.3)
-      ostruct (~> 0.6)
-      oxidized (~> 0.31)
-      puma (>= 3.11.4)
-      sinatra (>= 1.4.6)
-      sinatra-contrib (>= 1.4.6)
+      haml (>= 6.0.0, < 6.4.0)
+      htmlentities (>= 4.3.0, < 4.4.0)
+      json (>= 2.3.0, < 2.14.0)
+      oxidized (~> 0.34.1)
+      puma (~> 6.6.0)
+      sinatra (~> 4.1.1)
+      sinatra-contrib (~> 4.1.1)
     psych (5.2.6)
       date
       stringio
-    puma (6.6.0)
+    puma (6.6.1)
       nio4r (~> 2.0)
-    rack (3.1.14)
+    rack (3.2.0)
     rack-protection (4.1.1)
       base64 (>= 0.1.0)
       logger (>= 1.6.0)
@@ -75,6 +74,8 @@ GEM
       rack (>= 3.0.0)
     ruby2_keywords (0.0.5)
     rugged (1.9.0)
+    semantic_logger (4.17.0)
+      concurrent-ruby (~> 1.0)
     sinatra (4.1.1)
       logger (>= 1.6.0)
       mustermann (~> 3.0)
@@ -90,24 +91,24 @@ GEM
       tilt (~> 2.0)
     slop (4.10.1)
     stringio (3.1.7)
-    temple (0.10.3)
-    thor (1.3.2)
-    tilt (2.6.0)
+    syslog (0.3.0)
+      logger
+    syslog_protocol (0.9.2)
+    temple (0.10.4)
+    thor (1.4.0)
+    tilt (2.6.1)
     time (0.4.1)
       date
     timeout (0.4.3)
 
 PLATFORMS
-  arm64-darwin
   ruby
-  x86_64-darwin
-  x86_64-linux
 
 DEPENDENCIES
-  oxidized (= 0.33.0)
+  oxidized (= 0.34.3)
   oxidized-script (= 0.7.0)
-  oxidized-web (= 0.16.0)
+  oxidized-web (= 0.17.1)
   psych (~> 5.0)
 
 BUNDLED WITH
-   2.5.22
+   2.6.6
diff --git a/pkgs/by-name/ox/oxidized/gemset.nix b/pkgs/by-name/ox/oxidized/gemset.nix
index b97b55961bfc..7ced50f6feab 100644
--- a/pkgs/by-name/ox/oxidized/gemset.nix
+++ b/pkgs/by-name/ox/oxidized/gemset.nix
@@ -14,10 +14,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01qml0yilb9basf7is2614skjp8384h2pycfx86cr8023arfj98g";
+      sha256 = "0yx9yn47a8lkfcjmigk79fykxvr80r4m1i35q82sxzynpbm7lcr7";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.3.0";
   };
   bcrypt_pbkdf = {
     groups = [ "default" ];
@@ -39,6 +39,16 @@
     };
     version = "0.7.9";
   };
+  concurrent-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
+      type = "gem";
+    };
+    version = "1.3.5";
+  };
   date = {
     groups = [ "default" ];
     platforms = [ ];
@@ -100,10 +110,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0l0av82l1i5703fd5qnxr263zw21xmbpx737av3r9pjn0w0cw3xk";
+      sha256 = "0s5vklcy2fgdxa9c6da34jbfrqq7xs6mryjglqqb5iilshcg3q82";
       type = "gem";
     };
-    version = "2.12.0";
+    version = "2.13.2";
   };
   logger = {
     groups = [ "default" ];
@@ -120,10 +130,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pb1g1y3dsiahavspyzkdy39j4q377009f6ix0bh1ag4nqw43l0z";
+      sha256 = "06sabsvnw0x1aqdcswc6bqrqz6705548bfd8z22jxgxfjrn1yn3n";
       type = "gem";
     };
-    version = "1.15.0";
+    version = "1.17.0";
   };
   mustermann = {
     dependencies = [ "ruby2_keywords" ];
@@ -131,10 +141,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "123ycmq6pkivv29bqbv79jv2cs04xakzd0fz1lalgvfs5nxfky6i";
+      sha256 = "08ma2fmxlm6i7lih4mc3har2fzsbj1pl4hhva65kljf6nfvdryl5";
       type = "gem";
     };
-    version = "3.0.3";
+    version = "3.0.4";
   };
   net-ftp = {
     dependencies = [
@@ -212,16 +222,6 @@
     };
     version = "2.7.4";
   };
-  ostruct = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
-      type = "gem";
-    };
-    version = "0.6.1";
-  };
   oxidized = {
     dependencies = [
       "asetus"
@@ -232,19 +232,21 @@
       "net-scp"
       "net-ssh"
       "net-telnet"
-      "ostruct"
       "psych"
       "rugged"
+      "semantic_logger"
       "slop"
+      "syslog"
+      "syslog_protocol"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02vprgsqaafrnkz9fhj27mv8ngir4h1g07zc6s6f7gja5awfwqzm";
+      sha256 = "16k60qxp2lw8l4ny21rk0m6vx3lipdhxp0lslmwn7gqi8wyw6ra8";
       type = "gem";
     };
-    version = "0.33.0";
+    version = "0.34.3";
   };
   oxidized-script = {
     dependencies = [
@@ -267,7 +269,6 @@
       "haml"
       "htmlentities"
       "json"
-      "ostruct"
       "oxidized"
       "puma"
       "sinatra"
@@ -277,10 +278,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1w16ha8rdnqb9j7v9mjdgfh4p0fdmwfxfprs167267ag1mah4268";
+      sha256 = "1kcc7qlz3w530ssfnc7rgqhcwc4f4k3lbgayffwhnzl73s8mdld9";
       type = "gem";
     };
-    version = "0.16.0";
+    version = "0.17.1";
   };
   psych = {
     dependencies = [
@@ -302,20 +303,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11xd3207k5rl6bz0qxhcb3zcr941rhx7ig2f19gxxmdk7s3hcp7j";
+      sha256 = "07pajhv7pqz82kcjc6017y4d0hwz5kp746cydpx1npd79r56xddr";
       type = "gem";
     };
-    version = "6.6.0";
+    version = "6.6.1";
   };
   rack = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i2bjh42cmlkwxjrldqj8g5sfrasdp64xhfr25kvp4ziilm3qqc4";
+      sha256 = "04inzfa1psgl8mywgzaks31am1zh00lyc0mf3zb5jv399m8j3kbr";
       type = "gem";
     };
-    version = "3.1.14";
+    version = "3.2.0";
   };
   rack-protection = {
     dependencies = [
@@ -366,6 +367,17 @@
     };
     version = "1.9.0";
   };
+  semantic_logger = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1s9hs743a8wkqxwpfddsgwlf8ikc9y6n882gpli2xgkab7c60jy5";
+      type = "gem";
+    };
+    version = "4.17.0";
+  };
   sinatra = {
     dependencies = [
       "logger"
@@ -421,35 +433,56 @@
     };
     version = "3.1.7";
   };
+  syslog = {
+    dependencies = [ "logger" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "023lbh48fcn72gwyh1x52ycs1wx1bnhdajmv0qvkidmdsmxnxzjd";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
+  syslog_protocol = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1yb2cmbyj0zmb2yhkgnmghcngrkhcxs4g1svcmgfj90l2hs23nmc";
+      type = "gem";
+    };
+    version = "0.9.2";
+  };
   temple = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fwia5hvc1xz9w7vprzjnsym3v9j5l9ggdvy70jixbvpcpz4acfz";
+      sha256 = "0b7pzx45f1vg6f53midy70ndlmb0k4k03zp4nsq8l0q9dx5yk8dp";
       type = "gem";
     };
-    version = "0.10.3";
+    version = "0.10.4";
   };
   thor = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nmymd86a0vb39pzj2cwv57avdrl6pl3lf5bsz58q594kqxjkw7f";
+      sha256 = "0gcarlmpfbmqnjvwfz44gdjhcmm634di7plcx2zdgwdhrhifhqw7";
       type = "gem";
     };
-    version = "1.3.2";
+    version = "1.4.0";
   };
   tilt = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0szpapi229v3scrvw1pgy0vpjm7z3qlf58m1198kxn70cs278g96";
+      sha256 = "0w27v04d7rnxjr3f65w1m7xyvr6ch6szjj2v5wv1wz6z5ax9pa9m";
       type = "gem";
     };
-    version = "2.6.0";
+    version = "2.6.1";
   };
   time = {
     dependencies = [ "date" ];
