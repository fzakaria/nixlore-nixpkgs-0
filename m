From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cucumber: 10.2.0 -> 12.0.1
Date: Thu, 29 Oct 2026 07:22:01 +0000
Message-ID: <580412.patch.ef96db776a9d@nixpkgs.nixlore.dev>
In-Reply-To: <580412@nixpkgs.nixlore.dev>
References: <580412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580412/commits/ef96db776a9d605883dd92e55f493583d65dc114
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cucumber/cucumber-ruby/compare/v10.2.0...v12.0.1

Changelog: https://github.com/cucumber/cucumber-ruby/blob/main/CHANGELOG.md
---
 pkgs/by-name/cu/cucumber/Gemfile      |  2 +-
 pkgs/by-name/cu/cucumber/Gemfile.lock | 55 ++++++++++++-----------
 pkgs/by-name/cu/cucumber/gemset.nix   | 64 ++++++++++++++++-----------
 3 files changed, 68 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/cu/cucumber/Gemfile b/pkgs/by-name/cu/cucumber/Gemfile
index b1568843a135..f738129eca4f 100644
--- a/pkgs/by-name/cu/cucumber/Gemfile
+++ b/pkgs/by-name/cu/cucumber/Gemfile
@@ -1,2 +1,2 @@
 source 'https://rubygems.org'
-gem 'cucumber', '10.2.0'
+gem 'cucumber'
diff --git a/pkgs/by-name/cu/cucumber/Gemfile.lock b/pkgs/by-name/cu/cucumber/Gemfile.lock
index 145b1e24596e..617cc0f7d85e 100644
--- a/pkgs/by-name/cu/cucumber/Gemfile.lock
+++ b/pkgs/by-name/cu/cucumber/Gemfile.lock
@@ -2,40 +2,43 @@ GEM
   remote: https://rubygems.org/
   specs:
     base64 (0.3.0)
-    bigdecimal (4.0.1)
+    bigdecimal (4.1.3)
     builder (3.3.0)
-    cucumber (10.2.0)
+    cucumber (12.0.1)
       base64 (~> 0.2)
       builder (~> 3.2)
-      cucumber-ci-environment (> 9, < 12)
-      cucumber-core (> 15, < 17)
-      cucumber-cucumber-expressions (> 17, < 20)
-      cucumber-html-formatter (> 21, < 23)
-      diff-lcs (~> 1.5)
+      cucumber-ci-environment (> 9, < 14)
+      cucumber-core (>= 20, < 21)
+      cucumber-cucumber-expressions (> 17, < 21)
+      cucumber-html-formatter (> 21, < 25)
+      cucumber-query (~> 16.1)
+      diff-lcs (>= 1.5, < 3.0)
       logger (~> 1.6)
       mini_mime (~> 1.1)
-      multi_test (~> 1.1)
-      sys-uname (~> 1.3)
-    cucumber-ci-environment (11.0.0)
-    cucumber-core (16.2.0)
-      cucumber-gherkin (> 36, < 40)
-      cucumber-messages (> 31, < 33)
-      cucumber-tag-expressions (> 6, < 9)
-    cucumber-cucumber-expressions (19.0.0)
+      multi_test (> 1, < 4)
+      sys-uname (~> 1.5)
+    cucumber-ci-environment (13.0.0)
+    cucumber-core (20.0.0)
+      cucumber-gherkin (> 36, < 43)
+      cucumber-messages (> 31, < 35)
+      cucumber-tag-expressions (> 6, < 12)
+    cucumber-cucumber-expressions (20.1.0)
       bigdecimal
-    cucumber-gherkin (39.0.0)
-      cucumber-messages (>= 31, < 33)
-    cucumber-html-formatter (22.3.0)
-      cucumber-messages (> 23, < 33)
-    cucumber-messages (32.2.0)
-    cucumber-tag-expressions (8.1.0)
-    diff-lcs (1.6.2)
-    ffi (1.17.3)
+    cucumber-gherkin (42.0.1)
+      cucumber-messages (>= 34, < 35)
+    cucumber-html-formatter (24.2.0)
+      cucumber-messages (> 23, < 35)
+    cucumber-messages (34.2.1)
+    cucumber-query (16.1.1)
+      cucumber-messages (>= 34.1, < 36)
+    cucumber-tag-expressions (11.0.1)
+    diff-lcs (2.0.0)
+    ffi (1.17.4)
     logger (1.7.0)
     memoist3 (1.0.0)
     mini_mime (1.1.5)
-    multi_test (1.1.0)
-    sys-uname (1.5.0)
+    multi_test (2.0.0)
+    sys-uname (1.5.1)
       ffi (~> 1.1)
       memoist3 (~> 1.0.0)
 
@@ -43,7 +46,7 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
-  cucumber (= 10.2.0)
+  cucumber
 
 BUNDLED WITH
    2.7.2
diff --git a/pkgs/by-name/cu/cucumber/gemset.nix b/pkgs/by-name/cu/cucumber/gemset.nix
index f23fd3246e00..1dab8cb473ba 100644
--- a/pkgs/by-name/cu/cucumber/gemset.nix
+++ b/pkgs/by-name/cu/cucumber/gemset.nix
@@ -14,10 +14,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19y406nx17arzsbc515mjmr6k5p59afprspa1k423yd9cp8d61wb";
+      sha256 = "0rng45p4vc3f6nac44cnylwch7rj4zsff3icdz6c7garwpjy3sv1";
       type = "gem";
     };
