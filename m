From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waterfurnace_aurora: 1.5.8 -> 1.7.0
Date: Tue, 28 Jul 2026 02:13:08 +0000
Message-ID: <546520.patch.9421e95a31d7@nixpkgs.nixlore.dev>
In-Reply-To: <546520@nixpkgs.nixlore.dev>
References: <546520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546520/commits/9421e95a31d78aee44528784aa022ff6bc948d3d
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/waterfurnace_aurora/Gemfile.lock       | 62 ++++++++-------
 .../by-name/wa/waterfurnace_aurora/gemset.nix | 77 +++++++++++--------
 2 files changed, 79 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/wa/waterfurnace_aurora/Gemfile.lock b/pkgs/by-name/wa/waterfurnace_aurora/Gemfile.lock
index 732bb3318f06..058567a505e6 100644
--- a/pkgs/by-name/wa/waterfurnace_aurora/Gemfile.lock
+++ b/pkgs/by-name/wa/waterfurnace_aurora/Gemfile.lock
@@ -2,52 +2,53 @@ GEM
   remote: https://rubygems.org/
   specs:
     base64 (0.3.0)
-    ccutrer-serialport (1.1.0)
+    ccutrer-serialport (1.2.0)
       ffi (~> 1.9, >= 1.9.3)
     digest-crc (0.7.0)
       rake (>= 12.0.0, < 14.0.0)
-    ffi (1.17.2)
-    ffi (1.17.2-aarch64-linux-gnu)
-    ffi (1.17.2-aarch64-linux-musl)
-    ffi (1.17.2-arm-linux-gnu)
-    ffi (1.17.2-arm-linux-musl)
-    ffi (1.17.2-arm64-darwin)
-    ffi (1.17.2-x86-linux-gnu)
-    ffi (1.17.2-x86-linux-musl)
-    ffi (1.17.2-x86_64-darwin)
-    ffi (1.17.2-x86_64-linux-gnu)
-    ffi (1.17.2-x86_64-linux-musl)
-    homie-mqtt (1.8.0)
+    ffi (1.17.4)
+    ffi (1.17.4-aarch64-linux-gnu)
+    ffi (1.17.4-aarch64-linux-musl)
+    ffi (1.17.4-arm-linux-gnu)
+    ffi (1.17.4-arm-linux-musl)
+    ffi (1.17.4-arm64-darwin)
+    ffi (1.17.4-x86-linux-gnu)
+    ffi (1.17.4-x86-linux-musl)
+    ffi (1.17.4-x86_64-darwin)
+    ffi (1.17.4-x86_64-linux-gnu)
+    ffi (1.17.4-x86_64-linux-musl)
+    homie-mqtt (1.8.2)
       mqtt-ccutrer (~> 1.0, >= 1.0.3)
       ruby2_keywords (~> 0.0.5)
-    json (2.16.0)
+    json (2.21.1)
     logger (1.7.0)
-    mqtt-ccutrer (1.0.3)
-    mqtt-homeassistant (1.0.3)
+    mqtt-ccutrer (1.1.2)
+      logger (~> 1.7)
+      uri (>= 0.13.1, < 2.0.a)
+    mqtt-homeassistant (1.2.1)
       json (~> 2.0)
       mqtt-ccutrer (~> 1.0, >= 1.0.3)
-    mqtt-homie-homeassistant (1.1.0)
+    mqtt-homie-homeassistant (1.2.2)
       homie-mqtt (~> 1.7)
-      mqtt-homeassistant (~> 1.0, >= 1.0.3)
-    mustermann (3.0.4)
-      ruby2_keywords (~> 0.0.1)
+      mqtt-homeassistant (~> 1.2)
+    mustermann (3.1.1)
     net-telnet (0.2.0)
     net-telnet-rfc2217 (1.0.2)
       net-telnet (~> 0.2.0)
     nio4r (2.7.5)
-    puma (6.6.1)
+    puma (7.2.1)
       nio4r (~> 2.0)
-    rack (3.2.4)
+    rack (3.2.6)
     rack-protection (4.2.1)
       base64 (>= 0.1.0)
       logger (>= 1.6.0)
       rack (>= 3.0.0, < 4)
