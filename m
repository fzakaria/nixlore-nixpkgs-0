From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayback_machine_downloader: 2.3.1 -> 2.4.6, use StrawberryMaster fork
Date: Mon, 16 Mar 2026 04:18:35 +0000
Message-ID: <500293.patch.b4a1a6655ada@nixpkgs.nixlore.dev>
In-Reply-To: <500293@nixpkgs.nixlore.dev>
References: <500293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500293/commits/b4a1a6655ada12c8547f831a4ec4e2bab656ce71
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old maintainer has not published in over 4 years.
https://github.com/hartator/wayback-machine-downloader

The new fork is regularly maintained and has community support.
https://github.com/StrawberryMaster/wayback-machine-downloader
---
 .../wa/wayback_machine_downloader/Gemfile       |  2 +-
 .../wa/wayback_machine_downloader/Gemfile.lock  | 13 ++++++++++---
 .../wa/wayback_machine_downloader/gemset.nix    | 17 ++++++++++++++---
 .../wa/wayback_machine_downloader/package.nix   |  6 +++---
 4 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/wayback_machine_downloader/Gemfile b/pkgs/by-name/wa/wayback_machine_downloader/Gemfile
index 3625511551d3..3d4137d25091 100644
--- a/pkgs/by-name/wa/wayback_machine_downloader/Gemfile
+++ b/pkgs/by-name/wa/wayback_machine_downloader/Gemfile
@@ -1,4 +1,4 @@
 # frozen_string_literal: true
 
 source 'https://rubygems.org'
-gem 'wayback_machine_downloader'
+gem 'wayback_machine_downloader_straw'
diff --git a/pkgs/by-name/wa/wayback_machine_downloader/Gemfile.lock b/pkgs/by-name/wa/wayback_machine_downloader/Gemfile.lock
index 1c18eefd11bd..0bdf82bb9d26 100644
--- a/pkgs/by-name/wa/wayback_machine_downloader/Gemfile.lock
+++ b/pkgs/by-name/wa/wayback_machine_downloader/Gemfile.lock
@@ -1,13 +1,20 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    wayback_machine_downloader (2.3.1)
+    concurrent-ruby (1.3.6)
+    wayback_machine_downloader_straw (2.4.6)
+      concurrent-ruby (~> 1.3, >= 1.3.4)
 
 PLATFORMS
   ruby
+  x86_64-linux
 
 DEPENDENCIES
-  wayback_machine_downloader
+  wayback_machine_downloader_straw
+
+CHECKSUMS
+  concurrent-ruby (1.3.6) sha256=6b56837e1e7e5292f9864f34b69c5a2cbc75c0cf5338f1ce9903d10fa762d5ab
+  wayback_machine_downloader_straw (2.4.6) sha256=99fe45c4f702dc658a2f2f310171627730636c179160630cc5620a39dd8d004c
 
 BUNDLED WITH
-   2.6.9
+  4.0.3
diff --git a/pkgs/by-name/wa/wayback_machine_downloader/gemset.nix b/pkgs/by-name/wa/wayback_machine_downloader/gemset.nix
index 2fab9ad3a71f..35c12df88ad1 100644
--- a/pkgs/by-name/wa/wayback_machine_downloader/gemset.nix
+++ b/pkgs/by-name/wa/wayback_machine_downloader/gemset.nix
@@ -1,12 +1,23 @@
 {
-  wayback_machine_downloader = {
+  concurrent-ruby = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "170426sashqc2k2angg8d0bhs7spi1x1isv6cyk2hif0l6xxm3cm";
+      sha256 = "a1aDfh5+UpL5hk80tpxaLLx1wM9TOPHOmQPRD6di1as=";
       type = "gem";
     };
-    version = "2.3.1";
+    version = "1.3.6";
+  };
+  wayback_machine_downloader_straw = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "mf5FxPcC3GWKLy8xAXFidzBjbBeRYGMMxWIKOd2NAEw=";
+      type = "gem";
+    };
+    version = "2.4.6";
   };
 }
diff --git a/pkgs/by-name/wa/wayback_machine_downloader/package.nix b/pkgs/by-name/wa/wayback_machine_downloader/package.nix
index c1b54b83c8d9..8c60bfea6e16 100644
--- a/pkgs/by-name/wa/wayback_machine_downloader/package.nix
+++ b/pkgs/by-name/wa/wayback_machine_downloader/package.nix
@@ -4,15 +4,15 @@
   bundlerUpdateScript,
 }:
 bundlerApp {
-  pname = "wayback_machine_downloader";
+  pname = "wayback_machine_downloader_straw";
   exes = [ "wayback_machine_downloader" ];
   gemdir = ./.;
 
-  passthru.updateScript = bundlerUpdateScript "wayback_machine_downloader";
+  passthru.updateScript = bundlerUpdateScript "wayback_machine_downloader_straw";
 
   meta = {
     description = "Download websites from the Internet Archive Wayback Machine";
-    homepage = "https://github.com/hartator/wayback-machine-downloader";
+    homepage = "https://github.com/StrawberryMaster/wayback-machine-downloader";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     mainProgram = "wayback_machine_downloader";
