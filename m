From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compass: move to by-name
Date: Sat, 06 Jun 2026 18:58:50 +0000
Message-ID: <528901.patch.2211d6e2760d@nixpkgs.nixlore.dev>
In-Reply-To: <528901@nixpkgs.nixlore.dev>
References: <528901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528901/commits/2211d6e2760d90a306a72800aa4ce49cc97027aa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b715ee0a03fc259494d9570141a4e830947db5e)
---
 pkgs/by-name/co/compass/Gemfile             |   2 +
 pkgs/by-name/co/compass/Gemfile.lock        |  31 ++++++
 pkgs/by-name/co/compass/gemset.nix          | 106 ++++++++++++++++++++
 pkgs/by-name/co/compass/package.nix         |  26 +++++
 pkgs/development/tools/compass/Gemfile      |   2 -
 pkgs/development/tools/compass/Gemfile.lock |  31 ------
 pkgs/development/tools/compass/default.nix  |  26 -----
 pkgs/development/tools/compass/gemset.nix   | 106 --------------------
 pkgs/top-level/all-packages.nix             |   2 -
 9 files changed, 165 insertions(+), 167 deletions(-)
 create mode 100644 pkgs/by-name/co/compass/Gemfile
 create mode 100644 pkgs/by-name/co/compass/Gemfile.lock
 create mode 100644 pkgs/by-name/co/compass/gemset.nix
 create mode 100644 pkgs/by-name/co/compass/package.nix
 delete mode 100644 pkgs/development/tools/compass/Gemfile
 delete mode 100644 pkgs/development/tools/compass/Gemfile.lock
 delete mode 100644 pkgs/development/tools/compass/default.nix
 delete mode 100644 pkgs/development/tools/compass/gemset.nix

