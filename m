From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] bundler-audit: migrate to by-name
Date: Sun, 25 Oct 2026 02:02:48 +0000
Message-ID: <578599.patch.84344113b8fe@nixpkgs.nixlore.dev>
In-Reply-To: <578599@nixpkgs.nixlore.dev>
References: <578599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578599/commits/84344113b8fedebbeb286108a3c13b36ea677537
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bundler-audit/Gemfile         |  2 ++
 pkgs/by-name/bu/bundler-audit/Gemfile.lock    | 16 +++++++++
 pkgs/by-name/bu/bundler-audit/gemset.nix      | 23 ++++++++++++
 pkgs/by-name/bu/bundler-audit/package.nix     | 35 +++++++++++++++++++
 pkgs/tools/security/bundler-audit/Gemfile     |  2 --
 .../tools/security/bundler-audit/Gemfile.lock | 16 ---------
 pkgs/tools/security/bundler-audit/default.nix | 35 -------------------
 pkgs/tools/security/bundler-audit/gemset.nix  | 23 ------------
 pkgs/top-level/all-packages.nix               |  2 --
 9 files changed, 76 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/bu/bundler-audit/Gemfile
 create mode 100644 pkgs/by-name/bu/bundler-audit/Gemfile.lock
 create mode 100644 pkgs/by-name/bu/bundler-audit/gemset.nix
 create mode 100644 pkgs/by-name/bu/bundler-audit/package.nix
 delete mode 100644 pkgs/tools/security/bundler-audit/Gemfile
 delete mode 100644 pkgs/tools/security/bundler-audit/Gemfile.lock
 delete mode 100644 pkgs/tools/security/bundler-audit/default.nix
 delete mode 100644 pkgs/tools/security/bundler-audit/gemset.nix

diff --git a/pkgs/by-name/bu/bundler-audit/Gemfile b/pkgs/by-name/bu/bundler-audit/Gemfile
new file mode 100644
index 000000000000..f9fb0e329bd4
--- /dev/null
+++ b/pkgs/by-name/bu/bundler-audit/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'bundler-audit'
diff --git a/pkgs/by-name/bu/bundler-audit/Gemfile.lock b/pkgs/by-name/bu/bundler-audit/Gemfile.lock
new file mode 100644
index 000000000000..65b5974ba283
--- /dev/null
+++ b/pkgs/by-name/bu/bundler-audit/Gemfile.lock
@@ -0,0 +1,16 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    bundler-audit (0.9.2)
+      bundler (>= 1.2.0, < 3)
+      thor (~> 1.0)
+    thor (1.3.2)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  bundler-audit
+
+BUNDLED WITH
+   2.6.2
diff --git a/pkgs/by-name/bu/bundler-audit/gemset.nix b/pkgs/by-name/bu/bundler-audit/gemset.nix
new file mode 100644
index 000000000000..9901d5bbb413
--- /dev/null
+++ b/pkgs/by-name/bu/bundler-audit/gemset.nix
@@ -0,0 +1,23 @@
+{
+  bundler-audit = {
+    dependencies = [ "thor" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0j0h5cgnzk0ms17ssjkzfzwz65ggrs3lsp53a1j46p4616m1s1bk";
+      type = "gem";
+    };
+    version = "0.9.2";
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
+}
diff --git a/pkgs/by-name/bu/bundler-audit/package.nix b/pkgs/by-name/bu/bundler-audit/package.nix
new file mode 100644
index 000000000000..b56b9046849c
--- /dev/null
+++ b/pkgs/by-name/bu/bundler-audit/package.nix
@@ -0,0 +1,35 @@
+{
+  bundlerEnv,
+  ruby,
+  lib,
+  bundlerUpdateScript,
+}:
+
+bundlerEnv rec {
+  pname = "bundler-audit";
+  version = (import ./gemset.nix).bundler-audit.version;
+
+  inherit ruby;
+  gemdir = ./.;
+
+  passthru.updateScript = bundlerUpdateScript "bundler-audit";
+
+  meta = {
+    description = "Patch-level verification for Bundler";
+    longDescription = ''
+      Features:
+      - Checks for vulnerable versions of gems in Gemfile.lock.
+      - Checks for insecure gem sources (http://).
+      - Allows ignoring certain advisories that have been manually worked around.
+      - Prints advisory information.
+      - Does not require a network connection.
+    '';
+    homepage = "https://github.com/rubysec/bundler-audit";
+    changelog = "https://github.com/rubysec/bundler-audit/blob/v${version}/ChangeLog.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      nicknovitski
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/security/bundler-audit/Gemfile b/pkgs/tools/security/bundler-audit/Gemfile
deleted file mode 100644
index f9fb0e329bd4..000000000000
--- a/pkgs/tools/security/bundler-audit/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'bundler-audit'
diff --git a/pkgs/tools/security/bundler-audit/Gemfile.lock b/pkgs/tools/security/bundler-audit/Gemfile.lock
deleted file mode 100644
index 65b5974ba283..000000000000
--- a/pkgs/tools/security/bundler-audit/Gemfile.lock
+++ /dev/null
@@ -1,16 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    bundler-audit (0.9.2)
-      bundler (>= 1.2.0, < 3)
-      thor (~> 1.0)
-    thor (1.3.2)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  bundler-audit
-
-BUNDLED WITH
-   2.6.2
diff --git a/pkgs/tools/security/bundler-audit/default.nix b/pkgs/tools/security/bundler-audit/default.nix
deleted file mode 100644
index b56b9046849c..000000000000
--- a/pkgs/tools/security/bundler-audit/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  bundlerEnv,
-  ruby,
-  lib,
-  bundlerUpdateScript,
-}:
-
-bundlerEnv rec {
-  pname = "bundler-audit";
-  version = (import ./gemset.nix).bundler-audit.version;
-
-  inherit ruby;
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "bundler-audit";
-
-  meta = {
-    description = "Patch-level verification for Bundler";
-    longDescription = ''
-      Features:
-      - Checks for vulnerable versions of gems in Gemfile.lock.
-      - Checks for insecure gem sources (http://).
-      - Allows ignoring certain advisories that have been manually worked around.
-      - Prints advisory information.
-      - Does not require a network connection.
-    '';
-    homepage = "https://github.com/rubysec/bundler-audit";
-    changelog = "https://github.com/rubysec/bundler-audit/blob/v${version}/ChangeLog.md";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      nicknovitski
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/bundler-audit/gemset.nix b/pkgs/tools/security/bundler-audit/gemset.nix
deleted file mode 100644
index 9901d5bbb413..000000000000
--- a/pkgs/tools/security/bundler-audit/gemset.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  bundler-audit = {
-    dependencies = [ "thor" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0j0h5cgnzk0ms17ssjkzfzwz65ggrs3lsp53a1j46p4616m1s1bk";
-      type = "gem";
-    };
-    version = "0.9.2";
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
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 141a57aa9048..9b989fde57bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4434,8 +4434,6 @@ with pkgs;
   bundlerApp = callPackage ../development/ruby-modules/bundler-app { };
   bundlerUpdateScript = callPackage ../development/ruby-modules/bundler-update-script { };
 
-  bundler-audit = callPackage ../tools/security/bundler-audit { };
-
   solargraph = rubyPackages.solargraph;
 
   inherit
