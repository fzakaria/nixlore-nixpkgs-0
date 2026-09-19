From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpm: move to by-name
Date: Sat, 19 Sep 2026 14:26:28 +0000
Message-ID: <564943.patch.5ef7870b18b2@nixpkgs.nixlore.dev>
In-Reply-To: <564943@nixpkgs.nixlore.dev>
References: <564943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564943/commits/5ef7870b18b2a5e558327dcdcc210714d86016c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 7ec682d967d947587a69706abc7f2e9900804bf1)
---
 pkgs/by-name/fp/fpm/Gemfile                   |   3 +
 pkgs/by-name/fp/fpm/Gemfile.lock              |  36 +++++
 pkgs/by-name/fp/fpm/gemset.nix                | 129 ++++++++++++++++++
 pkgs/by-name/fp/fpm/package.nix               |  24 ++++
 pkgs/tools/package-management/fpm/Gemfile     |   3 -
 .../tools/package-management/fpm/Gemfile.lock |  36 -----
 pkgs/tools/package-management/fpm/default.nix |  24 ----
 pkgs/tools/package-management/fpm/gemset.nix  | 129 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 192 insertions(+), 194 deletions(-)
 create mode 100644 pkgs/by-name/fp/fpm/Gemfile
 create mode 100644 pkgs/by-name/fp/fpm/Gemfile.lock
 create mode 100644 pkgs/by-name/fp/fpm/gemset.nix
 create mode 100644 pkgs/by-name/fp/fpm/package.nix
 delete mode 100644 pkgs/tools/package-management/fpm/Gemfile
 delete mode 100644 pkgs/tools/package-management/fpm/Gemfile.lock
 delete mode 100644 pkgs/tools/package-management/fpm/default.nix
 delete mode 100644 pkgs/tools/package-management/fpm/gemset.nix

