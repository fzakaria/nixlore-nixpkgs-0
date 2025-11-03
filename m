From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _3llo: migrate to by-name
Date: Mon, 03 Nov 2025 15:53:05 +0000
Message-ID: <458139.patch.74432d9de5fb@nixpkgs.nixlore.dev>
In-Reply-To: <458139@nixpkgs.nixlore.dev>
References: <458139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458139/commits/74432d9de5fb1d1899500eaabaafad5aed2d87af
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3llo/Gemfile      |  2 +
 pkgs/by-name/_3/_3llo/Gemfile.lock | 27 +++++++++
 pkgs/by-name/_3/_3llo/gemset.nix   | 93 ++++++++++++++++++++++++++++++
 pkgs/by-name/_3/_3llo/package.nix  | 16 +++++
 pkgs/tools/misc/3llo/Gemfile       |  2 -
 pkgs/tools/misc/3llo/Gemfile.lock  | 27 ---------
 pkgs/tools/misc/3llo/default.nix   | 16 -----
 pkgs/tools/misc/3llo/gemset.nix    | 93 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 -
 9 files changed, 138 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/_3/_3llo/Gemfile
 create mode 100644 pkgs/by-name/_3/_3llo/Gemfile.lock
 create mode 100644 pkgs/by-name/_3/_3llo/gemset.nix
 create mode 100644 pkgs/by-name/_3/_3llo/package.nix
 delete mode 100644 pkgs/tools/misc/3llo/Gemfile
 delete mode 100644 pkgs/tools/misc/3llo/Gemfile.lock
 delete mode 100644 pkgs/tools/misc/3llo/default.nix
 delete mode 100644 pkgs/tools/misc/3llo/gemset.nix

