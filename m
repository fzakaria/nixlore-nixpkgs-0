From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haste-client: move to by-name
Date: Sat, 19 Sep 2026 14:32:30 +0000
Message-ID: <564946.patch.62e8d968edd9@nixpkgs.nixlore.dev>
In-Reply-To: <564946@nixpkgs.nixlore.dev>
References: <564946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564946/commits/62e8d968edd91784029caa56b54d58db930bf220
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 2efa23ab8576086cef10e4dcdb00b55dc5886f13)
---
 pkgs/by-name/ha/haste-client/Gemfile      |   2 +
 pkgs/by-name/ha/haste-client/Gemfile.lock |  19 +
 pkgs/by-name/ha/haste-client/gemset.nix   | 653 ++++++++++++++++++++++
 pkgs/by-name/ha/haste-client/package.nix  |  18 +
 pkgs/tools/misc/haste-client/Gemfile      |   2 -
 pkgs/tools/misc/haste-client/Gemfile.lock |  19 -
 pkgs/tools/misc/haste-client/default.nix  |  18 -
 pkgs/tools/misc/haste-client/gemset.nix   | 653 ----------------------
 pkgs/top-level/all-packages.nix           |   2 -
 9 files changed, 692 insertions(+), 694 deletions(-)
 create mode 100644 pkgs/by-name/ha/haste-client/Gemfile
 create mode 100644 pkgs/by-name/ha/haste-client/Gemfile.lock
 create mode 100644 pkgs/by-name/ha/haste-client/gemset.nix
 create mode 100644 pkgs/by-name/ha/haste-client/package.nix
 delete mode 100644 pkgs/tools/misc/haste-client/Gemfile
 delete mode 100644 pkgs/tools/misc/haste-client/Gemfile.lock
 delete mode 100644 pkgs/tools/misc/haste-client/default.nix
 delete mode 100644 pkgs/tools/misc/haste-client/gemset.nix

