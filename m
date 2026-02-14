From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] license_finder: migrate to by-name
Date: Sat, 14 Feb 2026 15:28:02 +0000
Message-ID: <490421.patch.3fd6b37139a6@nixpkgs.nixlore.dev>
In-Reply-To: <490421@nixpkgs.nixlore.dev>
References: <490421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490421/commits/3fd6b37139a61c330c15ea8f4bab1d67bc10486c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/license_finder/Gemfile        |  2 +
 pkgs/by-name/li/license_finder/Gemfile.lock   | 26 ++++++
 pkgs/by-name/li/license_finder/gemset.nix     | 80 +++++++++++++++++++
 pkgs/by-name/li/license_finder/package.nix    | 23 ++++++
 pkgs/development/tools/license_finder/Gemfile |  2 -
 .../tools/license_finder/Gemfile.lock         | 26 ------
 .../tools/license_finder/default.nix          | 23 ------
 .../tools/license_finder/gemset.nix           | 80 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 131 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/by-name/li/license_finder/Gemfile
 create mode 100644 pkgs/by-name/li/license_finder/Gemfile.lock
 create mode 100644 pkgs/by-name/li/license_finder/gemset.nix
 create mode 100644 pkgs/by-name/li/license_finder/package.nix
 delete mode 100644 pkgs/development/tools/license_finder/Gemfile
 delete mode 100644 pkgs/development/tools/license_finder/Gemfile.lock
 delete mode 100644 pkgs/development/tools/license_finder/default.nix
 delete mode 100644 pkgs/development/tools/license_finder/gemset.nix

