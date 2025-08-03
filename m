From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brakeman: migrate to by-name
Date: Sun, 03 Aug 2025 12:52:39 +0000
Message-ID: <430626.patch.2ccf06c42e1e@nixpkgs.nixlore.dev>
In-Reply-To: <430626@nixpkgs.nixlore.dev>
References: <430626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430626/commits/2ccf06c42e1e9f5b27cda04ccf45a47bf8e53313
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brakeman: 6.1.2 -> 7.1.0

brakeman: fix changelog version with let binding
---
 pkgs/by-name/br/brakeman/Gemfile              |  2 ++
 pkgs/by-name/br/brakeman/Gemfile.lock         | 15 ++++++++++
 pkgs/by-name/br/brakeman/gemset.nix           | 23 +++++++++++++++
 pkgs/by-name/br/brakeman/package.nix          | 28 +++++++++++++++++++
 .../tools/analysis/brakeman/Gemfile           |  2 --
 .../tools/analysis/brakeman/Gemfile.lock      | 15 ----------
 .../tools/analysis/brakeman/default.nix       | 24 ----------------
 .../tools/analysis/brakeman/gemset.nix        | 23 ---------------
 pkgs/top-level/all-packages.nix               |  2 --
 9 files changed, 68 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/br/brakeman/Gemfile
 create mode 100644 pkgs/by-name/br/brakeman/Gemfile.lock
 create mode 100644 pkgs/by-name/br/brakeman/gemset.nix
 create mode 100644 pkgs/by-name/br/brakeman/package.nix
 delete mode 100644 pkgs/development/tools/analysis/brakeman/Gemfile
 delete mode 100644 pkgs/development/tools/analysis/brakeman/Gemfile.lock
 delete mode 100644 pkgs/development/tools/analysis/brakeman/default.nix
 delete mode 100644 pkgs/development/tools/analysis/brakeman/gemset.nix

diff --git a/pkgs/by-name/br/brakeman/Gemfile b/pkgs/by-name/br/brakeman/Gemfile
new file mode 100644
index 000000000000..1ff5490b0a77
--- /dev/null
+++ b/pkgs/by-name/br/brakeman/Gemfile
@@ -0,0 +1,2 @@
+source "https://rubygems.org"
+gem "brakeman"
diff --git a/pkgs/by-name/br/brakeman/Gemfile.lock b/pkgs/by-name/br/brakeman/Gemfile.lock
new file mode 100644
index 000000000000..a6603a1c1bed
--- /dev/null
+++ b/pkgs/by-name/br/brakeman/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    brakeman (7.1.0)
+      racc
+    racc (1.8.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  brakeman
+
+BUNDLED WITH
+   2.6.9
diff --git a/pkgs/by-name/br/brakeman/gemset.nix b/pkgs/by-name/br/brakeman/gemset.nix
new file mode 100644
index 000000000000..fdb42970c776
--- /dev/null
+++ b/pkgs/by-name/br/brakeman/gemset.nix
@@ -0,0 +1,23 @@
+{
+  brakeman = {
+    dependencies = [ "racc" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1bs8bm3qj2wfy5h1bp8qi1d3vjw5zabhnq5rr288802kbakhiixv";
+      type = "gem";
+    };
+    version = "7.1.0";
+  };
+  racc = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
+      type = "gem";
+    };
+    version = "1.8.1";
+  };
+}
diff --git a/pkgs/by-name/br/brakeman/package.nix b/pkgs/by-name/br/brakeman/package.nix
new file mode 100644
index 000000000000..3ea856f75b79
--- /dev/null
+++ b/pkgs/by-name/br/brakeman/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  ruby,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+let
+  gems = import ./gemset.nix;
+  version = gems.brakeman.version;
+in
+bundlerApp {
+  pname = "brakeman";
+  exes = [ "brakeman" ];
+  gemdir = ./.;
+
+  passthru.updateScript = bundlerUpdateScript "brakeman";
+
+  meta = {
+    description = "Static analysis security scanner for Ruby on Rails";
+    homepage = "https://brakemanscanner.org/";
+    changelog = "https://github.com/presidentbeef/brakeman/blob/v${version}/CHANGES.md";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = ruby.meta.platforms;
+    maintainers = [ ];
+    mainProgram = "brakeman";
+  };
+}
diff --git a/pkgs/development/tools/analysis/brakeman/Gemfile b/pkgs/development/tools/analysis/brakeman/Gemfile
deleted file mode 100644
index 1ff5490b0a77..000000000000
--- a/pkgs/development/tools/analysis/brakeman/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source "https://rubygems.org"
-gem "brakeman"
diff --git a/pkgs/development/tools/analysis/brakeman/Gemfile.lock b/pkgs/development/tools/analysis/brakeman/Gemfile.lock
deleted file mode 100644
index 3a2065935c38..000000000000
--- a/pkgs/development/tools/analysis/brakeman/Gemfile.lock
+++ /dev/null
@@ -1,15 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    brakeman (6.1.2)
-      racc
-    racc (1.7.3)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  brakeman
-
-BUNDLED WITH
-   2.5.5
diff --git a/pkgs/development/tools/analysis/brakeman/default.nix b/pkgs/development/tools/analysis/brakeman/default.nix
deleted file mode 100644
index e8532a81d03b..000000000000
--- a/pkgs/development/tools/analysis/brakeman/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  ruby,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "brakeman";
-  exes = [ "brakeman" ];
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "brakeman";
-
-  meta = with lib; {
-    description = "Static analysis security scanner for Ruby on Rails";
-    homepage = "https://brakemanscanner.org/";
-    changelog = "https://github.com/presidentbeef/brakeman/blob/v${version}/CHANGES.md";
-    license = [ licenses.unfreeRedistributable ];
-    platforms = ruby.meta.platforms;
-    maintainers = [ ];
-    mainProgram = "brakeman";
-  };
-}
diff --git a/pkgs/development/tools/analysis/brakeman/gemset.nix b/pkgs/development/tools/analysis/brakeman/gemset.nix
deleted file mode 100644
index b77d22a54027..000000000000
--- a/pkgs/development/tools/analysis/brakeman/gemset.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  brakeman = {
-    dependencies = [ "racc" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1lylig4vgnw9l1ybwgxdi9nw9q2bc5dcplklg8nsbi7j32f7c5kp";
-      type = "gem";
-    };
-    version = "6.1.2";
-  };
-  racc = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "01b9662zd2x9bp4rdjfid07h09zxj7kvn7f5fghbqhzc625ap1dp";
-      type = "gem";
-    };
-    version = "1.7.3";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb2b8144aadd..a6dc25b4dbfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1608,8 +1608,6 @@ with pkgs;
 
   azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;
 
-  brakeman = callPackage ../development/tools/analysis/brakeman { };
-
   # Derivation's result is not used by nixpkgs. Useful for validation for
   # regressions of bootstrapTools on hydra and on ofborg. Example:
   #     pkgsCross.aarch64-multiplatform.freshBootstrapTools.build
