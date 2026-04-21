From: "Parth Kalgaonkar" <parthkalgaoooonkar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flgen: init at 0.22.0
Date: Tue, 21 Apr 2026 23:19:06 +0000
Message-ID: <512220.patch.f8501a610a1b@nixpkgs.nixlore.dev>
In-Reply-To: <512220@nixpkgs.nixlore.dev>
References: <512220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512220/commits/f8501a610a1b697c7041e55d33d30e538475c1eb
X-GitHub-Login: parthkalgaonkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flgen/Gemfile      |  3 +++
 pkgs/by-name/fl/flgen/Gemfile.lock | 17 +++++++++++++++++
 pkgs/by-name/fl/flgen/gemset.nix   | 12 ++++++++++++
 pkgs/by-name/fl/flgen/package.nix  | 26 ++++++++++++++++++++++++++
 4 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/fl/flgen/Gemfile
 create mode 100644 pkgs/by-name/fl/flgen/Gemfile.lock
 create mode 100644 pkgs/by-name/fl/flgen/gemset.nix
 create mode 100644 pkgs/by-name/fl/flgen/package.nix

diff --git a/pkgs/by-name/fl/flgen/Gemfile b/pkgs/by-name/fl/flgen/Gemfile
new file mode 100644
index 000000000000..231c39b2b84a
--- /dev/null
+++ b/pkgs/by-name/fl/flgen/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org' do
+  gem 'flgen', '0.22.0'
+end
diff --git a/pkgs/by-name/fl/flgen/Gemfile.lock b/pkgs/by-name/fl/flgen/Gemfile.lock
new file mode 100644
index 000000000000..2f974774ace2
--- /dev/null
+++ b/pkgs/by-name/fl/flgen/Gemfile.lock
@@ -0,0 +1,17 @@
+GEM
+  specs:
+
+GEM
+  remote: https://rubygems.org/
+  specs:
+    flgen (0.22.0)
+
+PLATFORMS
+  ruby
+  x86_64-linux
+
+DEPENDENCIES
+  flgen (= 0.22.0)!
+
+BUNDLED WITH
+   2.7.2
diff --git a/pkgs/by-name/fl/flgen/gemset.nix b/pkgs/by-name/fl/flgen/gemset.nix
new file mode 100644
index 000000000000..f2fcb7c0bf3f
--- /dev/null
+++ b/pkgs/by-name/fl/flgen/gemset.nix
@@ -0,0 +1,12 @@
+{
+  flgen = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vzbljhx237hbi8lklrlgvg1gscs2mxshw76wgv9nsg7wdaikmkm";
+      type = "gem";
+    };
+    version = "0.22.0";
+  };
+}
diff --git a/pkgs/by-name/fl/flgen/package.nix b/pkgs/by-name/fl/flgen/package.nix
new file mode 100644
index 000000000000..4f92db6d4fc9
--- /dev/null
+++ b/pkgs/by-name/fl/flgen/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  bundlerApp,
+}:
+
+bundlerApp {
+  pname = "flgen";
+  gemdir = ./.;
+  exes = [ "flgen" ];
+
+  meta = {
+    description = "Filelist generator";
+    longDescription = ''
+      FLGen provides a DSL to write filelists and generator tool to generate a
+      filelist which is given to EDA tools.
+    '';
+    homepage = "https://github.com/pezy-computing/flgen";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.parthkalgaonkar ];
+  };
+
+  passthru = {
+    strictDeps = true;
+    __structuredAttrs = true;
+  };
+}
