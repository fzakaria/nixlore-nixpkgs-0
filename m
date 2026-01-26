From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] kramdown-asciidoc: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:35 +0000
Message-ID: <483842.patch.b863e4930037@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/b863e493003791111eb628a006c96624d913fa4f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/kr/kramdown-asciidoc/Gemfile     |  2 +
 .../by-name/kr/kramdown-asciidoc/Gemfile.lock | 21 ++++++++
 pkgs/by-name/kr/kramdown-asciidoc/gemset.nix  | 49 +++++++++++++++++++
 pkgs/by-name/kr/kramdown-asciidoc/package.nix | 40 +++++++++++++++
 .../typesetting/kramdown-asciidoc/Gemfile     |  2 -
 .../kramdown-asciidoc/Gemfile.lock            | 21 --------
 .../typesetting/kramdown-asciidoc/default.nix | 40 ---------------
 .../typesetting/kramdown-asciidoc/gemset.nix  | 49 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 112 insertions(+), 114 deletions(-)
 create mode 100644 pkgs/by-name/kr/kramdown-asciidoc/Gemfile
 create mode 100644 pkgs/by-name/kr/kramdown-asciidoc/Gemfile.lock
 create mode 100644 pkgs/by-name/kr/kramdown-asciidoc/gemset.nix
 create mode 100644 pkgs/by-name/kr/kramdown-asciidoc/package.nix
 delete mode 100644 pkgs/tools/typesetting/kramdown-asciidoc/Gemfile
 delete mode 100644 pkgs/tools/typesetting/kramdown-asciidoc/Gemfile.lock
 delete mode 100644 pkgs/tools/typesetting/kramdown-asciidoc/default.nix
 delete mode 100644 pkgs/tools/typesetting/kramdown-asciidoc/gemset.nix

