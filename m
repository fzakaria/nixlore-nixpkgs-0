From: "Fergus Collins" <git@ferguscollins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rubywarrior: init at gem 0.2.0
Date: Tue, 26 May 2026 06:59:28 +0000
Message-ID: <524339.patch.c44f42731387@nixpkgs.nixlore.dev>
In-Reply-To: <524339@nixpkgs.nixlore.dev>
References: <524339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524339/commits/c44f4273138711928d3c8753016019fad434dcac
X-GitHub-Login: ferguscollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubywarrior/Gemfile      |  5 ++++
 pkgs/by-name/ru/rubywarrior/Gemfile.lock | 16 +++++++++++
 pkgs/by-name/ru/rubywarrior/default.nix  |  5 ++++
 pkgs/by-name/ru/rubywarrior/gemset.nix   | 22 +++++++++++++++
 pkgs/by-name/ru/rubywarrior/package.nix  | 34 ++++++++++++++++++++++++
 5 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ru/rubywarrior/Gemfile
 create mode 100644 pkgs/by-name/ru/rubywarrior/Gemfile.lock
 create mode 100644 pkgs/by-name/ru/rubywarrior/default.nix
 create mode 100644 pkgs/by-name/ru/rubywarrior/gemset.nix
 create mode 100644 pkgs/by-name/ru/rubywarrior/package.nix

diff --git a/pkgs/by-name/ru/rubywarrior/Gemfile b/pkgs/by-name/ru/rubywarrior/Gemfile
new file mode 100644
index 000000000000..48735845e46d
--- /dev/null
+++ b/pkgs/by-name/ru/rubywarrior/Gemfile
@@ -0,0 +1,5 @@
+source "https://rubygems.org"
+
+gem "rubywarrior"
+gem "base64"
+
diff --git a/pkgs/by-name/ru/rubywarrior/Gemfile.lock b/pkgs/by-name/ru/rubywarrior/Gemfile.lock
new file mode 100644
index 000000000000..a4c2fa8a9b18
--- /dev/null
+++ b/pkgs/by-name/ru/rubywarrior/Gemfile.lock
@@ -0,0 +1,16 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    base64 (0.3.0)
+    rubywarrior (0.2.0)
+
+PLATFORMS
+  ruby
+  x86_64-linux
+
+DEPENDENCIES
+  base64
+  rubywarrior
+
+BUNDLED WITH
+   2.5.22
diff --git a/pkgs/by-name/ru/rubywarrior/default.nix b/pkgs/by-name/ru/rubywarrior/default.nix
new file mode 100644
index 000000000000..93e873217e7b
--- /dev/null
+++ b/pkgs/by-name/ru/rubywarrior/default.nix
@@ -0,0 +1,5 @@
+{
+  callPackage,
+}:
+
+callPackage ./package.nix { }
diff --git a/pkgs/by-name/ru/rubywarrior/gemset.nix b/pkgs/by-name/ru/rubywarrior/gemset.nix
new file mode 100644
index 000000000000..ab7bac8f3812
--- /dev/null
+++ b/pkgs/by-name/ru/rubywarrior/gemset.nix
@@ -0,0 +1,22 @@
+{
+  base64 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0yx9yn47a8lkfcjmigk79fykxvr80r4m1i35q82sxzynpbm7lcr7";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
+  rubywarrior = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0bpxvwgfz0pqfrr0pprpbkh9l8v2fac31klz0h3i77x00gr5fg5f";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+}
diff --git a/pkgs/by-name/ru/rubywarrior/package.nix b/pkgs/by-name/ru/rubywarrior/package.nix
new file mode 100644
index 000000000000..266faf5da591
--- /dev/null
+++ b/pkgs/by-name/ru/rubywarrior/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  ruby,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+(bundlerApp rec {
+  pname = "rubywarrior";
+
+  inherit ruby;
+
+  gemdir = ./.;
+
+  exes = [
+    pname
+  ];
+
+  passthru.updateScript = bundlerUpdateScript pname;
+
+  meta = with lib; {
+    description = "Game written in Ruby for learning Ruby.";
+    homepage = "https://github.com/ryanb/ruby-warrior";
+    license = licenses.mit;
+    maintainers = [ lib.maintainers.ferguscollins ];
+    mainProgram = pname;
+    platforms = platforms.unix;
+  };
+}).overrideAttrs
+  (_: {
+    # below 2 lines required for new packages
+    __structuredAttrs = true;
+    strictDeps = true;
+  })