-    version = "4.0.1";
+    version = "4.1.3";
   };
   builder = {
     groups = [ "default" ];
@@ -37,6 +37,7 @@
       "cucumber-core"
       "cucumber-cucumber-expressions"
       "cucumber-html-formatter"
+      "cucumber-query"
       "diff-lcs"
       "logger"
       "mini_mime"
@@ -47,20 +48,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0n41b80fg8bz49m9rhms1g1zai2wl4m3z1841yv5h27lxhqvvvgx";
+      sha256 = "132clc7in3x4mvhcivawvabzwc8n7jzgbch6sz6rf318cc3xm8i1";
       type = "gem";
     };
-    version = "10.2.0";
+    version = "12.0.1";
   };
   cucumber-ci-environment = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qnif57qqcvaz361jkbg43pnzn80jac0ys7gklymn08b3ng9mxqd";
+      sha256 = "1yv4qbc7gj5qw2z5xm2b38a7fsh1js6wjl1wnhj23xq77sa11hgi";
       type = "gem";
     };
-    version = "11.0.0";
+    version = "13.0.0";
   };
   cucumber-core = {
     dependencies = [
@@ -72,10 +73,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02wprwvf2f3ffzvbrzv8clxvm11p6s7gcjd3wpwfwbzlbjlmhasr";
+      sha256 = "14p2v8ld130kr4iakiz10rzdp10566v9yrsr5ls12lwf4rglq0qm";
       type = "gem";
     };
-    version = "16.2.0";
+    version = "20.0.0";
   };
   cucumber-cucumber-expressions = {
     dependencies = [ "bigdecimal" ];
@@ -83,10 +84,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fnrr6hzcgg5ayfmf26f3vvm8c1418x9jiibsjzcjakk0kr8y81k";
+      sha256 = "1m0mxc2rg80p6f1df4qsb97q2i0gmx8h97apj899khx11f4bbi3c";
       type = "gem";
     };
-    version = "19.0.0";
+    version = "20.1.0";
   };
   cucumber-gherkin = {
     dependencies = [ "cucumber-messages" ];
@@ -94,10 +95,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0m9yb7icwn4s1clah4x495qjwaya50050fzfbhy1rx0hx63ivxa6";
+      sha256 = "0bsyb7s8bzllnjfiix2n49l0hhb4icp3y3l6dqddj3vpjqczlzj2";
       type = "gem";
     };
-    version = "39.0.0";
+    version = "42.0.1";
   };
   cucumber-html-formatter = {
     dependencies = [ "cucumber-messages" ];
@@ -105,50 +106,61 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a873ll5305g8gbp4sbf4006pn4bck6c491qbwxdgnw8ap88wxpr";
+      sha256 = "1q6cr4a694h3sz02lf4l604dfrj09ypxznmhl3z9p7s51rrm1p3f";
       type = "gem";
     };
-    version = "22.3.0";
+    version = "24.2.0";
   };
   cucumber-messages = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06kk01xnpgkiw1jnpdw9azrxmyry4fqji2k7pw3rvpgprin0bi22";
+      sha256 = "0zmzqpn9ccshs57q8vd86ax1hcdz7xyrh25hiadr6dx2xbgibrqx";
       type = "gem";
     };
-    version = "32.2.0";
+    version = "34.2.1";
+  };
+  cucumber-query = {
+    dependencies = [ "cucumber-messages" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0kqknxjhbvvkdw5a3w8sk630daxbg4wgp6f6d8222bc9gkh5xxwn";
+      type = "gem";
+    };
+    version = "16.1.1";
   };
   cucumber-tag-expressions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "089fynlhyzcjng7x8ffda1gafdi1yfv2k4y9m7r5p3jgcnvc9n4v";
+      sha256 = "1igarcyv77fyrlvqhv1a6bbwx8hvs6fmm5v9ahgxw4xndcf2mmpa";
       type = "gem";
     };
-    version = "8.1.0";
+    version = "11.0.1";
   };
   diff-lcs = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qlrj2qyysc9avzlr4zs1py3x684hqm61n4czrsk1pyllz5x5q4s";
+      sha256 = "1mb3nfmnv5gyaxcw10fzdr4jrvx198bq38akiw7vai99xi95v2kh";
       type = "gem";
     };
-    version = "1.6.2";
+    version = "2.0.0";
   };
   ffi = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k1xaqw2jk13q3ss7cnyvkp8fzp75dk4kazysrxgfd1rpgvkk7qf";
+      sha256 = "1kqasqvy8d7r09ri4n6bkdwbk63j7afd9ilsw34nzlgh0qp69ldw";
       type = "gem";
     };
-    version = "1.17.3";
+    version = "1.17.4";
   };
   logger = {
     groups = [ "default" ];
@@ -185,10 +197,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "042d6a1416h3di57z107ygmjdgacrpyswi73ryz75yv3v36m1rg9";
+      sha256 = "1rwll1y88q5c08zj3rq61wc4xkylzg364p7fn2z5xxmnldrbzqaz";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "2.0.0";
   };
   sys-uname = {
     dependencies = [
@@ -199,9 +211,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lrh3h15s3mpf0sa5cf7jwwr9wjlkjaf9qim8519cdsqpihnja0m";
+      sha256 = "0yvd71lzd2k46940k9l3l3yyjyxc4j1w6nmyrcjkqfdhj5j7wkbq";
       type = "gem";
     };
-    version = "1.5.0";
+    version = "1.5.1";
   };
 }
