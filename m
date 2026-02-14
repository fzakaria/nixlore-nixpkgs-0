From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] taskjuggler: 3.8.1 -> 3.8.4
Date: Sat, 14 Feb 2026 15:27:55 +0000
Message-ID: <490421.patch.c997b844f79c@nixpkgs.nixlore.dev>
In-Reply-To: <490421@nixpkgs.nixlore.dev>
References: <490421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490421/commits/c997b844f79c599056b5b5ff0fdbe79f8c3e2dfb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskjuggler/Gemfile.lock |  37 ++++++---
 pkgs/by-name/ta/taskjuggler/gemset.nix   | 100 ++++++++++++++++++-----
 2 files changed, 102 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/ta/taskjuggler/Gemfile.lock b/pkgs/by-name/ta/taskjuggler/Gemfile.lock
index 64f624c9f3e8..2e993b53e699 100644
--- a/pkgs/by-name/ta/taskjuggler/Gemfile.lock
+++ b/pkgs/by-name/ta/taskjuggler/Gemfile.lock
@@ -1,17 +1,21 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    base64 (0.2.0)
-    bigdecimal (3.1.9)
-    date (3.4.1)
-    drb (2.2.1)
-    mail (2.8.1)
+    base64 (0.3.0)
+    bigdecimal (4.0.1)
+    date (3.5.1)
+    drb (2.2.3)
+    io-console (0.8.2)
+    logger (1.7.0)
+    mail (2.9.0)
+      logger
       mini_mime (>= 0.1.1)
       net-imap
       net-pop
       net-smtp
     mini_mime (1.1.5)
-    net-imap (0.5.6)
+    mize (0.6.1)
+    net-imap (0.6.3)
       date
       net-protocol
     net-pop (0.1.2)
@@ -20,17 +24,24 @@ GEM
       timeout
     net-smtp (0.5.1)
       net-protocol
+    readline (0.0.4)
+      reline
+    reline (0.6.3)
+      io-console (~> 0.5)
     sync (0.5.0)
-    taskjuggler (3.8.1)
+    taskjuggler (3.8.4)
       mail (~> 2.7, >= 2.7.1)
       term-ansicolor (~> 1.7, >= 1.7.1)
-    term-ansicolor (1.11.2)
-      tins (~> 1.0)
-    timeout (0.4.3)
-    tins (1.38.0)
+      webrick (~> 1.9, >= 1.9.1)
+    term-ansicolor (1.11.3)
+      tins (~> 1)
+    timeout (0.6.0)
+    tins (1.51.1)
       bigdecimal
+      mize (~> 0.6)
+      readline
       sync
-    webrick (1.9.1)
+    webrick (1.9.2)
 
 PLATFORMS
   ruby
@@ -42,4 +53,4 @@ DEPENDENCIES
   webrick
 
 BUNDLED WITH
-   2.5.22
+   2.7.2
diff --git a/pkgs/by-name/ta/taskjuggler/gemset.nix b/pkgs/by-name/ta/taskjuggler/gemset.nix
index 4a37a8e0eb27..e90c3aaf7ccd 100644
--- a/pkgs/by-name/ta/taskjuggler/gemset.nix
+++ b/pkgs/by-name/ta/taskjuggler/gemset.nix
@@ -4,43 +4,64 @@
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
   bigdecimal = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k6qzammv9r6b2cw3siasaik18i6wjc5m0gw5nfdc6jj64h79z1g";
+      sha256 = "19y406nx17arzsbc515mjmr6k5p59afprspa1k423yd9cp8d61wb";
       type = "gem";
     };
-    version = "3.1.9";
+    version = "4.0.1";
   };
   date = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kz6mc4b9m49iaans6cbx031j9y7ldghpi5fzsdh0n3ixwa8w9mz";
+      sha256 = "1h0db8r2v5llxdbzkzyllkfniqw9gm092qn7cbaib73v9lw0c3bm";
       type = "gem";
     };
-    version = "3.4.1";
+    version = "3.5.1";
   };
   drb = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h5kbj9hvg5hb3c7l425zpds0vb42phvln2knab8nmazg2zp5m79";
+      sha256 = "0wrkl7yiix268s2md1h6wh91311w95ikd8fy8m5gx589npyxc00b";
       type = "gem";
     };
