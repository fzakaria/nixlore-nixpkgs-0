From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] asmrepl: 1.0.3 -> 1.2.0
Date: Mon, 24 Nov 2025 14:17:13 +0000
Message-ID: <464594.patch.c2f61dddda94@nixpkgs.nixlore.dev>
In-Reply-To: <464594@nixpkgs.nixlore.dev>
References: <464594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464594/commits/c2f61dddda94cb6f6fde53e104ca375fb1d5b5ba
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmrepl/Gemfile.lock | 10 +++---
 pkgs/by-name/as/asmrepl/gemset.nix   | 52 +++++++++++++++++++++++++---
 2 files changed, 54 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/as/asmrepl/Gemfile.lock b/pkgs/by-name/as/asmrepl/Gemfile.lock
index f549336a9a59..1fcbecc5cfee 100644
--- a/pkgs/by-name/as/asmrepl/Gemfile.lock
+++ b/pkgs/by-name/as/asmrepl/Gemfile.lock
@@ -1,13 +1,15 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    asmrepl (1.0.3)
-      fisk (~> 2)
-    fisk (2.3.0)
+    asmrepl (1.2.0)
+      fisk (~> 2.3.1)
+    fisk (2.3.2)
     logger (1.7.0)
     racc (1.8.1)
-    rbs (3.9.5)
+    rbs (3.10.3)
       logger
+      tsort
+    tsort (0.2.0)
 
 PLATFORMS
   ruby
diff --git a/pkgs/by-name/as/asmrepl/gemset.nix b/pkgs/by-name/as/asmrepl/gemset.nix
index f3455e515023..277e70efd539 100644
--- a/pkgs/by-name/as/asmrepl/gemset.nix
+++ b/pkgs/by-name/as/asmrepl/gemset.nix
@@ -5,19 +5,63 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10d0zvkhk3ja48vvx28hfsqfrzfl66vdpmk3gcgb5viy174c72v6";
+      sha256 = "0qvkqn34ldlip2yz3kdckqmvniyydswcclwdcalcpdwnahg25xjw";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "1.2.0";
   };
   fisk = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mq2a7hjs9xfg514ci0xw90c33rzq1y58ywpnmhp7w767ll6wldd";
+      sha256 = "0zypl29fpqd5pqkp8j67xnq9b2dwhl8kn01fyw1kxy9l2676dlmh";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "2.3.2";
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
+  };
+  racc = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
+      type = "gem";
+    };
+    version = "1.8.1";
+  };
+  rbs = {
+    dependencies = [
+      "logger"
+      "tsort"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "19nsjb0wkb1zk274q0zy41hfzqraanar3jg6akak8q8134wpyqkh";
+      type = "gem";
+    };
+    version = "3.10.3";
+  };
+  tsort = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17q8h020dw73wjmql50lqw5ddsngg67jfw8ncjv476l5ys9sfl4n";
+      type = "gem";
+    };
+    version = "0.2.0";
   };
 }