diff --git a/pkgs/by-name/fp/fpm/Gemfile b/pkgs/by-name/fp/fpm/Gemfile
new file mode 100644
index 000000000000..17ed0a0cb2af
--- /dev/null
+++ b/pkgs/by-name/fp/fpm/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org'
+
+gem 'fpm'
diff --git a/pkgs/by-name/fp/fpm/Gemfile.lock b/pkgs/by-name/fp/fpm/Gemfile.lock
new file mode 100644
index 000000000000..ab4520e7bdd8
--- /dev/null
+++ b/pkgs/by-name/fp/fpm/Gemfile.lock
@@ -0,0 +1,36 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    arr-pm (0.0.12)
+    backports (3.25.1)
+    cabin (0.9.0)
+    clamp (1.3.2)
+    dotenv (3.1.7)
+    fpm (1.16.0)
+      arr-pm (~> 0.0.11)
+      backports (>= 2.6.2)
+      cabin (>= 0.6.0)
+      clamp (>= 1.0.0)
+      pleaserun (~> 0.0.29)
+      rexml
+      stud
+    insist (1.0.0)
+    mustache (0.99.8)
+    pleaserun (0.0.32)
+      cabin (> 0)
+      clamp
+      dotenv
+      insist
+      mustache (= 0.99.8)
+      stud
+    rexml (3.4.1)
+    stud (0.0.23)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  fpm
+
+BUNDLED WITH
+   2.6.2
diff --git a/pkgs/by-name/fp/fpm/gemset.nix b/pkgs/by-name/fp/fpm/gemset.nix
new file mode 100644
index 000000000000..877c7eafe1b5
--- /dev/null
+++ b/pkgs/by-name/fp/fpm/gemset.nix
@@ -0,0 +1,129 @@
+{
+  arr-pm = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0fddw0vwdrr7v3a0lfqbmnd664j48a9psrjd3wh3k4i3flplizzx";
+      type = "gem";
+    };
+    version = "0.0.12";
+  };
+  backports = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1n2awv56zgizrzvjn2snv98dpnwx78pfs090y4ycdfadnjfvr7s3";
+      type = "gem";
+    };
+    version = "3.25.1";
+  };
+  cabin = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0b3b8j3iqnagjfn1261b9ncaac9g44zrx1kcg81yg4z9i513kici";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  clamp = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08m0syh06bhx8dqn560ivjg96l5cs5s3l9jh2szsnlcdcyl9jsjg";
+      type = "gem";
+    };
+    version = "1.3.2";
+  };
+  dotenv = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1wrw6fm0s38cd6h55w79bkvjhcj2zfkargjpws4kilkmhr3xyw66";
+      type = "gem";
+    };
+    version = "3.1.7";
+  };
+  fpm = {
+    dependencies = [
+      "arr-pm"
+      "backports"
+      "cabin"
+      "clamp"
+      "pleaserun"
+      "rexml"
+      "stud"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1pxmglms9cz11dn72zz31hq2s2ndjkhj3qzjiqxrvpzv7ihzxsnr";
+      type = "gem";
+    };
+    version = "1.16.0";
+  };
+  insist = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0bw3bdwns14mapbgb8cbjmr0amvwz8y72gyclq04xp43wpp5jrvg";
+      type = "gem";
+    };
+    version = "1.0.0";
+  };
+  mustache = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1g5hplm0k06vwxwqzwn1mq5bd02yp0h3rym4zwzw26aqi7drcsl2";
+      type = "gem";
+    };
+    version = "0.99.8";
+  };
+  pleaserun = {
+    dependencies = [
+      "cabin"
+      "clamp"
+      "dotenv"
+      "insist"
+      "mustache"
+      "stud"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1aykf0l8327bqkkf5xd9jcglsib973zpy37cfnlf4j0vp0cdpn2d";
+      type = "gem";
+    };
+    version = "0.0.32";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      type = "gem";
+    };
+    version = "3.4.1";
+  };
+  stud = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qpb57cbpm9rwgsygqxifca0zma87drnlacv49cqs2n5iyi6z8kb";
+      type = "gem";
+    };
+    version = "0.0.23";
+  };
+}
diff --git a/pkgs/by-name/fp/fpm/package.nix b/pkgs/by-name/fp/fpm/package.nix
new file mode 100644
index 000000000000..a855b9f4b044
--- /dev/null
+++ b/pkgs/by-name/fp/fpm/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "fpm";
+  gemdir = ./.;
+  exes = [ "fpm" ];
+
+  passthru.updateScript = bundlerUpdateScript "fpm";
+
+  meta = {
+    description = "Tool to build packages for multiple platforms with ease";
+    homepage = "https://github.com/jordansissel/fpm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      nicknovitski
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "fpm";
+  };
+}
diff --git a/pkgs/tools/package-management/fpm/Gemfile b/pkgs/tools/package-management/fpm/Gemfile
deleted file mode 100644
index 17ed0a0cb2af..000000000000
--- a/pkgs/tools/package-management/fpm/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source 'https://rubygems.org'
-
-gem 'fpm'
diff --git a/pkgs/tools/package-management/fpm/Gemfile.lock b/pkgs/tools/package-management/fpm/Gemfile.lock
deleted file mode 100644
index ab4520e7bdd8..000000000000
--- a/pkgs/tools/package-management/fpm/Gemfile.lock
+++ /dev/null
@@ -1,36 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    arr-pm (0.0.12)
-    backports (3.25.1)
-    cabin (0.9.0)
-    clamp (1.3.2)
-    dotenv (3.1.7)
-    fpm (1.16.0)
-      arr-pm (~> 0.0.11)
-      backports (>= 2.6.2)
-      cabin (>= 0.6.0)
-      clamp (>= 1.0.0)
-      pleaserun (~> 0.0.29)
-      rexml
-      stud
-    insist (1.0.0)
-    mustache (0.99.8)
-    pleaserun (0.0.32)
-      cabin (> 0)
-      clamp
-      dotenv
-      insist
-      mustache (= 0.99.8)
-      stud
-    rexml (3.4.1)
-    stud (0.0.23)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  fpm
-
-BUNDLED WITH
-   2.6.2
diff --git a/pkgs/tools/package-management/fpm/default.nix b/pkgs/tools/package-management/fpm/default.nix
deleted file mode 100644
index a855b9f4b044..000000000000
--- a/pkgs/tools/package-management/fpm/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "fpm";
-  gemdir = ./.;
-  exes = [ "fpm" ];
-
-  passthru.updateScript = bundlerUpdateScript "fpm";
-
-  meta = {
-    description = "Tool to build packages for multiple platforms with ease";
-    homepage = "https://github.com/jordansissel/fpm";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      nicknovitski
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "fpm";
-  };
-}
diff --git a/pkgs/tools/package-management/fpm/gemset.nix b/pkgs/tools/package-management/fpm/gemset.nix
deleted file mode 100644
index 877c7eafe1b5..000000000000
--- a/pkgs/tools/package-management/fpm/gemset.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{
-  arr-pm = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0fddw0vwdrr7v3a0lfqbmnd664j48a9psrjd3wh3k4i3flplizzx";
-      type = "gem";
-    };
-    version = "0.0.12";
-  };
-  backports = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1n2awv56zgizrzvjn2snv98dpnwx78pfs090y4ycdfadnjfvr7s3";
-      type = "gem";
-    };
-    version = "3.25.1";
-  };
-  cabin = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0b3b8j3iqnagjfn1261b9ncaac9g44zrx1kcg81yg4z9i513kici";
-      type = "gem";
-    };
-    version = "0.9.0";
-  };
-  clamp = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "08m0syh06bhx8dqn560ivjg96l5cs5s3l9jh2szsnlcdcyl9jsjg";
-      type = "gem";
-    };
-    version = "1.3.2";
-  };
-  dotenv = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1wrw6fm0s38cd6h55w79bkvjhcj2zfkargjpws4kilkmhr3xyw66";
-      type = "gem";
-    };
-    version = "3.1.7";
-  };
-  fpm = {
-    dependencies = [
-      "arr-pm"
-      "backports"
-      "cabin"
-      "clamp"
-      "pleaserun"
-      "rexml"
-      "stud"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1pxmglms9cz11dn72zz31hq2s2ndjkhj3qzjiqxrvpzv7ihzxsnr";
-      type = "gem";
-    };
-    version = "1.16.0";
-  };
-  insist = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0bw3bdwns14mapbgb8cbjmr0amvwz8y72gyclq04xp43wpp5jrvg";
-      type = "gem";
-    };
-    version = "1.0.0";
-  };
-  mustache = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1g5hplm0k06vwxwqzwn1mq5bd02yp0h3rym4zwzw26aqi7drcsl2";
-      type = "gem";
-    };
-    version = "0.99.8";
-  };
-  pleaserun = {
-    dependencies = [
-      "cabin"
-      "clamp"
-      "dotenv"
-      "insist"
-      "mustache"
-      "stud"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1aykf0l8327bqkkf5xd9jcglsib973zpy37cfnlf4j0vp0cdpn2d";
-      type = "gem";
-    };
-    version = "0.0.32";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
-      type = "gem";
-    };
-    version = "3.4.1";
-  };
-  stud = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0qpb57cbpm9rwgsygqxifca0zma87drnlacv49cqs2n5iyi6z8kb";
-      type = "gem";
-    };
-    version = "0.0.23";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a3f513ea81c..00387379fedd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2161,8 +2161,6 @@ with pkgs;
     buildProduct = "daemon";
   };
 
-  fpm = callPackage ../tools/package-management/fpm { };
-
   ferdium = callPackage ../applications/networking/instant-messengers/ferdium {
     mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
   };
