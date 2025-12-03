From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hue-cli: move to by-name
Date: Wed, 03 Dec 2025 01:20:38 +0000
Message-ID: <467338.patch.23a708b4e9cd@nixpkgs.nixlore.dev>
In-Reply-To: <467338@nixpkgs.nixlore.dev>
References: <467338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467338/commits/23a708b4e9cd3a722462eb823c3062b2205d733e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b397288f96d8abbe5cd46e8719c218fcf6b8e109)
---
 pkgs/by-name/hu/hue-cli/Gemfile            |  2 ++
 pkgs/by-name/hu/hue-cli/Gemfile.lock       | 18 +++++++++++
 pkgs/by-name/hu/hue-cli/gemset.nix         | 37 ++++++++++++++++++++++
 pkgs/by-name/hu/hue-cli/package.nix        | 25 +++++++++++++++
 pkgs/tools/networking/hue-cli/Gemfile      |  2 --
 pkgs/tools/networking/hue-cli/Gemfile.lock | 18 -----------
 pkgs/tools/networking/hue-cli/default.nix  | 25 ---------------
 pkgs/tools/networking/hue-cli/gemset.nix   | 37 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 9 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/hu/hue-cli/Gemfile
 create mode 100644 pkgs/by-name/hu/hue-cli/Gemfile.lock
 create mode 100644 pkgs/by-name/hu/hue-cli/gemset.nix
 create mode 100644 pkgs/by-name/hu/hue-cli/package.nix
 delete mode 100644 pkgs/tools/networking/hue-cli/Gemfile
 delete mode 100644 pkgs/tools/networking/hue-cli/Gemfile.lock
 delete mode 100644 pkgs/tools/networking/hue-cli/default.nix
 delete mode 100644 pkgs/tools/networking/hue-cli/gemset.nix

diff --git a/pkgs/by-name/hu/hue-cli/Gemfile b/pkgs/by-name/hu/hue-cli/Gemfile
new file mode 100644
index 000000000000..7049659d503d
--- /dev/null
+++ b/pkgs/by-name/hu/hue-cli/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'hue-cli'
diff --git a/pkgs/by-name/hu/hue-cli/Gemfile.lock b/pkgs/by-name/hu/hue-cli/Gemfile.lock
new file mode 100644
index 000000000000..0600d6b7eca6
--- /dev/null
+++ b/pkgs/by-name/hu/hue-cli/Gemfile.lock
@@ -0,0 +1,18 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    hue-cli (0.1.4)
+      hue-lib (>= 0.7.4)
+      json
+    hue-lib (0.7.4)
+      json
+    json (2.2.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  hue-cli
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/hu/hue-cli/gemset.nix b/pkgs/by-name/hu/hue-cli/gemset.nix
new file mode 100644
index 000000000000..13dfba9bf576
--- /dev/null
+++ b/pkgs/by-name/hu/hue-cli/gemset.nix
@@ -0,0 +1,37 @@
+{
+  hue-cli = {
+    dependencies = [
+      "hue-lib"
+      "json"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "10gjf59pamfy2m17fs271d9ffrg1194b1m6vxzn6p7smzry52h9z";
+      type = "gem";
+    };
+    version = "0.1.4";
+  };
+  hue-lib = {
+    dependencies = [ "json" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1pyl8g8gisdhl79gbzvnddqrsbq0lmflzg7n6yi6xrp5b5290shz";
+      type = "gem";
+    };
+    version = "0.7.4";
+  };
+  json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0sx97bm9by389rbzv8r1f43h06xcz8vwi3h5jv074gvparql7lcx";
+      type = "gem";
+    };
+    version = "2.2.0";
+  };
+}
diff --git a/pkgs/by-name/hu/hue-cli/package.nix b/pkgs/by-name/hu/hue-cli/package.nix
new file mode 100644
index 000000000000..20c24f6178d6
--- /dev/null
+++ b/pkgs/by-name/hu/hue-cli/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "hue-cli";
+  gemdir = ./.;
+  exes = [ "hue" ];
+
+  passthru.updateScript = bundlerUpdateScript "hue-cli";
+
+  meta = {
+    description = "Command line interface for controlling Philips Hue system's lights and bridge";
+    homepage = "https://github.com/birkirb/hue-cli";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      manveru
+      nicknovitski
+    ];
+    mainProgram = "hue";
+  };
+}
diff --git a/pkgs/tools/networking/hue-cli/Gemfile b/pkgs/tools/networking/hue-cli/Gemfile
deleted file mode 100644
index 7049659d503d..000000000000
--- a/pkgs/tools/networking/hue-cli/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'hue-cli'
diff --git a/pkgs/tools/networking/hue-cli/Gemfile.lock b/pkgs/tools/networking/hue-cli/Gemfile.lock
deleted file mode 100644
index 0600d6b7eca6..000000000000
--- a/pkgs/tools/networking/hue-cli/Gemfile.lock
+++ /dev/null
@@ -1,18 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    hue-cli (0.1.4)
-      hue-lib (>= 0.7.4)
-      json
-    hue-lib (0.7.4)
-      json
-    json (2.2.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  hue-cli
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/networking/hue-cli/default.nix b/pkgs/tools/networking/hue-cli/default.nix
deleted file mode 100644
index afb732a32e52..000000000000
--- a/pkgs/tools/networking/hue-cli/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "hue-cli";
-  gemdir = ./.;
-  exes = [ "hue" ];
-
-  passthru.updateScript = bundlerUpdateScript "hue-cli";
-
-  meta = with lib; {
-    description = "Command line interface for controlling Philips Hue system's lights and bridge";
-    homepage = "https://github.com/birkirb/hue-cli";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      manveru
-      nicknovitski
-    ];
-    mainProgram = "hue";
-  };
-}
diff --git a/pkgs/tools/networking/hue-cli/gemset.nix b/pkgs/tools/networking/hue-cli/gemset.nix
deleted file mode 100644
index 13dfba9bf576..000000000000
--- a/pkgs/tools/networking/hue-cli/gemset.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  hue-cli = {
-    dependencies = [
-      "hue-lib"
-      "json"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "10gjf59pamfy2m17fs271d9ffrg1194b1m6vxzn6p7smzry52h9z";
-      type = "gem";
-    };
-    version = "0.1.4";
-  };
-  hue-lib = {
-    dependencies = [ "json" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1pyl8g8gisdhl79gbzvnddqrsbq0lmflzg7n6yi6xrp5b5290shz";
-      type = "gem";
-    };
-    version = "0.7.4";
-  };
-  json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0sx97bm9by389rbzv8r1f43h06xcz8vwi3h5jv074gvparql7lcx";
-      type = "gem";
-    };
-    version = "2.2.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b08d131b6da..8cb6d91326bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12762,8 +12762,6 @@ with pkgs;
 
   hpmyroom = libsForQt5.callPackage ../applications/networking/hpmyroom { };
 
-  hue-cli = callPackage ../tools/networking/hue-cli { };
-
   hugin = callPackage ../applications/graphics/hugin {
     wxGTK = wxGTK32;
   };