-    version = "2.2.1";
+    version = "2.2.3";
+  };
+  io-console = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1k0lk3pwadm2myvpg893n8jshmrf2sigrd4ki15lymy7gixaxqyn";
+      type = "gem";
+    };
+    version = "0.8.2";
+  };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
+      type = "gem";
+    };
+    version = "1.7.0";
   };
   mail = {
     dependencies = [
+      "logger"
       "mini_mime"
       "net-imap"
       "net-pop"
@@ -50,10 +71,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bf9pysw1jfgynv692hhaycfxa8ckay1gjw5hz3madrbrynryfzc";
+      sha256 = "0ha9sgkfqna62c1basc17dkx91yk7ppgjq32k4nhrikirlz6g9kg";
       type = "gem";
     };
-    version = "2.8.1";
+    version = "2.9.0";
   };
   mini_mime = {
     groups = [ "default" ];
@@ -65,6 +86,16 @@
     };
     version = "1.1.5";
   };
+  mize = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "105pjjmncf7q724swbygrbsgmh74ni4s2xaclbyjcm7zg64maca0";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
   net-imap = {
     dependencies = [
       "date"
@@ -74,10 +105,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rgva7p9gvns2ndnqpw503mbd36i2skkggv0c0h192k8xr481phy";
+      sha256 = "1bgjhb65r1bl52wdym6wpbb0r3j7va8s44grggp0jvarfvw7bawv";
       type = "gem";
     };
-    version = "0.5.6";
+    version = "0.6.3";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -112,6 +143,28 @@
     };
     version = "0.5.1";
   };
+  readline = {
+    dependencies = [ "reline" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0shxkj3kbwl43rpg490k826ibdcwpxiymhvjnsc85fg2ggqywf31";
+      type = "gem";
+    };
+    version = "0.0.4";
+  };
+  reline = {
+    dependencies = [ "io-console" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0d8q5c4nh2g9pp758kizh8sfrvngynrjlm0i1zn3cnsnfd4v160i";
+      type = "gem";
+    };
+    version = "0.6.3";
+  };
   sync = {
     groups = [ "default" ];
     platforms = [ ];
@@ -126,15 +179,16 @@
     dependencies = [
       "mail"
       "term-ansicolor"
+      "webrick"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16d5vgz54all8vl3haqy6j69plny3np4kc3wq7wy3xa3i0h7v60z";
+      sha256 = "0mq8991sxdrsmwkfqbpzc6x4gfs03aia7zsy7n0yw21km42lj7ln";
       type = "gem";
     };
-    version = "3.8.1";
+    version = "3.8.4";
   };
   term-ansicolor = {
     dependencies = [ "tins" ];
@@ -142,43 +196,45 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10shkrl9sl1qhrzbmch2cn67w1yy63d0f2948m80b5nl44zwc02b";
+      sha256 = "00s6acqfkjarc8qfn9dmkqir9r9ngl95mvcar96vjph9plxfq0cc";
       type = "gem";
     };
-    version = "1.11.2";
+    version = "1.11.3";
   };
   timeout = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03p31w5ghqfsbz5mcjzvwgkw3h9lbvbknqvrdliy8pxmn9wz02cm";
+      sha256 = "1bz11pq7n1g51f50jqmgyf5b1v64p1pfqmy5l21y6vpr37b2lwkd";
       type = "gem";
     };
-    version = "0.4.3";
+    version = "0.6.0";
   };
   tins = {
     dependencies = [
       "bigdecimal"
+      "mize"
+      "readline"
       "sync"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vc80cw3qbbdfiydv7bj7zvch189mh3ifbz7v0ninnrxnwwd3b4r";
+      sha256 = "0jp4z13vjzd686rq8ys0cr3zv7a1rywhd9y2icpdvlibwqvvq5yc";
       type = "gem";
     };
-    version = "1.38.0";
+    version = "1.51.1";
   };
   webrick = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12d9n8hll67j737ym2zw4v23cn4vxyfkb6vyv1rzpwv6y6a3qbdl";
+      sha256 = "0ca1hr2rxrfw7s613rp4r4bxb454i3ylzniv9b9gxpklqigs3d5y";
       type = "gem";
     };
-    version = "1.9.1";
+    version = "1.9.2";
   };
 }
