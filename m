From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceedling: move to by-name
Date: Sun, 20 Sep 2026 13:24:28 +0000
Message-ID: <565237.patch.736253ae1f7a@nixpkgs.nixlore.dev>
In-Reply-To: <565237@nixpkgs.nixlore.dev>
References: <565237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565237/commits/736253ae1f7af024085fce84704606ae75e37c9d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ce/ceedling/Gemfile             |  2 +
 pkgs/by-name/ce/ceedling/Gemfile.lock        | 29 ++++++
 pkgs/by-name/ce/ceedling/gemset.nix          | 92 ++++++++++++++++++++
 pkgs/by-name/ce/ceedling/package.nix         | 19 ++++
 pkgs/development/tools/ceedling/Gemfile      |  2 -
 pkgs/development/tools/ceedling/Gemfile.lock | 29 ------
 pkgs/development/tools/ceedling/default.nix  | 19 ----
 pkgs/development/tools/ceedling/gemset.nix   | 92 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 9 files changed, 142 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/by-name/ce/ceedling/Gemfile
 create mode 100644 pkgs/by-name/ce/ceedling/Gemfile.lock
 create mode 100644 pkgs/by-name/ce/ceedling/gemset.nix
 create mode 100644 pkgs/by-name/ce/ceedling/package.nix
 delete mode 100644 pkgs/development/tools/ceedling/Gemfile
 delete mode 100644 pkgs/development/tools/ceedling/Gemfile.lock
 delete mode 100644 pkgs/development/tools/ceedling/default.nix
 delete mode 100644 pkgs/development/tools/ceedling/gemset.nix