diff --git a/pkgs/by-name/li/license_finder/Gemfile b/pkgs/by-name/li/license_finder/Gemfile
new file mode 100644
index 000000000000..0a936674240b
--- /dev/null
+++ b/pkgs/by-name/li/license_finder/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'license_finder'
diff --git a/pkgs/by-name/li/license_finder/Gemfile.lock b/pkgs/by-name/li/license_finder/Gemfile.lock
new file mode 100644
index 000000000000..9adea6fc73ff
--- /dev/null
+++ b/pkgs/by-name/li/license_finder/Gemfile.lock
@@ -0,0 +1,26 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    license_finder (7.0.1)
+      bundler
+      rubyzip (>= 1, < 3)
+      thor (~> 1.2)
+      tomlrb (>= 1.3, < 2.1)
+      with_env (= 1.1.0)
+      xml-simple (~> 1.1.9)
+    rexml (3.2.5)
+    rubyzip (2.3.2)
+    thor (1.2.1)
+    tomlrb (2.0.1)
+    with_env (1.1.0)
+    xml-simple (1.1.9)
+      rexml
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  license_finder
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/li/license_finder/gemset.nix b/pkgs/by-name/li/license_finder/gemset.nix
new file mode 100644
index 000000000000..fad868d54e4a
--- /dev/null
+++ b/pkgs/by-name/li/license_finder/gemset.nix
@@ -0,0 +1,80 @@
+{
+  license_finder = {
+    dependencies = [
+      "rubyzip"
+      "thor"
+      "tomlrb"
+      "with_env"
+      "xml-simple"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0sig4ifxzvcz3fwjnz93dpv61v6sxpmlknj5f8n112ragrbcj8hb";
+      type = "gem";
+    };
+    version = "7.0.1";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08ximcyfjy94pm1rhcx04ny1vx2sk0x4y185gzn86yfsbzwkng53";
+      type = "gem";
+    };
+    version = "3.2.5";
+  };
+  rubyzip = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0grps9197qyxakbpw02pda59v45lfgbgiyw48i0mq9f2bn9y6mrz";
+      type = "gem";
+    };
+    version = "2.3.2";
+  };
+  thor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0inl77jh4ia03jw3iqm5ipr76ghal3hyjrd6r8zqsswwvi9j2xdi";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  tomlrb = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0a83cb5xpyzlr651d46rk5xgq37s46hs9nfqy9baawzs31hm9k2g";
+      type = "gem";
+    };
+    version = "2.0.1";
+  };
+  with_env = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1r5ns064mbb99hf1dyxsk9183hznc5i7mn3bi86zka6dlvqf9csh";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  xml-simple = {
+    dependencies = [ "rexml" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0pb9plyl71mdbjr4kllfy53qx6g68ryxblmnq9dilvy837jk24fj";
+      type = "gem";
+    };
+    version = "1.1.9";
+  };
+}
diff --git a/pkgs/by-name/li/license_finder/package.nix b/pkgs/by-name/li/license_finder/package.nix
new file mode 100644
index 000000000000..2b3247c504df
--- /dev/null
+++ b/pkgs/by-name/li/license_finder/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  bundlerEnv,
+  bundlerUpdateScript,
+  ruby,
+}:
+
+bundlerEnv {
+  pname = "license_finder";
+
+  inherit ruby;
+  gemdir = ./.;
+
+  passthru.updateScript = bundlerUpdateScript "license_finder";
+
+  meta = {
+    description = "Find licenses for your project's dependencies";
+    homepage = "https://github.com/pivotal/licensefinder";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/license_finder/Gemfile b/pkgs/development/tools/license_finder/Gemfile
deleted file mode 100644
index 0a936674240b..000000000000
--- a/pkgs/development/tools/license_finder/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'license_finder'
diff --git a/pkgs/development/tools/license_finder/Gemfile.lock b/pkgs/development/tools/license_finder/Gemfile.lock
deleted file mode 100644
index 9adea6fc73ff..000000000000
--- a/pkgs/development/tools/license_finder/Gemfile.lock
+++ /dev/null
@@ -1,26 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    license_finder (7.0.1)
-      bundler
-      rubyzip (>= 1, < 3)
-      thor (~> 1.2)
-      tomlrb (>= 1.3, < 2.1)
-      with_env (= 1.1.0)
-      xml-simple (~> 1.1.9)
-    rexml (3.2.5)
-    rubyzip (2.3.2)
-    thor (1.2.1)
-    tomlrb (2.0.1)
-    with_env (1.1.0)
-    xml-simple (1.1.9)
-      rexml
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  license_finder
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/development/tools/license_finder/default.nix b/pkgs/development/tools/license_finder/default.nix
deleted file mode 100644
index 2b3247c504df..000000000000
--- a/pkgs/development/tools/license_finder/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  bundlerEnv,
-  bundlerUpdateScript,
-  ruby,
-}:
-
-bundlerEnv {
-  pname = "license_finder";
-
-  inherit ruby;
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "license_finder";
-
-  meta = {
-    description = "Find licenses for your project's dependencies";
-    homepage = "https://github.com/pivotal/licensefinder";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/license_finder/gemset.nix b/pkgs/development/tools/license_finder/gemset.nix
deleted file mode 100644
index fad868d54e4a..000000000000
--- a/pkgs/development/tools/license_finder/gemset.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  license_finder = {
-    dependencies = [
-      "rubyzip"
-      "thor"
-      "tomlrb"
-      "with_env"
-      "xml-simple"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0sig4ifxzvcz3fwjnz93dpv61v6sxpmlknj5f8n112ragrbcj8hb";
-      type = "gem";
-    };
-    version = "7.0.1";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "08ximcyfjy94pm1rhcx04ny1vx2sk0x4y185gzn86yfsbzwkng53";
-      type = "gem";
-    };
-    version = "3.2.5";
-  };
-  rubyzip = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0grps9197qyxakbpw02pda59v45lfgbgiyw48i0mq9f2bn9y6mrz";
-      type = "gem";
-    };
-    version = "2.3.2";
-  };
-  thor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0inl77jh4ia03jw3iqm5ipr76ghal3hyjrd6r8zqsswwvi9j2xdi";
-      type = "gem";
-    };
-    version = "1.2.1";
-  };
-  tomlrb = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0a83cb5xpyzlr651d46rk5xgq37s46hs9nfqy9baawzs31hm9k2g";
-      type = "gem";
-    };
-    version = "2.0.1";
-  };
-  with_env = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1r5ns064mbb99hf1dyxsk9183hznc5i7mn3bi86zka6dlvqf9csh";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  xml-simple = {
-    dependencies = [ "rexml" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0pb9plyl71mdbjr4kllfy53qx6g68ryxblmnq9dilvy837jk24fj";
-      type = "gem";
-    };
-    version = "1.1.9";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9aa1b9aca8b9..7f7c0c80be67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5831,8 +5831,6 @@ with pkgs;
 
   edb = libsForQt5.callPackage ../development/tools/misc/edb { };
 
-  license_finder = callPackage ../development/tools/license_finder { };
-
   # NOTE: Override and set useIcon = false to use Awk instead of Icon.
   fffuu = haskell.lib.compose.justStaticExecutables (
     haskellPackages.callPackage ../tools/misc/fffuu { }
