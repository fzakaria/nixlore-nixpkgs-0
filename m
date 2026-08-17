From: "Marcin Rogacki" <rogacki.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashly: 1.2.10 -> 1.4.0
Date: Mon, 17 Aug 2026 10:52:25 +0000
Message-ID: <553615.patch.e278fea60132@nixpkgs.nixlore.dev>
In-Reply-To: <553615@nixpkgs.nixlore.dev>
References: <553615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553615/commits/e278fea601324a4acda91efa6d99574df3806fce
X-GitHub-Login: marcinrogacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashly/Gemfile.lock |  61 +++++++-------
 pkgs/by-name/ba/bashly/gemset.nix   | 121 +++++++++++++++++-----------
 2 files changed, 106 insertions(+), 76 deletions(-)

diff --git a/pkgs/by-name/ba/bashly/Gemfile.lock b/pkgs/by-name/ba/bashly/Gemfile.lock
index 35f47550c99e..0e41f0278333 100644
--- a/pkgs/by-name/ba/bashly/Gemfile.lock
+++ b/pkgs/by-name/ba/bashly/Gemfile.lock
@@ -1,43 +1,48 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    bashly (1.2.10)
-      colsole (>= 0.8.1, < 2)
-      completely (>= 0.6.1, < 0.8)
-      filewatcher (~> 2.0)
+    bashly (1.4.0)
+      colsole (~> 1.0)
+      completely (~> 0.8.0)
       gtx (~> 0.1.1)
-      logger (>= 1, < 3)
+      listen (~> 3.9)
       lp (~> 0.2.0)
-      mister_bin (~> 0.8.1)
-      ostruct (>= 0, < 2)
+      mister_bin (~> 0.9.0)
       requires (~> 1.1)
       tty-markdown (~> 0.7.2)
-    cgi (0.4.2)
-    colsole (1.0.0)
-    completely (0.7.0)
-      colsole (>= 0.8.1, < 2)
+    colsole (1.0.1)
+    completely (0.8.0)
+      colsole (~> 1.0.0)
+      erb
       mister_bin (~> 0.7)
     docopt_ng (0.7.1)
-    erb (4.0.4)
-      cgi (>= 0.3.3)
-    filewatcher (2.1.0)
-      module_methods (~> 0.1.0)
-    gtx (0.1.1)
-      erb (~> 4.0)
-    kramdown (2.5.1)
-      rexml (>= 3.3.9)
-    logger (1.6.6)
+    erb (6.0.7)
+    ffi (1.17.4)
+    gtx (0.1.2)
+      erb (>= 4.0, < 7)
+    io-console (0.9.2)
+    kramdown (2.5.2)
+      rexml (>= 3.4.4)
+    listen (3.10.0)
+      logger
+      rb-fsevent (~> 0.10, >= 0.10.3)
+      rb-inotify (~> 0.9, >= 0.9.10)
+    logger (1.7.0)
     lp (0.2.1)
-    mister_bin (0.8.1)
-      colsole (>= 0.8.1, < 2)
-      docopt_ng (~> 0.7, >= 0.7.1)
-    module_methods (0.1.0)
-    ostruct (0.6.1)
+    mister_bin (0.9.0)
+      colsole (~> 1.0.0)
+      docopt_ng (~> 0.7.1)
+      reline (~> 0.6)
     pastel (0.8.0)
       tty-color (~> 0.5)
+    rb-fsevent (0.11.2)
+    rb-inotify (0.11.1)
+      ffi (~> 1.0)
+    reline (0.7.0)
+      io-console (~> 0.5)
     requires (1.1.0)
-    rexml (3.4.1)
-    rouge (4.5.1)
+    rexml (3.4.4)
+    rouge (4.7.0)
     strings (0.2.1)
       strings-ansi (~> 0.2)
       unicode-display_width (>= 1.5, < 3.0)
@@ -62,4 +67,4 @@ DEPENDENCIES
   bashly
 
 BUNDLED WITH
-   2.6.2
+   2.7.2
diff --git a/pkgs/by-name/ba/bashly/gemset.nix b/pkgs/by-name/ba/bashly/gemset.nix
index f295e3b5d434..6bb84a5294c2 100644
--- a/pkgs/by-name/ba/bashly/gemset.nix
+++ b/pkgs/by-name/ba/bashly/gemset.nix
@@ -3,12 +3,10 @@
     dependencies = [
       "colsole"
       "completely"
-      "filewatcher"
       "gtx"
-      "logger"
+      "listen"
       "lp"
       "mister_bin"
-      "ostruct"
       "requires"
       "tty-markdown"
     ];
@@ -16,44 +14,35 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dzvgrk5vqncvwi1dn7kk5gzfjcr58jmqb6cyqcspwj6mr6zp7sw";
+      sha256 = "1a5kqfwkknwd2j1dbdbqgyikm196ah22dfx9f34yq5xy15im19cs";
       type = "gem";
     };
-    version = "1.2.10";
-  };
-  cgi = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1rj7agrnd1a4282vg13qkpwky0379svdb2z2lc0wl8588q6ikjx3";
-      type = "gem";
-    };
-    version = "0.4.2";
+    version = "1.4.0";
   };
   colsole = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fvf6dz2wsvjk7q24z0dm8lajq3p2l6i5ywf3mxj683rmhwq49bg";
+      sha256 = "00kvcnfnqiczrrdbfr0jwhvwym29d0y43zjg09y8gnz2mh0a6ckn";
       type = "gem";
     };