diff --git a/pkgs/by-name/_3/_3llo/Gemfile b/pkgs/by-name/_3/_3llo/Gemfile
new file mode 100644
index 000000000000..7ad7c5aab15a
--- /dev/null
+++ b/pkgs/by-name/_3/_3llo/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem '3llo', '1.3.1'
diff --git a/pkgs/by-name/_3/_3llo/Gemfile.lock b/pkgs/by-name/_3/_3llo/Gemfile.lock
new file mode 100644
index 000000000000..76926d648aff
--- /dev/null
+++ b/pkgs/by-name/_3/_3llo/Gemfile.lock
@@ -0,0 +1,27 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    3llo (1.3.1)
+      tty-prompt (~> 0.20)
+    pastel (0.8.0)
+      tty-color (~> 0.5)
+    tty-color (0.6.0)
+    tty-cursor (0.7.1)
+    tty-prompt (0.23.1)
+      pastel (~> 0.8)
+      tty-reader (~> 0.8)
+    tty-reader (0.9.0)
+      tty-cursor (~> 0.7)
+      tty-screen (~> 0.8)
+      wisper (~> 2.0)
+    tty-screen (0.8.1)
+    wisper (2.0.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  3llo (= 1.3.1)
+
+BUNDLED WITH
+   2.2.33
diff --git a/pkgs/by-name/_3/_3llo/gemset.nix b/pkgs/by-name/_3/_3llo/gemset.nix
new file mode 100644
index 000000000000..dc13928c4b9d
--- /dev/null
+++ b/pkgs/by-name/_3/_3llo/gemset.nix
@@ -0,0 +1,93 @@
+{
+  "3llo" = {
+    dependencies = [ "tty-prompt" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1w327skga2lpq9rbqqxy6w1r6k9k1l8prk5wmzrycvydn1wp7jk2";
+      type = "gem";
+    };
+    version = "1.3.1";
+  };
+  pastel = {
+    dependencies = [ "tty-color" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0xash2gj08dfjvq4hy6l1z22s5v30fhizwgs10d6nviggpxsj7a8";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
+  tty-color = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0aik4kmhwwrmkysha7qibi2nyzb4c8kp42bd5vxnf8sf7b53g73g";
+      type = "gem";
+    };
+    version = "0.6.0";
+  };
+  tty-cursor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0j5zw041jgkmn605ya1zc151bxgxl6v192v2i26qhxx7ws2l2lvr";
+      type = "gem";
+    };
+    version = "0.7.1";
+  };
+  tty-prompt = {
+    dependencies = [
+      "pastel"
+      "tty-reader"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1j4y8ik82azjxshgd4i1v4wwhsv3g9cngpygxqkkz69qaa8cxnzw";
+      type = "gem";
+    };
+    version = "0.23.1";
+  };
+  tty-reader = {
+    dependencies = [
+      "tty-cursor"
+      "tty-screen"
+      "wisper"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1cf2k7w7d84hshg4kzrjvk9pkyc2g1m3nx2n1rpmdcf0hp4p4af6";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  tty-screen = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "18jr6s1cg8yb26wzkqa6874q0z93rq0y5aw092kdqazk71y6a235";
+      type = "gem";
+    };
+    version = "0.8.1";
+  };
+  wisper = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1rpsi0ziy78cj82sbyyywby4d0aw0a5q84v65qd28vqn79fbq5yf";
+      type = "gem";
+    };
+    version = "2.0.1";
+  };
+}
diff --git a/pkgs/by-name/_3/_3llo/package.nix b/pkgs/by-name/_3/_3llo/package.nix
new file mode 100644
index 000000000000..45c1e633d050
--- /dev/null
+++ b/pkgs/by-name/_3/_3llo/package.nix
@@ -0,0 +1,16 @@
+{ lib, bundlerApp }:
+
+bundlerApp {
+  pname = "3llo";
+
+  gemdir = ./.;
+
+  exes = [ "3llo" ];
+
+  meta = with lib; {
+    description = "Trello interactive CLI on terminal";
+    license = licenses.mit;
+    homepage = "https://github.com/qcam/3llo";
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/misc/3llo/Gemfile b/pkgs/tools/misc/3llo/Gemfile
deleted file mode 100644
index 7ad7c5aab15a..000000000000
--- a/pkgs/tools/misc/3llo/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem '3llo', '1.3.1'
diff --git a/pkgs/tools/misc/3llo/Gemfile.lock b/pkgs/tools/misc/3llo/Gemfile.lock
deleted file mode 100644
index 76926d648aff..000000000000
--- a/pkgs/tools/misc/3llo/Gemfile.lock
+++ /dev/null
@@ -1,27 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    3llo (1.3.1)
-      tty-prompt (~> 0.20)
-    pastel (0.8.0)
-      tty-color (~> 0.5)
-    tty-color (0.6.0)
-    tty-cursor (0.7.1)
-    tty-prompt (0.23.1)
-      pastel (~> 0.8)
-      tty-reader (~> 0.8)
-    tty-reader (0.9.0)
-      tty-cursor (~> 0.7)
-      tty-screen (~> 0.8)
-      wisper (~> 2.0)
-    tty-screen (0.8.1)
-    wisper (2.0.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  3llo (= 1.3.1)
-
-BUNDLED WITH
-   2.2.33
diff --git a/pkgs/tools/misc/3llo/default.nix b/pkgs/tools/misc/3llo/default.nix
deleted file mode 100644
index 45c1e633d050..000000000000
--- a/pkgs/tools/misc/3llo/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ lib, bundlerApp }:
-
-bundlerApp {
-  pname = "3llo";
-
-  gemdir = ./.;
-
-  exes = [ "3llo" ];
-
-  meta = with lib; {
-    description = "Trello interactive CLI on terminal";
-    license = licenses.mit;
-    homepage = "https://github.com/qcam/3llo";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/tools/misc/3llo/gemset.nix b/pkgs/tools/misc/3llo/gemset.nix
deleted file mode 100644
index dc13928c4b9d..000000000000
--- a/pkgs/tools/misc/3llo/gemset.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  "3llo" = {
-    dependencies = [ "tty-prompt" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1w327skga2lpq9rbqqxy6w1r6k9k1l8prk5wmzrycvydn1wp7jk2";
-      type = "gem";
-    };
-    version = "1.3.1";
-  };
-  pastel = {
-    dependencies = [ "tty-color" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0xash2gj08dfjvq4hy6l1z22s5v30fhizwgs10d6nviggpxsj7a8";
-      type = "gem";
-    };
-    version = "0.8.0";
-  };
-  tty-color = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0aik4kmhwwrmkysha7qibi2nyzb4c8kp42bd5vxnf8sf7b53g73g";
-      type = "gem";
-    };
-    version = "0.6.0";
-  };
-  tty-cursor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0j5zw041jgkmn605ya1zc151bxgxl6v192v2i26qhxx7ws2l2lvr";
-      type = "gem";
-    };
-    version = "0.7.1";
-  };
-  tty-prompt = {
-    dependencies = [
-      "pastel"
-      "tty-reader"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1j4y8ik82azjxshgd4i1v4wwhsv3g9cngpygxqkkz69qaa8cxnzw";
-      type = "gem";
-    };
-    version = "0.23.1";
-  };
-  tty-reader = {
-    dependencies = [
-      "tty-cursor"
-      "tty-screen"
-      "wisper"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1cf2k7w7d84hshg4kzrjvk9pkyc2g1m3nx2n1rpmdcf0hp4p4af6";
-      type = "gem";
-    };
-    version = "0.9.0";
-  };
-  tty-screen = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "18jr6s1cg8yb26wzkqa6874q0z93rq0y5aw092kdqazk71y6a235";
-      type = "gem";
-    };
-    version = "0.8.1";
-  };
-  wisper = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1rpsi0ziy78cj82sbyyywby4d0aw0a5q84v65qd28vqn79fbq5yf";
-      type = "gem";
-    };
-    version = "2.0.1";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10362b1780b1..643d53c839fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -966,8 +966,6 @@ with pkgs;
 
   ### TOOLS
 
-  _3llo = callPackage ../tools/misc/3llo { };
-
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
   acquire = with python3Packages; toPythonApplication acquire;
