From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lolcat: move package to by-name, update bundler, tidy metadata
Date: Tue, 25 Nov 2025 19:26:51 +0000
Message-ID: <465032.patch.9c2c0cbe32f7@nixpkgs.nixlore.dev>
In-Reply-To: <465032@nixpkgs.nixlore.dev>
References: <465032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465032/commits/9c2c0cbe32f710198600bb5f4d388f36a040a95a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move Gemfile, Gemfile.lock, gemset.nix and default.nix -> pkgs/by-name/lo/lolcat
- Rename default.nix -> package.nix and adjust meta to use lib.* names
- Update Bundler version in Gemfile.lock from 2.5.22 to 2.7.2
- Remove old top-level all-packages entry for lolcat (now provided via by-name)

This groups the package under the by-name namespace, fixes metadata style, and
ensures the lockfile records the newer Bundler version.
---
 pkgs/by-name/lo/lolcat/Gemfile      |  2 ++
 pkgs/by-name/lo/lolcat/Gemfile.lock | 19 ++++++++++++
 pkgs/by-name/lo/lolcat/gemset.nix   | 47 +++++++++++++++++++++++++++++
 pkgs/by-name/lo/lolcat/package.nix  | 26 ++++++++++++++++
 pkgs/tools/misc/lolcat/Gemfile      |  2 --
 pkgs/tools/misc/lolcat/Gemfile.lock | 19 ------------
 pkgs/tools/misc/lolcat/default.nix  | 26 ----------------
 pkgs/tools/misc/lolcat/gemset.nix   | 47 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 9 files changed, 94 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/by-name/lo/lolcat/Gemfile
 create mode 100644 pkgs/by-name/lo/lolcat/Gemfile.lock
 create mode 100644 pkgs/by-name/lo/lolcat/gemset.nix
 create mode 100644 pkgs/by-name/lo/lolcat/package.nix
 delete mode 100644 pkgs/tools/misc/lolcat/Gemfile
 delete mode 100644 pkgs/tools/misc/lolcat/Gemfile.lock
 delete mode 100644 pkgs/tools/misc/lolcat/default.nix
 delete mode 100644 pkgs/tools/misc/lolcat/gemset.nix