-    rack-session (2.1.1)
+    rack-session (2.1.2)
       base64 (>= 0.1.0)
       rack (>= 3.0.0)
-    rackup (2.2.1)
+    rackup (2.3.1)
       rack (>= 3)
-    rake (13.3.1)
+    rake (13.4.2)
     rmodbus (2.1.3)
       digest-crc (~> 0.1)
     ruby2_keywords (0.0.5)
@@ -58,15 +59,18 @@ GEM
       rack-protection (= 4.2.1)
       rack-session (>= 2.0.0, < 3)
       tilt (~> 2.0)
-    tilt (2.6.1)
-    waterfurnace_aurora (1.5.8)
+    tilt (2.8.0)
+    uri (1.1.1)
+    waterfurnace_aurora (1.7.0)
       ccutrer-serialport (~> 1.0)
-      mqtt-homie-homeassistant (~> 1.0, >= 1.0.6)
+      homie-mqtt (~> 1.8, >= 1.8.2)
+      mqtt-homie-homeassistant (~> 1.2, >= 1.2.2)
       net-telnet-rfc2217 (~> 1.0, >= 1.0.1)
-      puma (~> 6.4)
+      puma (~> 7.2)
       rackup (>= 1.0.0, < 3.0.a)
       rmodbus (~> 2.1)
       sinatra (>= 2.2.4, < 5.0.a)
+      uri (>= 0.13.1, < 2.0.a)
 
 PLATFORMS
   aarch64-linux-gnu
diff --git a/pkgs/by-name/wa/waterfurnace_aurora/gemset.nix b/pkgs/by-name/wa/waterfurnace_aurora/gemset.nix
index 711db29dfba4..75c16953ff7c 100644
--- a/pkgs/by-name/wa/waterfurnace_aurora/gemset.nix
+++ b/pkgs/by-name/wa/waterfurnace_aurora/gemset.nix
@@ -15,10 +15,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x3mgdzr33xymbaidj273dax3591j7kpyia4nxhlji9dapsnbal5";
+      sha256 = "069fzwdij5i6iiqzfjb75bhkz7nwnqrwsr4m1m8ak149pcvjwm08";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.2.0";
   };
   digest-crc = {
     dependencies = [ "rake" ];
@@ -36,10 +36,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19kdyjg3kv7x0ad4xsd4swy5izsbb1vl1rpb6qqcqisr5s23awi9";
+      sha256 = "1kqasqvy8d7r09ri4n6bkdwbk63j7afd9ilsw34nzlgh0qp69ldw";
       type = "gem";
     };
-    version = "1.17.2";
+    version = "1.17.4";
   };
   homie-mqtt = {
     dependencies = [
@@ -50,20 +50,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1aizmy6h60s5sj9x0q5i4174lmrzfm7283bvdz44mazgr486fa0b";
+      sha256 = "0vvvig5ccbj7byhn038s9d0w7vs3h3s0n4rrs60vq66n2nra2hnj";
       type = "gem";
     };
-    version = "1.8.0";
+    version = "1.8.2";
   };
   json = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "098m3q2jrx4xbf0knrbmflsynmmb5x9q9b0bzpmj7jmm1cr30mna";
+      sha256 = "10q54a0dkm0050n0zzqiv2ln8w931wszybbhym1i8r4mbpvkv90k";
       type = "gem";
     };