-    version = "1.0.0";
+    version = "1.0.1";
   };
   completely = {
     dependencies = [
       "colsole"
+      "erb"
       "mister_bin"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j3kpgmcvvs257m2zqhc3jlyrflhphcmy19lwgamv9p6xg100ak1";
+      sha256 = "0pkciknwlfkxjmdbww6nprim7wz5pzn7gwj1ga8lfpw0hifwv4z4";
       type = "gem";
     };
-    version = "0.7.0";
+    version = "0.8.0";
   };
   docopt_ng = {
     groups = [ "default" ];
@@ -66,26 +55,24 @@
     version = "0.7.1";
   };
   erb = {
-    dependencies = [ "cgi" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05wpc7pn1k6jik7i57vfrj6k5lda39hrny0q3706pi05c886w4fy";
+      sha256 = "14pfj6zn0p1hxj6s6s0r7d424wap8zl9zxf89nj79y8fbg16vjn5";
       type = "gem";
     };
-    version = "4.0.4";
+    version = "6.0.7";
   };
-  filewatcher = {
-    dependencies = [ "module_methods" ];
+  ffi = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03f9v57c5zag09mi10yjhdx7y0vv2w5wrnwzbij9hhkwh43rk077";
+      sha256 = "1kqasqvy8d7r09ri4n6bkdwbk63j7afd9ilsw34nzlgh0qp69ldw";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "1.17.4";
   };
   gtx = {
     dependencies = [ "erb" ];
@@ -93,10 +80,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1w0hbr9i6jpn9spbb13ipg2fajkwa51y56jw21ziwsddmv997274";
+      sha256 = "1fpknqc50vsgwylvx7xzj4b401gxrnd4wp6cy81l23qakb6192v6";
       type = "gem";
     };
-    version = "0.1.1";
+    version = "0.1.2";
+  };
+  io-console = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "026v93kja19bfslnwi9xfq2dj4r89kkwdprim4whjg6h3n4lz9zg";
+      type = "gem";
+    };
+    version = "0.9.2";
   };
   kramdown = {
     dependencies = [ "rexml" ];
@@ -104,20 +101,35 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "131nwypz8b4pq1hxs6gsz3k00i9b75y3cgpkq57vxknkv6mvdfw7";
+      sha256 = "1yh2gwpwhh0p4vc0aabzn0hb55av0wkcq3gh3w8zkdk69hh4598v";
+      type = "gem";
+    };
+    version = "2.5.2";
+  };
+  listen = {
+    dependencies = [
+      "logger"
+      "rb-fsevent"
+      "rb-inotify"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ln9c0vx165hkfbn2817qw4m6i77xcxh6q0r5v6fqfhlcbdq5qf6";
       type = "gem";
     };
-    version = "2.5.1";
+    version = "3.10.0";
   };
   logger = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05s008w9vy7is3njblmavrbdzyrwwc1fsziffdr58w9pwqj8sqfx";
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
       type = "gem";
     };
-    version = "1.6.6";
+    version = "1.7.0";
   };
   lp = {
     groups = [ "default" ];
@@ -133,46 +145,59 @@
     dependencies = [
       "colsole"
       "docopt_ng"
+      "reline"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zz3vpy6xrgzln2dpxgcnrq1bpzz0syl60whqc9zf8j29mayw1fy";
+      sha256 = "1lz7kc3nj4h0avk4zfkc7ahrfxl242ry05scx1w1kbsgvc0y8kv2";
       type = "gem";
     };
-    version = "0.8.1";
+    version = "0.9.0";
   };
-  module_methods = {
+  pastel = {
+    dependencies = [ "tty-color" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1886wjscfripgzlmyvcd0jmlzwr6hxvklm2a5rm32dw5bf7bvjki";
+      sha256 = "0xash2gj08dfjvq4hy6l1z22s5v30fhizwgs10d6nviggpxsj7a8";
       type = "gem";
     };
-    version = "0.1.0";
+    version = "0.8.0";
   };
-  ostruct = {
+  rb-fsevent = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
+      sha256 = "1zmf31rnpm8553lqwibvv3kkx0v7majm1f341xbxc0bk5sbhp423";
       type = "gem";
     };
-    version = "0.6.1";
+    version = "0.11.2";
   };
-  pastel = {
-    dependencies = [ "tty-color" ];
+  rb-inotify = {
+    dependencies = [ "ffi" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xash2gj08dfjvq4hy6l1z22s5v30fhizwgs10d6nviggpxsj7a8";
+      sha256 = "0vmy8xgahixcz6hzwy4zdcyn2y6d6ri8dqv5xccgzc1r292019x0";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.11.1";
+  };
+  reline = {
+    dependencies = [ "io-console" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0gaq2lc463ap1srz7y5kh2p4dxazs7vjrpiby58d9yfvan72s0av";
+      type = "gem";
+    };
+    version = "0.7.0";
   };
   requires = {
     groups = [ "default" ];
@@ -189,20 +214,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      sha256 = "0hninnbvqd2pn40h863lbrn9p11gvdxp928izkag5ysx8b1s5q0r";
       type = "gem";
     };
-    version = "3.4.1";
+    version = "3.4.4";
   };
   rouge = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pchwrkr0994v7mh054lcp0na3bk3mj2sk0dc33bn6bhxrnirj1a";
+      sha256 = "0fd77qcz603mli4lyi97cjzkv02hsfk60m495qv5qcn02mkqk9fv";
       type = "gem";
     };
-    version = "4.5.1";
+    version = "4.7.0";
   };
   strings = {
     dependencies = [
