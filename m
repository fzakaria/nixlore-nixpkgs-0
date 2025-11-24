From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] asmrepl: migrate to pkgs/by-name
Date: Mon, 24 Nov 2025 14:17:11 +0000
Message-ID: <464594.patch.e9550f73a288@nixpkgs.nixlore.dev>
In-Reply-To: <464594@nixpkgs.nixlore.dev>
References: <464594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464594/commits/e9550f73a288b05ebf9987f3d821bd0a91efb9ac
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moves asmrepl from pkgs/development/interpreters/asmrepl to
pkgs/by-name/as/asmrepl following the new directory structure.
Also renames default.nix to package.nix as per by-name conventions.
---
 pkgs/by-name/as/asmrepl/Gemfile               |  3 +++
 pkgs/by-name/as/asmrepl/Gemfile.lock          | 18 +++++++++++++++
 pkgs/by-name/as/asmrepl/gemset.nix            | 23 +++++++++++++++++++
 pkgs/by-name/as/asmrepl/package.nix           | 21 +++++++++++++++++
 pkgs/development/interpreters/asmrepl/Gemfile |  3 ---
 .../interpreters/asmrepl/Gemfile.lock         | 18 ---------------
 .../interpreters/asmrepl/default.nix          | 21 -----------------
 .../interpreters/asmrepl/gemset.nix           | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 9 files changed, 65 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/as/asmrepl/Gemfile
 create mode 100644 pkgs/by-name/as/asmrepl/Gemfile.lock
 create mode 100644 pkgs/by-name/as/asmrepl/gemset.nix
 create mode 100644 pkgs/by-name/as/asmrepl/package.nix
 delete mode 100644 pkgs/development/interpreters/asmrepl/Gemfile
 delete mode 100644 pkgs/development/interpreters/asmrepl/Gemfile.lock
 delete mode 100644 pkgs/development/interpreters/asmrepl/default.nix
 delete mode 100644 pkgs/development/interpreters/asmrepl/gemset.nix

diff --git a/pkgs/by-name/as/asmrepl/Gemfile b/pkgs/by-name/as/asmrepl/Gemfile
new file mode 100644
index 000000000000..0b617ffb90b2
--- /dev/null
+++ b/pkgs/by-name/as/asmrepl/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org' do
+  gem 'asmrepl'
+end
diff --git a/pkgs/by-name/as/asmrepl/Gemfile.lock b/pkgs/by-name/as/asmrepl/Gemfile.lock
new file mode 100644
index 000000000000..f845e91b6c90
--- /dev/null
+++ b/pkgs/by-name/as/asmrepl/Gemfile.lock
@@ -0,0 +1,18 @@
+GEM
+  specs:
+
+GEM
+  remote: https://rubygems.org/
+  specs:
+    asmrepl (1.0.3)
+      fisk (~> 2)
+    fisk (2.3.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  asmrepl!
+
+BUNDLED WITH
+   2.2.24
diff --git a/pkgs/by-name/as/asmrepl/gemset.nix b/pkgs/by-name/as/asmrepl/gemset.nix
new file mode 100644
index 000000000000..f3455e515023
--- /dev/null
+++ b/pkgs/by-name/as/asmrepl/gemset.nix
@@ -0,0 +1,23 @@
+{
+  asmrepl = {
+    dependencies = [ "fisk" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "10d0zvkhk3ja48vvx28hfsqfrzfl66vdpmk3gcgb5viy174c72v6";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  fisk = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1mq2a7hjs9xfg514ci0xw90c33rzq1y58ywpnmhp7w767ll6wldd";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+}
diff --git a/pkgs/by-name/as/asmrepl/package.nix b/pkgs/by-name/as/asmrepl/package.nix
new file mode 100644
index 000000000000..68e529641082
--- /dev/null
+++ b/pkgs/by-name/as/asmrepl/package.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "asmrepl";
+  gemdir = ./.;
+  exes = [ "asmrepl" ];
+
+  passthru.updateScript = bundlerUpdateScript "asmrepl";
+
+  meta = {
+    description = "REPL for x86-64 assembly language";
+    homepage = "https://github.com/tenderlove/asmrepl";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = lib.platforms.x86_64;
+  };
+}
diff --git a/pkgs/development/interpreters/asmrepl/Gemfile b/pkgs/development/interpreters/asmrepl/Gemfile
deleted file mode 100644
index 0b617ffb90b2..000000000000
--- a/pkgs/development/interpreters/asmrepl/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source 'https://rubygems.org' do
-  gem 'asmrepl'
-end
diff --git a/pkgs/development/interpreters/asmrepl/Gemfile.lock b/pkgs/development/interpreters/asmrepl/Gemfile.lock
deleted file mode 100644
index f845e91b6c90..000000000000
--- a/pkgs/development/interpreters/asmrepl/Gemfile.lock
+++ /dev/null
@@ -1,18 +0,0 @@
-GEM
-  specs:
-
-GEM
-  remote: https://rubygems.org/
-  specs:
-    asmrepl (1.0.3)
-      fisk (~> 2)
-    fisk (2.3.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  asmrepl!
-
-BUNDLED WITH
-   2.2.24
diff --git a/pkgs/development/interpreters/asmrepl/default.nix b/pkgs/development/interpreters/asmrepl/default.nix
deleted file mode 100644
index 68e529641082..000000000000
--- a/pkgs/development/interpreters/asmrepl/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "asmrepl";
-  gemdir = ./.;
-  exes = [ "asmrepl" ];
-
-  passthru.updateScript = bundlerUpdateScript "asmrepl";
-
-  meta = {
-    description = "REPL for x86-64 assembly language";
-    homepage = "https://github.com/tenderlove/asmrepl";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = lib.platforms.x86_64;
-  };
-}
diff --git a/pkgs/development/interpreters/asmrepl/gemset.nix b/pkgs/development/interpreters/asmrepl/gemset.nix
deleted file mode 100644
index f3455e515023..000000000000
--- a/pkgs/development/interpreters/asmrepl/gemset.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  asmrepl = {
-    dependencies = [ "fisk" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "10d0zvkhk3ja48vvx28hfsqfrzfl66vdpmk3gcgb5viy174c72v6";
-      type = "gem";
-    };
-    version = "1.0.3";
-  };
-  fisk = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1mq2a7hjs9xfg514ci0xw90c33rzq1y58ywpnmhp7w767ll6wldd";
-      type = "gem";
-    };
-    version = "2.3.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a786b2e13f0..038fe38695fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1542,8 +1542,6 @@ with pkgs;
 
   apprise = with python3Packages; toPythonApplication apprise;
 
-  asmrepl = callPackage ../development/interpreters/asmrepl { };
-
   avahi-compat = callPackage ../by-name/av/avahi/package.nix {
     withLibdnssdCompat = true;
   };