diff --git a/pkgs/by-name/ha/haste-client/Gemfile b/pkgs/by-name/ha/haste-client/Gemfile
new file mode 100644
index 000000000000..06dd69c0179e
--- /dev/null
+++ b/pkgs/by-name/ha/haste-client/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'haste'
diff --git a/pkgs/by-name/ha/haste-client/Gemfile.lock b/pkgs/by-name/ha/haste-client/Gemfile.lock
new file mode 100644
index 000000000000..3f395ed9ef82
--- /dev/null
+++ b/pkgs/by-name/ha/haste-client/Gemfile.lock
@@ -0,0 +1,19 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    faraday (0.17.3)
+      multipart-post (>= 1.2, < 3)
+    haste (0.2.3)
+      faraday (~> 0.9)
+      json
+    json (2.5.1)
+    multipart-post (2.1.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  haste
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/ha/haste-client/gemset.nix b/pkgs/by-name/ha/haste-client/gemset.nix
new file mode 100644
index 000000000000..91d95d217ffc
--- /dev/null
+++ b/pkgs/by-name/ha/haste-client/gemset.nix
@@ -0,0 +1,653 @@
+{
+  faraday = {
+    dependencies = [ "multipart-post" ];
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
+      sha256 = "13aghksmni2sl15y7wfpx6k5l3lfd8j9gdyqi6cbw6jgc7bqyyn2";
+      type = "gem";
+    };
+    version = "0.17.3";
+  };
+  haste = {
+    dependencies = [
+      "faraday"
+      "json"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jaq0kvlxwvd0jq9pl707saqnaaal3dis13mqwfjbj121gr4hq4q";
+      type = "gem";
+    };
+    version = "0.2.3";
+  };
+  json = {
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
+      sha256 = "0lrirj0gw420kw71bjjlqkqhqbrplla61gbv1jzgsz6bv90qr3ci";
+      type = "gem";
+    };
+    version = "2.5.1";
+  };
+  multipart-post = {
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
+      sha256 = "1zgw9zlwh2a6i1yvhhc4a84ry1hv824d6g2iw2chs3k5aylpmpfj";
+      type = "gem";
+    };
+    version = "2.1.1";
+  };
+}
diff --git a/pkgs/by-name/ha/haste-client/package.nix b/pkgs/by-name/ha/haste-client/package.nix
new file mode 100644
index 000000000000..9cd9e3c91980
--- /dev/null
+++ b/pkgs/by-name/ha/haste-client/package.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  bundlerApp,
+}:
+
+bundlerApp {
+  pname = "haste";
+  gemdir = ./.;
+  exes = [ "haste" ];
+
+  meta = {
+    description = "Command line interface to the AnyStyle Parser and Finder";
+    homepage = "https://rubygems.org/gems/haste";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "haste";
+  };
+}
diff --git a/pkgs/tools/misc/haste-client/Gemfile b/pkgs/tools/misc/haste-client/Gemfile
deleted file mode 100644
index 06dd69c0179e..000000000000
--- a/pkgs/tools/misc/haste-client/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'haste'
diff --git a/pkgs/tools/misc/haste-client/Gemfile.lock b/pkgs/tools/misc/haste-client/Gemfile.lock
deleted file mode 100644
index 3f395ed9ef82..000000000000
--- a/pkgs/tools/misc/haste-client/Gemfile.lock
+++ /dev/null
@@ -1,19 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    faraday (0.17.3)
-      multipart-post (>= 1.2, < 3)
-    haste (0.2.3)
-      faraday (~> 0.9)
-      json
-    json (2.5.1)
-    multipart-post (2.1.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  haste
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/misc/haste-client/default.nix b/pkgs/tools/misc/haste-client/default.nix
deleted file mode 100644
index 9cd9e3c91980..000000000000
--- a/pkgs/tools/misc/haste-client/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  lib,
-  bundlerApp,
-}:
-
-bundlerApp {
-  pname = "haste";
-  gemdir = ./.;
-  exes = [ "haste" ];
-
-  meta = {
-    description = "Command line interface to the AnyStyle Parser and Finder";
-    homepage = "https://rubygems.org/gems/haste";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    mainProgram = "haste";
-  };
-}
diff --git a/pkgs/tools/misc/haste-client/gemset.nix b/pkgs/tools/misc/haste-client/gemset.nix
deleted file mode 100644
index 91d95d217ffc..000000000000
--- a/pkgs/tools/misc/haste-client/gemset.nix
+++ /dev/null
@@ -1,653 +0,0 @@
-{
-  faraday = {
-    dependencies = [ "multipart-post" ];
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
-      sha256 = "13aghksmni2sl15y7wfpx6k5l3lfd8j9gdyqi6cbw6jgc7bqyyn2";
-      type = "gem";
-    };
-    version = "0.17.3";
-  };
-  haste = {
-    dependencies = [
-      "faraday"
-      "json"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0jaq0kvlxwvd0jq9pl707saqnaaal3dis13mqwfjbj121gr4hq4q";
-      type = "gem";
-    };
-    version = "0.2.3";
-  };
-  json = {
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
-      sha256 = "0lrirj0gw420kw71bjjlqkqhqbrplla61gbv1jzgsz6bv90qr3ci";
-      type = "gem";
-    };
-    version = "2.5.1";
-  };
-  multipart-post = {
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
-      sha256 = "1zgw9zlwh2a6i1yvhhc4a84ry1hv824d6g2iw2chs3k5aylpmpfj";
-      type = "gem";
-    };
-    version = "2.1.1";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a3f513ea81c..28c5458210f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2337,8 +2337,6 @@ with pkgs;
 
   hassil = with python3Packages; toPythonApplication hassil;
 
-  haste-client = callPackage ../tools/misc/haste-client { };
-
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
   hdf5 = callPackage ../tools/misc/hdf5 {