-    version = "2.16.0";
+    version = "2.21.1";
   };
   logger = {
     groups = [ "default" ];
@@ -76,14 +76,18 @@
     version = "1.7.0";
   };
   mqtt-ccutrer = {
+    dependencies = [
+      "logger"
+      "uri"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17jv2snnk9lmdpbz5gjc5g6p6zrbws0gh4d3rd40nyb9shv1biwg";
+      sha256 = "0n24dk6v4s0593v4dkpig4s60qixjlpiyl2a3j3kmj27yrsvvs6v";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "1.1.2";
   };
   mqtt-homeassistant = {
     dependencies = [
@@ -94,10 +98,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vsn78gw55npkrzfvgjwq0qjhmr1dry9llrzbh0qwqxr3p90p6fi";
+      sha256 = "07g17lnxk06khfnfdnw221s9rqldgbcvbw82yd2310z71lsblnha";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "1.2.1";
   };
   mqtt-homie-homeassistant = {
     dependencies = [
@@ -108,21 +112,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07dpsm1hnkb4bw5lmdch2x3msdfyafxi81jfqg12s7qfvc52xni1";
+      sha256 = "1ymni26r7q5drqayq80qq04nh7k8kn6ylypdsk8ysjdlr30pyl2i";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.2.2";
   };
   mustermann = {
-    dependencies = [ "ruby2_keywords" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08ma2fmxlm6i7lih4mc3har2fzsbj1pl4hhva65kljf6nfvdryl5";
+      sha256 = "163i29mdcr1h0nximk3d51a1fgp7vz3sfasn8p1rjm2d4g3p0qac";
       type = "gem";
     };
-    version = "3.0.4";
+    version = "3.1.1";
   };
   net-telnet = {
     groups = [ "default" ];
@@ -161,20 +164,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07pajhv7pqz82kcjc6017y4d0hwz5kp746cydpx1npd79r56xddr";
+      sha256 = "1c0l2jb2d75zdw7diqhh6sciwlxcwfacshp107af0cnmmff0xgyp";
       type = "gem";
     };
-    version = "6.6.1";
+    version = "7.2.1";
   };
   rack = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xmnrk076sqymilydqgyzhkma3hgqhcv8xhy7ks479l2a3vvcx2x";
+      sha256 = "1hhjy9gcp52dzij05gmidqac8g28ski5xm67prwmdqmjfcgqxmsy";
       type = "gem";
     };
-    version = "3.2.4";
+    version = "3.2.6";
   };
   rack-protection = {
     dependencies = [
@@ -200,10 +203,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sg4laz2qmllxh1c5sqlj9n1r7scdn08p3m4b0zmhjvyx9yw0v8b";
+      sha256 = "1s7zcxlmg88a6dam4aqbgk9xkpy6dkdfqmmcszkkliy3q3w38m2r";
       type = "gem";
     };
-    version = "2.1.1";
+    version = "2.1.2";
   };
   rackup = {
     dependencies = [ "rack" ];
@@ -211,20 +214,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13brkq5xkj6lcdxj3f0k7v28hgrqhqxjlhd4y2vlicy5slgijdzp";
+      sha256 = "0s48d2a0z5f0cg4npvzznf933vipi6j7gmk16yc913kpadkw4ybc";
       type = "gem";
     };
-    version = "2.2.1";
+    version = "2.3.1";
   };
   rake = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "175iisqb211n0qbfyqd8jz2g01q6xj038zjf4q0nm8k6kz88k7lc";
+      sha256 = "009p524zl0p0kfa65nii8wdmaigkmawv9pbvlcffky7islmmp0nb";
       type = "gem";
     };
-    version = "13.3.1";
+    version = "13.4.2";
   };
   rmodbus = {
     dependencies = [ "digest-crc" ];
@@ -270,28 +273,40 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0w27v04d7rnxjr3f65w1m7xyvr6ch6szjj2v5wv1wz6z5ax9pa9m";
+      sha256 = "089pvsdyf8krrhzavqm1lq4yqf79valiklnn290y1qbgf6r2wixs";
+      type = "gem";
+    };
+    version = "2.8.0";
+  };
+  uri = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ijpbj7mdrq7rhpq2kb51yykhrs2s54wfs6sm9z3icgz4y6sb7rp";
       type = "gem";
     };
-    version = "2.6.1";
+    version = "1.1.1";
   };
   waterfurnace_aurora = {
     dependencies = [
       "ccutrer-serialport"
+      "homie-mqtt"
       "mqtt-homie-homeassistant"
       "net-telnet-rfc2217"
       "puma"
       "rackup"
       "rmodbus"
       "sinatra"
+      "uri"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nrcf0vyxh81hrbf315mpmwvzcwmz1552bvyyyydkg3kyz9gm36j";
+      sha256 = "1j6zrdsqjvn7d6kngcyqh28d7jp6mkmr381d7ixkh4v5wangjgqi";
       type = "gem";
     };
-    version = "1.5.8";
+    version = "1.7.0";
   };
 }