diff --git a/pkgs/by-name/ce/ceedling/Gemfile b/pkgs/by-name/ce/ceedling/Gemfile
new file mode 100644
index 000000000000..01d6e98e76aa
--- /dev/null
+++ b/pkgs/by-name/ce/ceedling/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'ceedling'
diff --git a/pkgs/by-name/ce/ceedling/Gemfile.lock b/pkgs/by-name/ce/ceedling/Gemfile.lock
new file mode 100644
index 000000000000..e7a6b7c7082c
--- /dev/null
+++ b/pkgs/by-name/ce/ceedling/Gemfile.lock
@@ -0,0 +1,29 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    ceedling (1.0.1)
+      constructor (~> 2)
+      deep_merge (~> 1.2)
+      diy (~> 1.1)
+      rake (>= 12, < 14)
+      thor (~> 1.3)
+      unicode-display_width (~> 3.1)
+    constructor (2.0.0)
+    deep_merge (1.2.2)
+    diy (1.1.2)
+      constructor (>= 1.0.0)
+    rake (13.2.1)
+    thor (1.3.2)
+    unicode-display_width (3.1.4)
+      unicode-emoji (~> 4.0, >= 4.0.4)
+    unicode-emoji (4.0.4)
+
+PLATFORMS
+  ruby
+  x86_64-linux
+
+DEPENDENCIES
+  ceedling
+
+BUNDLED WITH
+   2.5.9
diff --git a/pkgs/by-name/ce/ceedling/gemset.nix b/pkgs/by-name/ce/ceedling/gemset.nix
new file mode 100644
index 000000000000..6c5566eb12e7
--- /dev/null
+++ b/pkgs/by-name/ce/ceedling/gemset.nix
@@ -0,0 +1,92 @@
+{
+  ceedling = {
+    dependencies = [
+      "constructor"
+      "deep_merge"
+      "diy"
+      "rake"
+      "thor"
+      "unicode-display_width"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05iacl7p408b4p47khhvpp9hf00smb70x1qj8xmw50mdq2vng6gn";
+      type = "gem";
+    };
+    version = "1.0.1";
+  };
+  constructor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "02qmp08kcvi5dkz3lxm5yck9msfwfx1msvrrz9d6z4klc14q889y";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  deep_merge = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0fjn4civid68a3zxnbgyjj6krs3l30dy8b4djpg6fpzrsyix7kl3";
+      type = "gem";
+    };
+    version = "1.2.2";
+  };
+  diy = {
+    dependencies = [ "constructor" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1gsgx4fi8yzjzafgsqcyjrj4wd8l0j07kkcp7w9pbfw7ay3glm79";
+      type = "gem";
+    };
+    version = "1.1.2";
+  };
+  rake = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
+      type = "gem";
+    };
+    version = "13.2.1";
+  };
+  thor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nmymd86a0vb39pzj2cwv57avdrl6pl3lf5bsz58q594kqxjkw7f";
+      type = "gem";
+    };
+    version = "1.3.2";
+  };
+  unicode-display_width = {
+    dependencies = [ "unicode-emoji" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1has87asspm6m9wgqas8ghhhwyf2i1yqrqgrkv47xw7jq3qjmbwc";
+      type = "gem";
+    };
+    version = "3.1.4";
+  };
+  unicode-emoji = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ajk6rngypm3chvl6r0vwv36q1931fjqaqhjjya81rakygvlwb1c";
+      type = "gem";
+    };
+    version = "4.0.4";
+  };
+}
diff --git a/pkgs/by-name/ce/ceedling/package.nix b/pkgs/by-name/ce/ceedling/package.nix
new file mode 100644
index 000000000000..7146dabc440b
--- /dev/null
+++ b/pkgs/by-name/ce/ceedling/package.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  bundlerApp,
+}:
+
+bundlerApp {
+  pname = "ceedling";
+  gemdir = ./.;
+  exes = [ "ceedling" ];
+
+  meta = {
+    description = "Build system for C projects that is something of an extension around Ruby's Rake";
+    homepage = "https://www.throwtheswitch.org/ceedling";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.rlwrnc ];
+    mainProgram = "ceedling";
+  };
+}
diff --git a/pkgs/development/tools/ceedling/Gemfile b/pkgs/development/tools/ceedling/Gemfile
deleted file mode 100644
index 01d6e98e76aa..000000000000
--- a/pkgs/development/tools/ceedling/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'ceedling'
diff --git a/pkgs/development/tools/ceedling/Gemfile.lock b/pkgs/development/tools/ceedling/Gemfile.lock
deleted file mode 100644
index e7a6b7c7082c..000000000000
--- a/pkgs/development/tools/ceedling/Gemfile.lock
+++ /dev/null
@@ -1,29 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    ceedling (1.0.1)
-      constructor (~> 2)
-      deep_merge (~> 1.2)
-      diy (~> 1.1)
-      rake (>= 12, < 14)
-      thor (~> 1.3)
-      unicode-display_width (~> 3.1)
-    constructor (2.0.0)
-    deep_merge (1.2.2)
-    diy (1.1.2)
-      constructor (>= 1.0.0)
-    rake (13.2.1)
-    thor (1.3.2)
-    unicode-display_width (3.1.4)
-      unicode-emoji (~> 4.0, >= 4.0.4)
-    unicode-emoji (4.0.4)
-
-PLATFORMS
-  ruby
-  x86_64-linux
-
-DEPENDENCIES
-  ceedling
-
-BUNDLED WITH
-   2.5.9
diff --git a/pkgs/development/tools/ceedling/default.nix b/pkgs/development/tools/ceedling/default.nix
deleted file mode 100644
index 7146dabc440b..000000000000
--- a/pkgs/development/tools/ceedling/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  lib,
-  bundlerApp,
-}:
-
-bundlerApp {
-  pname = "ceedling";
-  gemdir = ./.;
-  exes = [ "ceedling" ];
-
-  meta = {
-    description = "Build system for C projects that is something of an extension around Ruby's Rake";
-    homepage = "https://www.throwtheswitch.org/ceedling";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.rlwrnc ];
-    mainProgram = "ceedling";
-  };
-}
diff --git a/pkgs/development/tools/ceedling/gemset.nix b/pkgs/development/tools/ceedling/gemset.nix
deleted file mode 100644
index 6c5566eb12e7..000000000000
--- a/pkgs/development/tools/ceedling/gemset.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  ceedling = {
-    dependencies = [
-      "constructor"
-      "deep_merge"
-      "diy"
-      "rake"
-      "thor"
-      "unicode-display_width"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "05iacl7p408b4p47khhvpp9hf00smb70x1qj8xmw50mdq2vng6gn";
-      type = "gem";
-    };
-    version = "1.0.1";
-  };
-  constructor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "02qmp08kcvi5dkz3lxm5yck9msfwfx1msvrrz9d6z4klc14q889y";
-      type = "gem";
-    };
-    version = "2.0.0";
-  };
-  deep_merge = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0fjn4civid68a3zxnbgyjj6krs3l30dy8b4djpg6fpzrsyix7kl3";
-      type = "gem";
-    };
-    version = "1.2.2";
-  };
-  diy = {
-    dependencies = [ "constructor" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1gsgx4fi8yzjzafgsqcyjrj4wd8l0j07kkcp7w9pbfw7ay3glm79";
-      type = "gem";
-    };
-    version = "1.1.2";
-  };
-  rake = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17850wcwkgi30p7yqh60960ypn7yibacjjha0av78zaxwvd3ijs6";
-      type = "gem";
-    };
-    version = "13.2.1";
-  };
-  thor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1nmymd86a0vb39pzj2cwv57avdrl6pl3lf5bsz58q594kqxjkw7f";
-      type = "gem";
-    };
-    version = "1.3.2";
-  };
-  unicode-display_width = {
-    dependencies = [ "unicode-emoji" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1has87asspm6m9wgqas8ghhhwyf2i1yqrqgrkv47xw7jq3qjmbwc";
-      type = "gem";
-    };
-    version = "3.1.4";
-  };
-  unicode-emoji = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0ajk6rngypm3chvl6r0vwv36q1931fjqaqhjjya81rakygvlwb1c";
-      type = "gem";
-    };
-    version = "4.0.4";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a3c07f57a1a..3d81044bcfb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5408,8 +5408,6 @@ with pkgs;
 
   ormolu = lib.getBin (haskell.lib.compose.justStaticExecutables haskellPackages.ormolu);
 
-  ceedling = callPackage ../development/tools/ceedling { };
-
   celt = callPackage ../development/libraries/celt { };
   celt_0_7 = callPackage ../development/libraries/celt/0.7.nix { };
   celt_0_5_1 = callPackage ../development/libraries/celt/0.5.1.nix { };
