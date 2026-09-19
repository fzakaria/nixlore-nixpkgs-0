From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uniscribe: move to by-name
Date: Sat, 19 Sep 2026 14:28:53 +0000
Message-ID: <564945.patch.0aace2f292fc@nixpkgs.nixlore.dev>
In-Reply-To: <564945@nixpkgs.nixlore.dev>
References: <564945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564945/commits/0aace2f292fc62b8027b61152ce6fd0e15dded3c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 8d8dee4c13745aac6c772f00a4f08fab21667183)
---
 pkgs/by-name/un/uniscribe/Gemfile      |    3 +
 pkgs/by-name/un/uniscribe/Gemfile.lock |   37 +
 pkgs/by-name/un/uniscribe/gemset.nix   | 2359 ++++++++++++++++++++++++
 pkgs/by-name/un/uniscribe/package.nix  |   37 +
 pkgs/tools/text/uniscribe/Gemfile      |    3 -
 pkgs/tools/text/uniscribe/Gemfile.lock |   37 -
 pkgs/tools/text/uniscribe/default.nix  |   37 -
 pkgs/tools/text/uniscribe/gemset.nix   | 2359 ------------------------
 pkgs/top-level/all-packages.nix        |    2 -
 9 files changed, 2436 insertions(+), 2438 deletions(-)
 create mode 100644 pkgs/by-name/un/uniscribe/Gemfile
 create mode 100644 pkgs/by-name/un/uniscribe/Gemfile.lock
 create mode 100644 pkgs/by-name/un/uniscribe/gemset.nix
 create mode 100644 pkgs/by-name/un/uniscribe/package.nix
 delete mode 100644 pkgs/tools/text/uniscribe/Gemfile
 delete mode 100644 pkgs/tools/text/uniscribe/Gemfile.lock
 delete mode 100644 pkgs/tools/text/uniscribe/default.nix
 delete mode 100644 pkgs/tools/text/uniscribe/gemset.nix