diff --git a/pkgs/by-name/lo/lolcat/Gemfile b/pkgs/by-name/lo/lolcat/Gemfile
new file mode 100644
index 000000000000..ea1216e2405d
--- /dev/null
+++ b/pkgs/by-name/lo/lolcat/Gemfile
@@ -0,0 +1,2 @@
+source "https://rubygems.org"
+gem "lolcat"
diff --git a/pkgs/by-name/lo/lolcat/Gemfile.lock b/pkgs/by-name/lo/lolcat/Gemfile.lock
new file mode 100644
index 000000000000..16c1052d618f
--- /dev/null
+++ b/pkgs/by-name/lo/lolcat/Gemfile.lock
@@ -0,0 +1,19 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    lolcat (100.0.1)
+      manpages (~> 0.6.1)
+      optimist (~> 3.0.0)
+      paint (~> 2.1)
+    manpages (0.6.1)
+    optimist (3.0.1)
+    paint (2.3.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  lolcat
+
+BUNDLED WITH
+   2.7.2
diff --git a/pkgs/by-name/lo/lolcat/gemset.nix b/pkgs/by-name/lo/lolcat/gemset.nix
new file mode 100644
index 000000000000..3c54e0834cdf
--- /dev/null
+++ b/pkgs/by-name/lo/lolcat/gemset.nix
@@ -0,0 +1,47 @@
+{
+  lolcat = {
+    dependencies = [
+      "manpages"
+      "optimist"
+      "paint"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "13p8i08vdqfg2bqyjkl8jsp7gw8cf6r68i8plp9zqavlqadqlg4q";
+      type = "gem";
+    };
+    version = "100.0.1";
+  };
+  manpages = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "11p6ilnfda6af15ks3xiz2pr0hkvdvadnk1xm4ahqlf84dld3fnd";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
+  optimist = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vg2chy1cfmdj6c1gryl8zvjhhmb3plwgyh1jfnpq4fnfqv7asrk";
+      type = "gem";
+    };
+    version = "3.0.1";
+  };
+  paint = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1r9vx3wcx0x2xqlh6zqc81wcsn9qjw3xprcsv5drsq9q80z64z9j";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+}
diff --git a/pkgs/by-name/lo/lolcat/package.nix b/pkgs/by-name/lo/lolcat/package.nix
new file mode 100644
index 000000000000..5578e542faca
--- /dev/null
+++ b/pkgs/by-name/lo/lolcat/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  bundlerApp,
+  ruby_3_4,
+  bundlerUpdateScript,
+}:
+
+(bundlerApp.override { ruby = ruby_3_4; }) {
+  pname = "lolcat";
+  gemdir = ./.;
+  exes = [ "lolcat" ];
+
+  passthru.updateScript = bundlerUpdateScript "lolcat";
+
+  meta = {
+    description = "Rainbow version of cat";
+    homepage = "https://github.com/busyloop/lolcat";
+    license = lib.licenses.bsd3;
+    maintainers = [
+      lib.maintainers.StillerHarpo
+      lib.maintainers.manveru
+      lib.maintainers.nicknovitski
+    ];
+    mainProgram = "lolcat";
+  };
+}
diff --git a/pkgs/tools/misc/lolcat/Gemfile b/pkgs/tools/misc/lolcat/Gemfile
deleted file mode 100644
index ea1216e2405d..000000000000
--- a/pkgs/tools/misc/lolcat/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source "https://rubygems.org"
-gem "lolcat"
diff --git a/pkgs/tools/misc/lolcat/Gemfile.lock b/pkgs/tools/misc/lolcat/Gemfile.lock
deleted file mode 100644
index 91943e5958cd..000000000000
--- a/pkgs/tools/misc/lolcat/Gemfile.lock
+++ /dev/null
@@ -1,19 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    lolcat (100.0.1)
-      manpages (~> 0.6.1)
-      optimist (~> 3.0.0)
-      paint (~> 2.1)
-    manpages (0.6.1)
-    optimist (3.0.1)
-    paint (2.3.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  lolcat
-
-BUNDLED WITH
-   2.5.22
diff --git a/pkgs/tools/misc/lolcat/default.nix b/pkgs/tools/misc/lolcat/default.nix
deleted file mode 100644
index 3f7f79433d17..000000000000
--- a/pkgs/tools/misc/lolcat/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  ruby_3_4,
-  bundlerUpdateScript,
-}:
-
-(bundlerApp.override { ruby = ruby_3_4; }) {
-  pname = "lolcat";
-  gemdir = ./.;
-  exes = [ "lolcat" ];
-
-  passthru.updateScript = bundlerUpdateScript "lolcat";
-
-  meta = with lib; {
-    description = "Rainbow version of cat";
-    homepage = "https://github.com/busyloop/lolcat";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
-      StillerHarpo
-      manveru
-      nicknovitski
-    ];
-    mainProgram = "lolcat";
-  };
-}
diff --git a/pkgs/tools/misc/lolcat/gemset.nix b/pkgs/tools/misc/lolcat/gemset.nix
deleted file mode 100644
index 3c54e0834cdf..000000000000
--- a/pkgs/tools/misc/lolcat/gemset.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lolcat = {
-    dependencies = [
-      "manpages"
-      "optimist"
-      "paint"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "13p8i08vdqfg2bqyjkl8jsp7gw8cf6r68i8plp9zqavlqadqlg4q";
-      type = "gem";
-    };
-    version = "100.0.1";
-  };
-  manpages = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "11p6ilnfda6af15ks3xiz2pr0hkvdvadnk1xm4ahqlf84dld3fnd";
-      type = "gem";
-    };
-    version = "0.6.1";
-  };
-  optimist = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1vg2chy1cfmdj6c1gryl8zvjhhmb3plwgyh1jfnpq4fnfqv7asrk";
-      type = "gem";
-    };
-    version = "3.0.1";
-  };
-  paint = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1r9vx3wcx0x2xqlh6zqc81wcsn9qjw3xprcsv5drsq9q80z64z9j";
-      type = "gem";
-    };
-    version = "2.3.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbbb70b760a7..c0600b9a0818 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3151,8 +3151,6 @@ with pkgs;
 
   logstash-contrib = callPackage ../tools/misc/logstash/contrib.nix { };
 
-  lolcat = callPackage ../tools/misc/lolcat { };
-
   lsyncd = callPackage ../applications/networking/sync/lsyncd {
     lua = lua5_2_compat;
   };
