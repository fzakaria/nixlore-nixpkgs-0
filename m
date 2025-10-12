From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scss-lint: move to pkgs/by-name, update ffi
Date: Sun, 12 Oct 2025 15:12:34 +0000
Message-ID: <451370.patch.4c47be359015@nixpkgs.nixlore.dev>
In-Reply-To: <451370@nixpkgs.nixlore.dev>
References: <451370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451370/commits/4c47be359015b5a4e2de097508fe37c65345574b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Relocated from pkgs/development/tools/scss-lint to pkgs/by-name/sc/scss-lint
  following the by-name directory convention.
- Updated ffi from 1.17.1 → 1.17.2 with corresponding sha256 refresh.
- Regenerated gemset.nix to include explicit groups/platforms for sass-listen.
- Replaced old Gemfile.lock (with multiple platform entries) with a new
  normalized lockfile (bundler 2.7.1).
- Removed top-level alias from all-packages.nix.

This keeps scss-lint reproducible under current RubyGems and aligns it with
the by-name package layout.
---
 pkgs/by-name/sc/scss-lint/Gemfile             |  2 +
 pkgs/by-name/sc/scss-lint/Gemfile.lock        | 23 +++++++
 pkgs/by-name/sc/scss-lint/gemset.nix          | 69 +++++++++++++++++++
 pkgs/by-name/sc/scss-lint/package.nix         | 24 +++++++
 pkgs/development/tools/scss-lint/Gemfile      |  2 -
 pkgs/development/tools/scss-lint/Gemfile.lock | 43 ------------
 pkgs/development/tools/scss-lint/default.nix  | 24 -------
 pkgs/development/tools/scss-lint/gemset.nix   | 67 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 118 insertions(+), 138 deletions(-)
 create mode 100644 pkgs/by-name/sc/scss-lint/Gemfile
 create mode 100644 pkgs/by-name/sc/scss-lint/Gemfile.lock
 create mode 100644 pkgs/by-name/sc/scss-lint/gemset.nix
 create mode 100644 pkgs/by-name/sc/scss-lint/package.nix
 delete mode 100644 pkgs/development/tools/scss-lint/Gemfile
 delete mode 100644 pkgs/development/tools/scss-lint/Gemfile.lock
 delete mode 100644 pkgs/development/tools/scss-lint/default.nix
 delete mode 100644 pkgs/development/tools/scss-lint/gemset.nix

