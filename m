From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] drake: move to by-name
Date: Sun, 20 Sep 2026 18:10:53 +0000
Message-ID: <565300.patch.254edd2706bc@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/254edd2706bc21452ebad6c9a73e37c8d50f5846
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/dr/drake/Gemfile                 |  2 ++
 pkgs/by-name/dr/drake/Gemfile.lock            | 15 ++++++++++++
 pkgs/by-name/dr/drake/gemset.nix              | 23 ++++++++++++++++++
 pkgs/by-name/dr/drake/package.nix             | 24 +++++++++++++++++++
 .../tools/build-managers/drake/Gemfile        |  2 --
 .../tools/build-managers/drake/Gemfile.lock   | 15 ------------
 .../tools/build-managers/drake/default.nix    | 24 -------------------
 .../tools/build-managers/drake/gemset.nix     | 23 ------------------
 pkgs/top-level/all-packages.nix               |  2 --
 9 files changed, 64 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/dr/drake/Gemfile
 create mode 100644 pkgs/by-name/dr/drake/Gemfile.lock
 create mode 100644 pkgs/by-name/dr/drake/gemset.nix
 create mode 100644 pkgs/by-name/dr/drake/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/drake/Gemfile
 delete mode 100644 pkgs/development/tools/build-managers/drake/Gemfile.lock
 delete mode 100644 pkgs/development/tools/build-managers/drake/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/drake/gemset.nix

diff --git a/pkgs/by-name/dr/drake/Gemfile b/pkgs/by-name/dr/drake/Gemfile
new file mode 100644
index 000000000000..ddb13a65c165
--- /dev/null
+++ b/pkgs/by-name/dr/drake/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'drake'
diff --git a/pkgs/by-name/dr/drake/Gemfile.lock b/pkgs/by-name/dr/drake/Gemfile.lock
new file mode 100644
index 000000000000..466133010e04
--- /dev/null
+++ b/pkgs/by-name/dr/drake/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    comp_tree (1.1.3)
+    drake (0.9.2.0.3.1)
+      comp_tree (>= 1.1.3)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  drake
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/dr/drake/gemset.nix b/pkgs/by-name/dr/drake/gemset.nix
new file mode 100644
index 000000000000..b31a295137bf
--- /dev/null
+++ b/pkgs/by-name/dr/drake/gemset.nix
@@ -0,0 +1,23 @@
+{
+  comp_tree = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dj9lkfxcczn67l1j12dcxswrfxxd1zgxa344zk6vqs2gwwhy9m9";
+      type = "gem";
+    };
+    version = "1.1.3";
+  };
+  drake = {
+    dependencies = [ "comp_tree" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "09gkmdshwdmdnkdxi03dv4rk1dip0wdv6dx14wscrmi0jyk86yag";
+      type = "gem";
+    };
+    version = "0.9.2.0.3.1";
+  };
+}
diff --git a/pkgs/by-name/dr/drake/package.nix b/pkgs/by-name/dr/drake/package.nix
new file mode 100644
index 000000000000..7c6b88ae334b
--- /dev/null
+++ b/pkgs/by-name/dr/drake/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "drake";
+  gemdir = ./.;
+  exes = [ "drake" ];
+
+  passthru.updateScript = bundlerUpdateScript "drake";
+
+  meta = {
+    description = "Branch of Rake supporting automatic parallelizing of tasks";
+    homepage = "http://quix.github.io/rake/";
+    maintainers = with lib.maintainers; [
+      romildo
+      nicknovitski
+    ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/build-managers/drake/Gemfile b/pkgs/development/tools/build-managers/drake/Gemfile
deleted file mode 100644
index ddb13a65c165..000000000000
--- a/pkgs/development/tools/build-managers/drake/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'drake'
diff --git a/pkgs/development/tools/build-managers/drake/Gemfile.lock b/pkgs/development/tools/build-managers/drake/Gemfile.lock
deleted file mode 100644
index 466133010e04..000000000000
--- a/pkgs/development/tools/build-managers/drake/Gemfile.lock
+++ /dev/null
@@ -1,15 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    comp_tree (1.1.3)
-    drake (0.9.2.0.3.1)
-      comp_tree (>= 1.1.3)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  drake
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/development/tools/build-managers/drake/default.nix b/pkgs/development/tools/build-managers/drake/default.nix
deleted file mode 100644
index 7c6b88ae334b..000000000000
--- a/pkgs/development/tools/build-managers/drake/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "drake";
-  gemdir = ./.;
-  exes = [ "drake" ];
-
-  passthru.updateScript = bundlerUpdateScript "drake";
-
-  meta = {
-    description = "Branch of Rake supporting automatic parallelizing of tasks";
-    homepage = "http://quix.github.io/rake/";
-    maintainers = with lib.maintainers; [
-      romildo
-      nicknovitski
-    ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/build-managers/drake/gemset.nix b/pkgs/development/tools/build-managers/drake/gemset.nix
deleted file mode 100644
index b31a295137bf..000000000000
--- a/pkgs/development/tools/build-managers/drake/gemset.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  comp_tree = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0dj9lkfxcczn67l1j12dcxswrfxxd1zgxa344zk6vqs2gwwhy9m9";
-      type = "gem";
-    };
-    version = "1.1.3";
-  };
-  drake = {
-    dependencies = [ "comp_tree" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "09gkmdshwdmdnkdxi03dv4rk1dip0wdv6dx14wscrmi0jyk86yag";
-      type = "gem";
-    };
-    version = "0.9.2.0.3.1";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d93e2e85bb1..959f81ccb267 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5042,8 +5042,6 @@ with pkgs;
 
   doxygen_gui = lowPrio (doxygen.override { withGui = true; });
 
-  drake = callPackage ../development/tools/build-managers/drake { };
-
   # NOTE: Override and set useIcon = false to use Awk instead of Icon.
   fffuu = haskell.lib.compose.justStaticExecutables (
     haskellPackages.callPackage ../tools/misc/fffuu { }