diff --git a/pkgs/by-name/un/uniscribe/Gemfile b/pkgs/by-name/un/uniscribe/Gemfile
new file mode 100644
index 000000000000..9bc158c5435e
--- /dev/null
+++ b/pkgs/by-name/un/uniscribe/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+
+gem "uniscribe"
diff --git a/pkgs/by-name/un/uniscribe/Gemfile.lock b/pkgs/by-name/un/uniscribe/Gemfile.lock
new file mode 100644
index 000000000000..ee6dc316669c
--- /dev/null
+++ b/pkgs/by-name/un/uniscribe/Gemfile.lock
@@ -0,0 +1,37 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    characteristics (1.4.0)
+      unicode-categories (~> 1.7)
+    paint (2.2.1)
+    rationalist (2.0.1)
+    symbolify (1.4.0)
+      characteristics (>= 0.8, < 2.0)
+    unicode-categories (1.7.0)
+    unicode-display_width (2.1.0)
+    unicode-emoji (2.9.0)
+      unicode-version (~> 1.0)
+    unicode-name (1.10.0)
+      unicode-types (~> 1.7)
+    unicode-sequence_name (1.10.0)
+    unicode-types (1.7.0)
+    unicode-version (1.1.0)
+    uniscribe (1.7.0)
+      characteristics (~> 1.4)
+      paint (>= 0.9, < 3.0)
+      rationalist (~> 2.0, >= 2.0.1)
+      symbolify (~> 1.4)
+      unicode-display_width (~> 2.1)
+      unicode-emoji (~> 2.9)
+      unicode-name (~> 1.10)
+      unicode-sequence_name (~> 1.10)
+      unicode-version (~> 1.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  uniscribe
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/un/uniscribe/gemset.nix b/pkgs/by-name/un/uniscribe/gemset.nix
new file mode 100644
index 000000000000..cdd0cb20b083
--- /dev/null
+++ b/pkgs/by-name/un/uniscribe/gemset.nix
@@ -0,0 +1,2359 @@
+{
+  characteristics = {
+    dependencies = [ "unicode-categories" ];
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zhgx2h89kfm1xdgfw78vyw6mgwca1nqd67hk13pfz8ffkig2ziq";
+      type = "gem";
+    };
+    version = "1.4.0";
+  };
+  paint = {
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01fhvxdaqngldqa7r0jgnskr4iv2x2i0n3z28za8j4qszpvlcb7x";
+      type = "gem";
+    };
+    version = "2.2.1";
+  };
+  rationalist = {
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zydr81pc63m7i5f5s51ryksv3g2qya5pd42s09v9ixk3fddpxgi";
+      type = "gem";
+    };
+    version = "2.0.1";
+  };
+  symbolify = {
+    dependencies = [ "characteristics" ];
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0cjalbjgw50bwna2gyjczx42nszifslijy43bmiahn4dw76jz653";
+      type = "gem";
+    };
+    version = "1.4.0";
+  };
+  unicode-categories = {
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0prakys8s56hh56q2r4gm2iigq9wk4ywwpv9ywcyi4xr9k2pliy3";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
+  unicode-display_width = {
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0csjm9shhfik0ci9mgimb7hf3xgh7nx45rkd9rzgdz6vkwr8rzxn";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  unicode-emoji = {
+    dependencies = [ "unicode-version" ];
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0fvm7z6s9nipbwsq4xqqz443g3x5lwkcpg7iwqxs9x43dd9r8h77";
+      type = "gem";
+    };
+    version = "2.9.0";
+  };
+  unicode-name = {
+    dependencies = [ "unicode-types" ];
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "18ly2yy1jbdcvxgfyn2n17c2v54n9llzvr7klbfhy285lz1ylkdd";
+      type = "gem";
+    };
+    version = "1.10.0";
+  };
+  unicode-sequence_name = {
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1fm57j4yplfsdq5pyxdp7pgp5adisdh8hr1dgvr5g1x076bvis16";
+      type = "gem";
+    };
+    version = "1.10.0";
+  };
+  unicode-types = {
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qrbvx01v1x931czvrng0hvlhyb1bwa3mnq008lq5w75ldrpyiis";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
+  unicode-version = {
+    groups = [ "default" ];
+    platforms = [
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.8";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "1.9";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.0";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.1";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.2";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.3";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.4";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.5";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "maglev";
+        version = "2.6";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+      }
+      {
+        engine = "rbx";
+        version = "1.8";
+      }
+      {
+        engine = "rbx";
+        version = "1.9";
+      }
+      {
+        engine = "rbx";
+        version = "2.0";
+      }
+      {
+        engine = "rbx";
+        version = "2.1";
+      }
+      {
+        engine = "rbx";
+        version = "2.2";
+      }
+      {
+        engine = "rbx";
+        version = "2.3";
+      }
+      {
+        engine = "rbx";
+        version = "2.4";
+      }
+      {
+        engine = "rbx";
+        version = "2.5";
+      }
+      {
+        engine = "rbx";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.8";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "1.9";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.0";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.1";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.2";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.3";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.4";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.5";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+      {
+        engine = "ruby";
+        version = "2.6";
+      }
+    ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0isqdyqix8gh2xkpy9ab7bhwwz4nc7zrv49l0kb0hqd7n3ip9zmg";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  uniscribe = {
+    dependencies = [
+      "characteristics"
+      "paint"
+      "rationalist"
+      "symbolify"
+      "unicode-display_width"
+      "unicode-emoji"
+      "unicode-name"
+      "unicode-sequence_name"
+      "unicode-version"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0k66h24waqy51yfqkb1iish0kc3ky85h51dikzdhk6i51q2vrx7i";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
+}
diff --git a/pkgs/by-name/un/uniscribe/package.nix b/pkgs/by-name/un/uniscribe/package.nix
new file mode 100644
index 000000000000..3a7a092c98bb
--- /dev/null
+++ b/pkgs/by-name/un/uniscribe/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  bundlerEnv,
+  bundlerUpdateScript,
+  makeWrapper,
+}:
+
+let
+  rubyEnv = bundlerEnv {
+    name = "uniscribe";
+    gemdir = ./.;
+  };
+in
+stdenv.mkDerivation {
+  pname = "uniscribe";
+  version = (import ./gemset.nix).uniscribe.version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    makeWrapper ${rubyEnv}/bin/uniscribe $out/bin/uniscribe
+  '';
+
+  passthru.updateScript = bundlerUpdateScript "uniscribe";
+
+  meta = {
+    description = "Explains Unicode characters/code points: Displays their name, category, and shows compositions";
+    mainProgram = "uniscribe";
+    homepage = "https://github.com/janlelis/uniscribe";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kjeremy ];
+  };
+}
diff --git a/pkgs/tools/text/uniscribe/Gemfile b/pkgs/tools/text/uniscribe/Gemfile
deleted file mode 100644
index 9bc158c5435e..000000000000
--- a/pkgs/tools/text/uniscribe/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source "https://rubygems.org"
-
-gem "uniscribe"
diff --git a/pkgs/tools/text/uniscribe/Gemfile.lock b/pkgs/tools/text/uniscribe/Gemfile.lock
deleted file mode 100644
index ee6dc316669c..000000000000
--- a/pkgs/tools/text/uniscribe/Gemfile.lock
+++ /dev/null
@@ -1,37 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    characteristics (1.4.0)
-      unicode-categories (~> 1.7)
-    paint (2.2.1)
-    rationalist (2.0.1)
-    symbolify (1.4.0)
-      characteristics (>= 0.8, < 2.0)
-    unicode-categories (1.7.0)
-    unicode-display_width (2.1.0)
-    unicode-emoji (2.9.0)
-      unicode-version (~> 1.0)
-    unicode-name (1.10.0)
-      unicode-types (~> 1.7)
-    unicode-sequence_name (1.10.0)
-    unicode-types (1.7.0)
-    unicode-version (1.1.0)
-    uniscribe (1.7.0)
-      characteristics (~> 1.4)
-      paint (>= 0.9, < 3.0)
-      rationalist (~> 2.0, >= 2.0.1)
-      symbolify (~> 1.4)
-      unicode-display_width (~> 2.1)
-      unicode-emoji (~> 2.9)
-      unicode-name (~> 1.10)
-      unicode-sequence_name (~> 1.10)
-      unicode-version (~> 1.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  uniscribe
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/text/uniscribe/default.nix b/pkgs/tools/text/uniscribe/default.nix
deleted file mode 100644
index 3a7a092c98bb..000000000000
--- a/pkgs/tools/text/uniscribe/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  stdenv,
-  lib,
-  bundlerEnv,
-  bundlerUpdateScript,
-  makeWrapper,
-}:
-
-let
-  rubyEnv = bundlerEnv {
-    name = "uniscribe";
-    gemdir = ./.;
-  };
-in
-stdenv.mkDerivation {
-  pname = "uniscribe";
-  version = (import ./gemset.nix).uniscribe.version;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${rubyEnv}/bin/uniscribe $out/bin/uniscribe
-  '';
-
-  passthru.updateScript = bundlerUpdateScript "uniscribe";
-
-  meta = {
-    description = "Explains Unicode characters/code points: Displays their name, category, and shows compositions";
-    mainProgram = "uniscribe";
-    homepage = "https://github.com/janlelis/uniscribe";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kjeremy ];
-  };
-}
diff --git a/pkgs/tools/text/uniscribe/gemset.nix b/pkgs/tools/text/uniscribe/gemset.nix
deleted file mode 100644
index cdd0cb20b083..000000000000
--- a/pkgs/tools/text/uniscribe/gemset.nix
+++ /dev/null
@@ -1,2359 +0,0 @@
-{
-  characteristics = {
-    dependencies = [ "unicode-categories" ];
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1zhgx2h89kfm1xdgfw78vyw6mgwca1nqd67hk13pfz8ffkig2ziq";
-      type = "gem";
-    };
-    version = "1.4.0";
-  };
-  paint = {
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "01fhvxdaqngldqa7r0jgnskr4iv2x2i0n3z28za8j4qszpvlcb7x";
-      type = "gem";
-    };
-    version = "2.2.1";
-  };
-  rationalist = {
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1zydr81pc63m7i5f5s51ryksv3g2qya5pd42s09v9ixk3fddpxgi";
-      type = "gem";
-    };
-    version = "2.0.1";
-  };
-  symbolify = {
-    dependencies = [ "characteristics" ];
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0cjalbjgw50bwna2gyjczx42nszifslijy43bmiahn4dw76jz653";
-      type = "gem";
-    };
-    version = "1.4.0";
-  };
-  unicode-categories = {
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0prakys8s56hh56q2r4gm2iigq9wk4ywwpv9ywcyi4xr9k2pliy3";
-      type = "gem";
-    };
-    version = "1.7.0";
-  };
-  unicode-display_width = {
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0csjm9shhfik0ci9mgimb7hf3xgh7nx45rkd9rzgdz6vkwr8rzxn";
-      type = "gem";
-    };
-    version = "2.1.0";
-  };
-  unicode-emoji = {
-    dependencies = [ "unicode-version" ];
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0fvm7z6s9nipbwsq4xqqz443g3x5lwkcpg7iwqxs9x43dd9r8h77";
-      type = "gem";
-    };
-    version = "2.9.0";
-  };
-  unicode-name = {
-    dependencies = [ "unicode-types" ];
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "18ly2yy1jbdcvxgfyn2n17c2v54n9llzvr7klbfhy285lz1ylkdd";
-      type = "gem";
-    };
-    version = "1.10.0";
-  };
-  unicode-sequence_name = {
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1fm57j4yplfsdq5pyxdp7pgp5adisdh8hr1dgvr5g1x076bvis16";
-      type = "gem";
-    };
-    version = "1.10.0";
-  };
-  unicode-types = {
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0qrbvx01v1x931czvrng0hvlhyb1bwa3mnq008lq5w75ldrpyiis";
-      type = "gem";
-    };
-    version = "1.7.0";
-  };
-  unicode-version = {
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0isqdyqix8gh2xkpy9ab7bhwwz4nc7zrv49l0kb0hqd7n3ip9zmg";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  uniscribe = {
-    dependencies = [
-      "characteristics"
-      "paint"
-      "rationalist"
-      "symbolify"
-      "unicode-display_width"
-      "unicode-emoji"
-      "unicode-name"
-      "unicode-sequence_name"
-      "unicode-version"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0k66h24waqy51yfqkb1iish0kc3ky85h51dikzdhk6i51q2vrx7i";
-      type = "gem";
-    };
-    version = "1.7.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a3f513ea81c..d15101b98c31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2173,8 +2173,6 @@ with pkgs;
 
   frostwire-bin = callPackage ../applications/networking/p2p/frostwire/frostwire-bin.nix { };
 
-  uniscribe = callPackage ../tools/text/uniscribe { };
-
   inherit (callPackages ../tools/filesystems/garage { })
     garage
     garage_1