diff --git a/pkgs/by-name/sc/scss-lint/Gemfile b/pkgs/by-name/sc/scss-lint/Gemfile
new file mode 100644
index 000000000000..05eac2332f5b
--- /dev/null
+++ b/pkgs/by-name/sc/scss-lint/Gemfile
@@ -0,0 +1,2 @@
+source "https://rubygems.org"
+gem "scss_lint"
diff --git a/pkgs/by-name/sc/scss-lint/Gemfile.lock b/pkgs/by-name/sc/scss-lint/Gemfile.lock
new file mode 100644
index 000000000000..8f6ebd379216
--- /dev/null
+++ b/pkgs/by-name/sc/scss-lint/Gemfile.lock
@@ -0,0 +1,23 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    ffi (1.17.2)
+    rb-fsevent (0.11.2)
+    rb-inotify (0.11.1)
+      ffi (~> 1.0)
+    sass (3.7.4)
+      sass-listen (~> 4.0.0)
+    sass-listen (4.0.0)
+      rb-fsevent (~> 0.9, >= 0.9.4)
+      rb-inotify (~> 0.9, >= 0.9.7)
+    scss_lint (0.60.0)
+      sass (~> 3.5, >= 3.5.5)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  scss_lint
+
+BUNDLED WITH
+   2.7.1
diff --git a/pkgs/by-name/sc/scss-lint/gemset.nix b/pkgs/by-name/sc/scss-lint/gemset.nix
new file mode 100644
index 000000000000..7300ead8b4b2
--- /dev/null
+++ b/pkgs/by-name/sc/scss-lint/gemset.nix
@@ -0,0 +1,69 @@
+{
+  ffi = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "19kdyjg3kv7x0ad4xsd4swy5izsbb1vl1rpb6qqcqisr5s23awi9";
+      type = "gem";
+    };
+    version = "1.17.2";
+  };
+  rb-fsevent = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zmf31rnpm8553lqwibvv3kkx0v7majm1f341xbxc0bk5sbhp423";
+      type = "gem";
+    };
+    version = "0.11.2";
+  };
+  rb-inotify = {
+    dependencies = [ "ffi" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0vmy8xgahixcz6hzwy4zdcyn2y6d6ri8dqv5xccgzc1r292019x0";
+      type = "gem";
+    };
+    version = "0.11.1";
+  };
+  sass = {
+    dependencies = [ "sass-listen" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0p95lhs0jza5l7hqci1isflxakz83xkj97lkvxl919is0lwhv2w0";
+      type = "gem";
+    };
+    version = "3.7.4";
+  };
+  sass-listen = {
+    dependencies = [
+      "rb-fsevent"
+      "rb-inotify"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0xw3q46cmahkgyldid5hwyiwacp590zj2vmswlll68ryvmvcp7df";
+      type = "gem";
+    };
+    version = "4.0.0";
+  };
+  scss_lint = {
+    dependencies = [ "sass" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0nrpgwvpmyxzlw0c580kd4dhfqp5185ckdc32nw83kfxrphx1lma";
+      type = "gem";
+    };
+    version = "0.60.0";
+  };
+}
diff --git a/pkgs/by-name/sc/scss-lint/package.nix b/pkgs/by-name/sc/scss-lint/package.nix
new file mode 100644
index 000000000000..4d5cbab9945f
--- /dev/null
+++ b/pkgs/by-name/sc/scss-lint/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "scss_lint";
+  gemdir = ./.;
+  exes = [ "scss-lint" ];
+
+  passthru.updateScript = bundlerUpdateScript "scss-lint";
+
+  meta = with lib; {
+    description = "Tool to help keep your SCSS files clean and readable";
+    homepage = "https://github.com/brigade/scss-lint";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      lovek323
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/scss-lint/Gemfile b/pkgs/development/tools/scss-lint/Gemfile
deleted file mode 100644
index 05eac2332f5b..000000000000
--- a/pkgs/development/tools/scss-lint/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source "https://rubygems.org"
-gem "scss_lint"
diff --git a/pkgs/development/tools/scss-lint/Gemfile.lock b/pkgs/development/tools/scss-lint/Gemfile.lock
deleted file mode 100644
index 8b0672a440da..000000000000
--- a/pkgs/development/tools/scss-lint/Gemfile.lock
+++ /dev/null
@@ -1,43 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    ffi (1.17.1)
-    ffi (1.17.1-aarch64-linux-gnu)
-    ffi (1.17.1-aarch64-linux-musl)
-    ffi (1.17.1-arm-linux-gnu)
-    ffi (1.17.1-arm-linux-musl)
-    ffi (1.17.1-arm64-darwin)
-    ffi (1.17.1-x86-linux-gnu)
-    ffi (1.17.1-x86-linux-musl)
-    ffi (1.17.1-x86_64-darwin)
-    ffi (1.17.1-x86_64-linux-gnu)
-    ffi (1.17.1-x86_64-linux-musl)
-    rb-fsevent (0.11.2)
-    rb-inotify (0.11.1)
-      ffi (~> 1.0)
-    sass (3.7.4)
-      sass-listen (~> 4.0.0)
-    sass-listen (4.0.0)
-      rb-fsevent (~> 0.9, >= 0.9.4)
-      rb-inotify (~> 0.9, >= 0.9.7)
-    scss_lint (0.60.0)
-      sass (~> 3.5, >= 3.5.5)
-
-PLATFORMS
-  aarch64-linux-gnu
-  aarch64-linux-musl
-  arm-linux-gnu
-  arm-linux-musl
-  arm64-darwin
-  ruby
-  x86-linux-gnu
-  x86-linux-musl
-  x86_64-darwin
-  x86_64-linux-gnu
-  x86_64-linux-musl
-
-DEPENDENCIES
-  scss_lint
-
-BUNDLED WITH
-   2.6.2
diff --git a/pkgs/development/tools/scss-lint/default.nix b/pkgs/development/tools/scss-lint/default.nix
deleted file mode 100644
index 4d5cbab9945f..000000000000
--- a/pkgs/development/tools/scss-lint/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "scss_lint";
-  gemdir = ./.;
-  exes = [ "scss-lint" ];
-
-  passthru.updateScript = bundlerUpdateScript "scss-lint";
-
-  meta = with lib; {
-    description = "Tool to help keep your SCSS files clean and readable";
-    homepage = "https://github.com/brigade/scss-lint";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      lovek323
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/scss-lint/gemset.nix b/pkgs/development/tools/scss-lint/gemset.nix
deleted file mode 100644
index cc20d03b442d..000000000000
--- a/pkgs/development/tools/scss-lint/gemset.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  ffi = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0fgwn1grxf4zxmyqmb9i4z2hr111585n9jnk17y6y7hhs7dv1xi6";
-      type = "gem";
-    };
-    version = "1.17.1";
-  };
-  rb-fsevent = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1zmf31rnpm8553lqwibvv3kkx0v7majm1f341xbxc0bk5sbhp423";
-      type = "gem";
-    };
-    version = "0.11.2";
-  };
-  rb-inotify = {
-    dependencies = [ "ffi" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0vmy8xgahixcz6hzwy4zdcyn2y6d6ri8dqv5xccgzc1r292019x0";
-      type = "gem";
-    };
-    version = "0.11.1";
-  };
-  sass = {
-    dependencies = [ "sass-listen" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0p95lhs0jza5l7hqci1isflxakz83xkj97lkvxl919is0lwhv2w0";
-      type = "gem";
-    };
-    version = "3.7.4";
-  };
-  sass-listen = {
-    dependencies = [
-      "rb-fsevent"
-      "rb-inotify"
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0xw3q46cmahkgyldid5hwyiwacp590zj2vmswlll68ryvmvcp7df";
-      type = "gem";
-    };
-    version = "4.0.0";
-  };
-  scss_lint = {
-    dependencies = [ "sass" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0nrpgwvpmyxzlw0c580kd4dhfqp5185ckdc32nw83kfxrphx1lma";
-      type = "gem";
-    };
-    version = "0.60.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea57e436c6df..d0113c0adf5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6870,8 +6870,6 @@ with pkgs;
   sbt-with-scala-native = callPackage ../development/tools/build-managers/sbt/scala-native.nix { };
   simpleBuildTool = sbt;
 
-  scss-lint = callPackage ../development/tools/scss-lint { };
-
   shake =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
     (