diff --git a/pkgs/by-name/kr/kramdown-asciidoc/Gemfile b/pkgs/by-name/kr/kramdown-asciidoc/Gemfile
new file mode 100644
index 000000000000..33585ea850ef
--- /dev/null
+++ b/pkgs/by-name/kr/kramdown-asciidoc/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'kramdown-asciidoc'
diff --git a/pkgs/by-name/kr/kramdown-asciidoc/Gemfile.lock b/pkgs/by-name/kr/kramdown-asciidoc/Gemfile.lock
new file mode 100644
index 000000000000..50c1f5ffddba
--- /dev/null
+++ b/pkgs/by-name/kr/kramdown-asciidoc/Gemfile.lock
@@ -0,0 +1,21 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    kramdown (2.4.0)
+      rexml
+    kramdown-asciidoc (2.1.0)
+      kramdown (~> 2.4.0)
+      kramdown-parser-gfm (~> 1.1.0)
+      rexml (~> 3.2.0)
+    kramdown-parser-gfm (1.1.0)
+      kramdown (~> 2.0)
+    rexml (3.2.6)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  kramdown-asciidoc
+
+BUNDLED WITH
+   2.4.22
diff --git a/pkgs/by-name/kr/kramdown-asciidoc/gemset.nix b/pkgs/by-name/kr/kramdown-asciidoc/gemset.nix
new file mode 100644
index 000000000000..afa6d3f0a1d4
--- /dev/null
+++ b/pkgs/by-name/kr/kramdown-asciidoc/gemset.nix
@@ -0,0 +1,49 @@
+{
+  kramdown = {
+    dependencies = [ "rexml" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ic14hdcqxn821dvzki99zhmcy130yhv5fqfffkcf87asv5mnbmn";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  kramdown-asciidoc = {
+    dependencies = [
+      "kramdown"
+      "kramdown-parser-gfm"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1j7qbpq6zhgcf9ykhz5r1wlr3r8fls6hvhdisxzz4v35rni5kwp9";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  kramdown-parser-gfm = {
+    dependencies = [ "kramdown" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0a8pb3v951f4x7h968rqfsa19c8arz21zw1vaj42jza22rap8fgv";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05i8518ay14kjbma550mv0jm8a6di8yp5phzrd8rj44z9qnrlrp0";
+      type = "gem";
+    };
+    version = "3.2.6";
+  };
+}
diff --git a/pkgs/by-name/kr/kramdown-asciidoc/package.nix b/pkgs/by-name/kr/kramdown-asciidoc/package.nix
new file mode 100644
index 000000000000..24f6b7dc6fe7
--- /dev/null
+++ b/pkgs/by-name/kr/kramdown-asciidoc/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  bundlerApp,
+  makeWrapper,
+  # Optional dependencies, can be null
+  epubcheck,
+  bundlerUpdateScript,
+}:
+
+let
+  app = bundlerApp {
+    pname = "kramdown-asciidoc";
+    gemdir = ./.;
+
+    exes = [
+      "kramdoc"
+    ];
+
+    # nativeBuildInputs = [ makeWrapper ];
+
+    # postBuild = ''
+    #     wrapProgram "$out/bin/asciidoctor-epub3" \
+    #       ${lib.optionalString (epubcheck != null) "--set EPUBCHECK ${epubcheck}/bin/epubcheck"}
+    #   '';
+
+    # passthru = {
+    #   updateScript = bundlerUpdateScript "kramdown-asciidoc";
+    # };
+
+    meta = {
+      description = "Kramdown extension for converting Markdown documents to AsciiDoc";
+      homepage = "https://asciidoctor.org/";
+      license = lib.licenses.mit;
+      maintainers = [ ];
+      platforms = lib.platforms.unix;
+      mainProgram = "kramdoc";
+    };
+  };
+in
+app
diff --git a/pkgs/tools/typesetting/kramdown-asciidoc/Gemfile b/pkgs/tools/typesetting/kramdown-asciidoc/Gemfile
deleted file mode 100644
index 33585ea850ef..000000000000
--- a/pkgs/tools/typesetting/kramdown-asciidoc/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'kramdown-asciidoc'
diff --git a/pkgs/tools/typesetting/kramdown-asciidoc/Gemfile.lock b/pkgs/tools/typesetting/kramdown-asciidoc/Gemfile.lock
deleted file mode 100644
index 50c1f5ffddba..000000000000
--- a/pkgs/tools/typesetting/kramdown-asciidoc/Gemfile.lock
+++ /dev/null
@@ -1,21 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    kramdown (2.4.0)
-      rexml
-    kramdown-asciidoc (2.1.0)
-      kramdown (~> 2.4.0)
-      kramdown-parser-gfm (~> 1.1.0)
-      rexml (~> 3.2.0)
-    kramdown-parser-gfm (1.1.0)
-      kramdown (~> 2.0)
-    rexml (3.2.6)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  kramdown-asciidoc
-
-BUNDLED WITH
-   2.4.22
diff --git a/pkgs/tools/typesetting/kramdown-asciidoc/default.nix b/pkgs/tools/typesetting/kramdown-asciidoc/default.nix
deleted file mode 100644
index 24f6b7dc6fe7..000000000000
--- a/pkgs/tools/typesetting/kramdown-asciidoc/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  makeWrapper,
-  # Optional dependencies, can be null
-  epubcheck,
-  bundlerUpdateScript,
-}:
-
-let
-  app = bundlerApp {
-    pname = "kramdown-asciidoc";
-    gemdir = ./.;
-
-    exes = [
-      "kramdoc"
-    ];
-
-    # nativeBuildInputs = [ makeWrapper ];
-
-    # postBuild = ''
-    #     wrapProgram "$out/bin/asciidoctor-epub3" \
-    #       ${lib.optionalString (epubcheck != null) "--set EPUBCHECK ${epubcheck}/bin/epubcheck"}
-    #   '';
-
-    # passthru = {
-    #   updateScript = bundlerUpdateScript "kramdown-asciidoc";
-    # };
-
-    meta = {
-      description = "Kramdown extension for converting Markdown documents to AsciiDoc";
-      homepage = "https://asciidoctor.org/";
-      license = lib.licenses.mit;
-      maintainers = [ ];
-      platforms = lib.platforms.unix;
-      mainProgram = "kramdoc";
-    };
-  };
-in
-app
diff --git a/pkgs/tools/typesetting/kramdown-asciidoc/gemset.nix b/pkgs/tools/typesetting/kramdown-asciidoc/gemset.nix
deleted file mode 100644
index afa6d3f0a1d4..000000000000
--- a/pkgs/tools/typesetting/kramdown-asciidoc/gemset.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  kramdown = {
-    dependencies = [ "rexml" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ic14hdcqxn821dvzki99zhmcy130yhv5fqfffkcf87asv5mnbmn";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  kramdown-asciidoc = {
-    dependencies = [
-      "kramdown"
-      "kramdown-parser-gfm"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1j7qbpq6zhgcf9ykhz5r1wlr3r8fls6hvhdisxzz4v35rni5kwp9";
-      type = "gem";
-    };
-    version = "2.1.0";
-  };
-  kramdown-parser-gfm = {
-    dependencies = [ "kramdown" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0a8pb3v951f4x7h968rqfsa19c8arz21zw1vaj42jza22rap8fgv";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "05i8518ay14kjbma550mv0jm8a6di8yp5phzrd8rj44z9qnrlrp0";
-      type = "gem";
-    };
-    version = "3.2.6";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36452040c0a5..6af124c390ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2286,8 +2286,6 @@ with pkgs;
 
   engauge-digitizer = libsForQt5.callPackage ../applications/science/math/engauge-digitizer { };
 
-  kramdown-asciidoc = callPackage ../tools/typesetting/kramdown-asciidoc { };
-
   rocmPackages = recurseIntoAttrs (callPackage ../development/rocm-modules { });
 
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