diff --git a/pkgs/by-name/co/compass/Gemfile b/pkgs/by-name/co/compass/Gemfile
new file mode 100644
index 000000000000..de8c23e303df
--- /dev/null
+++ b/pkgs/by-name/co/compass/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'compass'
diff --git a/pkgs/by-name/co/compass/Gemfile.lock b/pkgs/by-name/co/compass/Gemfile.lock
new file mode 100644
index 000000000000..cc4969e234bb
--- /dev/null
+++ b/pkgs/by-name/co/compass/Gemfile.lock
@@ -0,0 +1,31 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    chunky_png (1.4.0)
+    compass (1.0.3)
+      chunky_png (~> 1.2)
+      compass-core (~> 1.0.2)
+      compass-import-once (~> 1.0.5)
+      rb-fsevent (>= 0.9.3)
+      rb-inotify (>= 0.9)
+      sass (>= 3.3.13, < 3.5)
+    compass-core (1.0.3)
+      multi_json (~> 1.0)
+      sass (>= 3.3.0, < 3.5)
+    compass-import-once (1.0.5)
+      sass (>= 3.2, < 3.5)
+    ffi (1.15.4)
+    multi_json (1.15.0)
+    rb-fsevent (0.11.0)
+    rb-inotify (0.10.1)
+      ffi (~> 1.0)
+    sass (3.4.25)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  compass
+
+BUNDLED WITH
+   2.4.22
diff --git a/pkgs/by-name/co/compass/gemset.nix b/pkgs/by-name/co/compass/gemset.nix
new file mode 100644
index 000000000000..51a595f3a422
--- /dev/null
+++ b/pkgs/by-name/co/compass/gemset.nix
@@ -0,0 +1,106 @@
+{
+  chunky_png = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1znw5x86hmm9vfhidwdsijz8m38pqgmv98l9ryilvky0aldv7mc9";
+      type = "gem";
+    };
+    version = "1.4.0";
+  };
+  compass = {
+    dependencies = [
+      "chunky_png"
+      "compass-core"
+      "compass-import-once"
+      "rb-fsevent"
+      "rb-inotify"
+      "sass"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0lfi83w8z75czr0pf0rmj9hda22082h3cmvczl8r1ma9agf88y2c";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  compass-core = {
+    dependencies = [
+      "multi_json"
+      "sass"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0yaspqwdmzwdcqviclbs3blq7an16pysrfzylz8q1gxmmd6bpj3a";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  compass-import-once = {
+    dependencies = [ "sass" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0bn7gwbfz7jvvdd0qdfqlx67fcb83gyvxqc7dr9fhcnks3z8z5rq";
+      type = "gem";
+    };
+    version = "1.0.5";
+  };
+  ffi = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ssxcywmb3flxsjdg13is6k01807zgzasdhj4j48dm7ac59cmksn";
+      type = "gem";
+    };
+    version = "1.15.4";
+  };
+  multi_json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0pb1g1y3dsiahavspyzkdy39j4q377009f6ix0bh1ag4nqw43l0z";
+      type = "gem";
+    };
+    version = "1.15.0";
+  };
+  rb-fsevent = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1qsx9c4jr11vr3a9s5j83avczx9qn9rjaf32gxpc2v451hvbc0is";
+      type = "gem";
+    };
+    version = "0.11.0";
+  };
+  rb-inotify = {
+    dependencies = [ "ffi" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jm76h8f8hji38z3ggf4bzi8vps6p7sagxn3ab57qc0xyga64005";
+      type = "gem";
+    };
+    version = "0.10.1";
+  };
+  sass = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0kfpcwh8dgw4lc81qglkvjl73689jy3g7196zkxm4fpskg1p5lkw";
+      type = "gem";
+    };
+    version = "3.4.25";
+  };
+}
diff --git a/pkgs/by-name/co/compass/package.nix b/pkgs/by-name/co/compass/package.nix
new file mode 100644
index 000000000000..e09f5e9f3926
--- /dev/null
+++ b/pkgs/by-name/co/compass/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  bundlerEnv,
+  bundlerUpdateScript,
+  ruby,
+}:
+
+bundlerEnv {
+  pname = "compass";
+
+  inherit ruby;
+  gemdir = ./.;
+
+  passthru.updateScript = bundlerUpdateScript "compass";
+
+  meta = {
+    description = "Stylesheet Authoring Environment that makes your website design simpler to implement and easier to maintain";
+    homepage = "https://github.com/Compass/compass";
+    license = with lib.licenses; mit;
+    maintainers = with lib.maintainers; [
+      nicknovitski
+    ];
+    mainProgram = "compass";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/compass/Gemfile b/pkgs/development/tools/compass/Gemfile
deleted file mode 100644
index de8c23e303df..000000000000
--- a/pkgs/development/tools/compass/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'compass'
diff --git a/pkgs/development/tools/compass/Gemfile.lock b/pkgs/development/tools/compass/Gemfile.lock
deleted file mode 100644
index cc4969e234bb..000000000000
--- a/pkgs/development/tools/compass/Gemfile.lock
+++ /dev/null
@@ -1,31 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    chunky_png (1.4.0)
-    compass (1.0.3)
-      chunky_png (~> 1.2)
-      compass-core (~> 1.0.2)
-      compass-import-once (~> 1.0.5)
-      rb-fsevent (>= 0.9.3)
-      rb-inotify (>= 0.9)
-      sass (>= 3.3.13, < 3.5)
-    compass-core (1.0.3)
-      multi_json (~> 1.0)
-      sass (>= 3.3.0, < 3.5)
-    compass-import-once (1.0.5)
-      sass (>= 3.2, < 3.5)
-    ffi (1.15.4)
-    multi_json (1.15.0)
-    rb-fsevent (0.11.0)
-    rb-inotify (0.10.1)
-      ffi (~> 1.0)
-    sass (3.4.25)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  compass
-
-BUNDLED WITH
-   2.4.22
diff --git a/pkgs/development/tools/compass/default.nix b/pkgs/development/tools/compass/default.nix
deleted file mode 100644
index e09f5e9f3926..000000000000
--- a/pkgs/development/tools/compass/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  bundlerEnv,
-  bundlerUpdateScript,
-  ruby,
-}:
-
-bundlerEnv {
-  pname = "compass";
-
-  inherit ruby;
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "compass";
-
-  meta = {
-    description = "Stylesheet Authoring Environment that makes your website design simpler to implement and easier to maintain";
-    homepage = "https://github.com/Compass/compass";
-    license = with lib.licenses; mit;
-    maintainers = with lib.maintainers; [
-      nicknovitski
-    ];
-    mainProgram = "compass";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/compass/gemset.nix b/pkgs/development/tools/compass/gemset.nix
deleted file mode 100644
index 51a595f3a422..000000000000
--- a/pkgs/development/tools/compass/gemset.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  chunky_png = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1znw5x86hmm9vfhidwdsijz8m38pqgmv98l9ryilvky0aldv7mc9";
-      type = "gem";
-    };
-    version = "1.4.0";
-  };
-  compass = {
-    dependencies = [
-      "chunky_png"
-      "compass-core"
-      "compass-import-once"
-      "rb-fsevent"
-      "rb-inotify"
-      "sass"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0lfi83w8z75czr0pf0rmj9hda22082h3cmvczl8r1ma9agf88y2c";
-      type = "gem";
-    };
-    version = "1.0.3";
-  };
-  compass-core = {
-    dependencies = [
-      "multi_json"
-      "sass"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0yaspqwdmzwdcqviclbs3blq7an16pysrfzylz8q1gxmmd6bpj3a";
-      type = "gem";
-    };
-    version = "1.0.3";
-  };
-  compass-import-once = {
-    dependencies = [ "sass" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0bn7gwbfz7jvvdd0qdfqlx67fcb83gyvxqc7dr9fhcnks3z8z5rq";
-      type = "gem";
-    };
-    version = "1.0.5";
-  };
-  ffi = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0ssxcywmb3flxsjdg13is6k01807zgzasdhj4j48dm7ac59cmksn";
-      type = "gem";
-    };
-    version = "1.15.4";
-  };
-  multi_json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0pb1g1y3dsiahavspyzkdy39j4q377009f6ix0bh1ag4nqw43l0z";
-      type = "gem";
-    };
-    version = "1.15.0";
-  };
-  rb-fsevent = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1qsx9c4jr11vr3a9s5j83avczx9qn9rjaf32gxpc2v451hvbc0is";
-      type = "gem";
-    };
-    version = "0.11.0";
-  };
-  rb-inotify = {
-    dependencies = [ "ffi" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jm76h8f8hji38z3ggf4bzi8vps6p7sagxn3ab57qc0xyga64005";
-      type = "gem";
-    };
-    version = "0.10.1";
-  };
-  sass = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0kfpcwh8dgw4lc81qglkvjl73689jy3g7196zkxm4fpskg1p5lkw";
-      type = "gem";
-    };
-    version = "3.4.25";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46c45b52ff7f..270051164cca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2032,8 +2032,6 @@ with pkgs;
 
   comet-gog_heroic = callPackage ../by-name/co/comet-gog/package.nix { comet-gog_kind = "heroic"; };
 
-  compass = callPackage ../development/tools/compass { };
-
   coreutils = callPackage ../tools/misc/coreutils { };
 
   # The coreutils above are built with dependencies from
