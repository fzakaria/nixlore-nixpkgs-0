From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] watson-ruby: move to by-name
Date: Sun, 20 Sep 2026 18:10:55 +0000
Message-ID: <565300.patch.a015538d2b55@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/a015538d2b5589e50e03ab67f5f0ca64a6bc7ef6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wa/watson-ruby/Gemfile           |  2 +
 pkgs/by-name/wa/watson-ruby/Gemfile.lock      | 15 +++++++
 pkgs/by-name/wa/watson-ruby/gemset.nix        | 18 ++++++++
 pkgs/by-name/wa/watson-ruby/package.nix       | 42 +++++++++++++++++++
 .../tools/misc/watson-ruby/Gemfile            |  2 -
 .../tools/misc/watson-ruby/Gemfile.lock       | 15 -------
 .../tools/misc/watson-ruby/default.nix        | 42 -------------------
 .../tools/misc/watson-ruby/gemset.nix         | 18 --------
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 77 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/wa/watson-ruby/Gemfile
 create mode 100644 pkgs/by-name/wa/watson-ruby/Gemfile.lock
 create mode 100644 pkgs/by-name/wa/watson-ruby/gemset.nix
 create mode 100644 pkgs/by-name/wa/watson-ruby/package.nix
 delete mode 100644 pkgs/development/tools/misc/watson-ruby/Gemfile
 delete mode 100644 pkgs/development/tools/misc/watson-ruby/Gemfile.lock
 delete mode 100644 pkgs/development/tools/misc/watson-ruby/default.nix
 delete mode 100644 pkgs/development/tools/misc/watson-ruby/gemset.nix

diff --git a/pkgs/by-name/wa/watson-ruby/Gemfile b/pkgs/by-name/wa/watson-ruby/Gemfile
new file mode 100644
index 000000000000..fc739389e84e
--- /dev/null
+++ b/pkgs/by-name/wa/watson-ruby/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'watson-ruby'
diff --git a/pkgs/by-name/wa/watson-ruby/Gemfile.lock b/pkgs/by-name/wa/watson-ruby/Gemfile.lock
new file mode 100644
index 000000000000..9e3c166400f3
--- /dev/null
+++ b/pkgs/by-name/wa/watson-ruby/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    json (2.1.0)
+    watson-ruby (1.6.3)
+      json
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  watson-ruby
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/wa/watson-ruby/gemset.nix b/pkgs/by-name/wa/watson-ruby/gemset.nix
new file mode 100644
index 000000000000..ccd5709b23b7
--- /dev/null
+++ b/pkgs/by-name/wa/watson-ruby/gemset.nix
@@ -0,0 +1,18 @@
+{
+  json = {
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01v6jjpvh3gnq6sgllpfqahlgxzj50ailwhj9b3cd20hi2dx0vxp";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  watson-ruby = {
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1d5m29nr0i030q8ygmbapwri5ndcg2q6lf8a15bk79lfcp9xyj9w";
+      type = "gem";
+    };
+    version = "1.6.3";
+  };
+}
diff --git a/pkgs/by-name/wa/watson-ruby/package.nix b/pkgs/by-name/wa/watson-ruby/package.nix
new file mode 100644
index 000000000000..0061a6b6545a
--- /dev/null
+++ b/pkgs/by-name/wa/watson-ruby/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  bundlerEnv,
+  ruby,
+  bundlerUpdateScript,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "watson-ruby";
+  version = (import ./gemset.nix).watson-ruby.version;
+
+  dontUnpack = true;
+
+  installPhase =
+    let
+      env = bundlerEnv {
+        name = "watson-ruby-gems-${version}";
+        inherit ruby;
+        # expects Gemfile, Gemfile.lock and gemset.nix in the same directory
+        gemdir = ./.;
+      };
+    in
+    ''
+      mkdir -p $out/bin
+      ln -s ${env}/bin/watson $out/bin/watson
+    '';
+
+  passthru.updateScript = bundlerUpdateScript "watson-ruby";
+
+  meta = {
+    description = "Inline issue manager";
+    homepage = "https://goosecode.com/watson/";
+    license = with lib.licenses; mit;
+    maintainers = with lib.maintainers; [
+      robertodr
+      nicknovitski
+    ];
+    mainProgram = "watson";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/misc/watson-ruby/Gemfile b/pkgs/development/tools/misc/watson-ruby/Gemfile
deleted file mode 100644
index fc739389e84e..000000000000
--- a/pkgs/development/tools/misc/watson-ruby/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'watson-ruby'
diff --git a/pkgs/development/tools/misc/watson-ruby/Gemfile.lock b/pkgs/development/tools/misc/watson-ruby/Gemfile.lock
deleted file mode 100644
index 9e3c166400f3..000000000000
--- a/pkgs/development/tools/misc/watson-ruby/Gemfile.lock
+++ /dev/null
@@ -1,15 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    json (2.1.0)
-    watson-ruby (1.6.3)
-      json
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  watson-ruby
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/development/tools/misc/watson-ruby/default.nix b/pkgs/development/tools/misc/watson-ruby/default.nix
deleted file mode 100644
index 0061a6b6545a..000000000000
--- a/pkgs/development/tools/misc/watson-ruby/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  bundlerEnv,
-  ruby,
-  bundlerUpdateScript,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "watson-ruby";
-  version = (import ./gemset.nix).watson-ruby.version;
-
-  dontUnpack = true;
-
-  installPhase =
-    let
-      env = bundlerEnv {
-        name = "watson-ruby-gems-${version}";
-        inherit ruby;
-        # expects Gemfile, Gemfile.lock and gemset.nix in the same directory
-        gemdir = ./.;
-      };
-    in
-    ''
-      mkdir -p $out/bin
-      ln -s ${env}/bin/watson $out/bin/watson
-    '';
-
-  passthru.updateScript = bundlerUpdateScript "watson-ruby";
-
-  meta = {
-    description = "Inline issue manager";
-    homepage = "https://goosecode.com/watson/";
-    license = with lib.licenses; mit;
-    maintainers = with lib.maintainers; [
-      robertodr
-      nicknovitski
-    ];
-    mainProgram = "watson";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/misc/watson-ruby/gemset.nix b/pkgs/development/tools/misc/watson-ruby/gemset.nix
deleted file mode 100644
index ccd5709b23b7..000000000000
--- a/pkgs/development/tools/misc/watson-ruby/gemset.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  json = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "01v6jjpvh3gnq6sgllpfqahlgxzj50ailwhj9b3cd20hi2dx0vxp";
-      type = "gem";
-    };
-    version = "2.1.0";
-  };
-  watson-ruby = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1d5m29nr0i030q8ygmbapwri5ndcg2q6lf8a15bk79lfcp9xyj9w";
-      type = "gem";
-    };
-    version = "1.6.3";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c13f95e0f291..216e3bef6dea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5302,8 +5302,6 @@ with pkgs;
     vulkanSupport = true;
   };
 
-  watson-ruby = callPackage ../development/tools/misc/watson-ruby { };
-
   xcbuildHook = makeSetupHook {
     name = "xcbuild-hook";
     propagatedBuildInputs = [ xcbuild ];
