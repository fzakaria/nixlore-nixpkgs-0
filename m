From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] tree-from-tags: unpin Ruby 3.1
Date: Sun, 12 Oct 2025 16:10:23 +0000
Message-ID: <451385.patch.18a158ca2760@nixpkgs.nixlore.dev>
In-Reply-To: <451385@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385/commits/18a158ca2760d845e348b06136ecc2a2798815b4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-from-tags/Gemfile.lock | 13 -------------
 pkgs/by-name/tr/tree-from-tags/gemset.nix   |  6 ++++--
 pkgs/top-level/all-packages.nix             |  4 ----
 3 files changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/tr/tree-from-tags/Gemfile.lock b/pkgs/by-name/tr/tree-from-tags/Gemfile.lock
index 0ae90c1aebbe..e69de29bb2d1 100644
--- a/pkgs/by-name/tr/tree-from-tags/Gemfile.lock
+++ b/pkgs/by-name/tr/tree-from-tags/Gemfile.lock
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    taglib-ruby (0.7.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  taglib-ruby
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/by-name/tr/tree-from-tags/gemset.nix b/pkgs/by-name/tr/tree-from-tags/gemset.nix
index 67fd0af05823..092bcece7fbb 100644
--- a/pkgs/by-name/tr/tree-from-tags/gemset.nix
+++ b/pkgs/by-name/tr/tree-from-tags/gemset.nix
@@ -1,10 +1,12 @@
 {
   taglib-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r8g7zdncc6243d000jn0grc1n70rn9mx16vggy3q7c4wgsa37xi";
+      sha256 = "1bmirkz9lfhbykj3x48z1gv0jl1bfz60yscpl0hmjxrdmcihzfai";
       type = "gem";
     };
-    version = "0.7.1";
+    version = "2.0.0";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea57e436c6df..e15fcd45ccc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14891,10 +14891,6 @@ with pkgs;
     libcpr = libcpr_1_10_5;
   };
 
-  tree-from-tags = callPackage ../by-name/tr/tree-from-tags/package.nix {
-    ruby = ruby_3_1;
-  };
-
   biblioteca = callPackage ../by-name/bi/biblioteca/package.nix {
     webkitgtk = webkitgtk_6_0;
   };
