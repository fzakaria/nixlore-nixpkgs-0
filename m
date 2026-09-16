From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wifi-wand: init at 3.0.0
Date: Wed, 16 Sep 2026 08:12:01 +0000
Message-ID: <563809.patch.328a83378b1a@nixpkgs.nixlore.dev>
In-Reply-To: <563809@nixpkgs.nixlore.dev>
References: <563809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563809/commits/328a83378b1ad3c53f5d24a94725122a388e1c07
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wifi-wand/Gemfile             |  3 +
 pkgs/by-name/wi/wifi-wand/Gemfile.lock        | 29 +++++++
 pkgs/by-name/wi/wifi-wand/gemset.nix          | 83 +++++++++++++++++++
 pkgs/by-name/wi/wifi-wand/package.nix         | 31 +++++++
 .../wi/wifi-wand/skip-os-detection.patch      | 13 +++
 5 files changed, 159 insertions(+)
 create mode 100644 pkgs/by-name/wi/wifi-wand/Gemfile
 create mode 100644 pkgs/by-name/wi/wifi-wand/Gemfile.lock
 create mode 100644 pkgs/by-name/wi/wifi-wand/gemset.nix
 create mode 100644 pkgs/by-name/wi/wifi-wand/package.nix
 create mode 100644 pkgs/by-name/wi/wifi-wand/skip-os-detection.patch

diff --git a/pkgs/by-name/wi/wifi-wand/Gemfile b/pkgs/by-name/wi/wifi-wand/Gemfile
new file mode 100644
index 000000000000..b1710247aeb2
--- /dev/null
+++ b/pkgs/by-name/wi/wifi-wand/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org' do
+  gem 'wifi-wand'
+end
diff --git a/pkgs/by-name/wi/wifi-wand/Gemfile.lock b/pkgs/by-name/wi/wifi-wand/Gemfile.lock
new file mode 100644
index 000000000000..b72e57a1bd9c
--- /dev/null
+++ b/pkgs/by-name/wi/wifi-wand/Gemfile.lock
@@ -0,0 +1,29 @@
+GEM
+  specs:
+
+GEM
+  remote: https://rubygems.org/
+  specs:
+    amazing_print (2.0.0)
+    coderay (1.1.3)
+    io-console (0.9.3)
+    method_source (1.1.0)
+    pry (0.16.0)
+      coderay (~> 1.1)
+      method_source (~> 1.0)
+      reline (>= 0.6.0)
+    reline (0.7.0)
+      io-console (~> 0.5)
+    wifi-wand (3.0.0)
+      amazing_print (~> 2.0)
+      pry (~> 0.14, >= 0.14.2)
+      reline (~> 0.5)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  wifi-wand!
+
+BUNDLED WITH
+   2.6.9
diff --git a/pkgs/by-name/wi/wifi-wand/gemset.nix b/pkgs/by-name/wi/wifi-wand/gemset.nix
new file mode 100644
index 000000000000..62a65f1996ac
--- /dev/null
+++ b/pkgs/by-name/wi/wifi-wand/gemset.nix
@@ -0,0 +1,83 @@
+{
+  amazing_print = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0sjxbqsngcj6q9bz2r2wpf1k2n73mxb203na4znkg3f7dajandif";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  coderay = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jvxqxzply1lwp7ysn94zjhh57vc14mcshw1ygw14ib8lhc00lyw";
+      type = "gem";
+    };
+    version = "1.1.3";
+  };
+  io-console = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1p8000b68iw14byanj6d8w9kfj3vgj7bxda8aj5bgbxhc6a08mgm";
+      type = "gem";
+    };
+    version = "0.9.3";
+  };
+  method_source = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1igmc3sq9ay90f8xjvfnswd1dybj1s3fi0dwd53inwsvqk4h24qq";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  pry = {
+    dependencies = [
+      "coderay"
+      "method_source"
+      "reline"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0kh5nv8v74k1ccy6gc7nd04aaf1cjkbk7g8pwy2izvcqaq36jv6p";
+      type = "gem";
+    };
+    version = "0.16.0";
+  };
+  reline = {
+    dependencies = [ "io-console" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0gaq2lc463ap1srz7y5kh2p4dxazs7vjrpiby58d9yfvan72s0av";
+      type = "gem";
+    };
+    version = "0.7.0";
+  };
+  wifi-wand = {
+    dependencies = [
+      "amazing_print"
+      "pry"
+      "reline"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "13k8j9hg7jh89nl8g7xairrvin7ql49crdyf02llkawir0hc8q09";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+}
diff --git a/pkgs/by-name/wi/wifi-wand/package.nix b/pkgs/by-name/wi/wifi-wand/package.nix
new file mode 100644
index 000000000000..813340a83035
--- /dev/null
+++ b/pkgs/by-name/wi/wifi-wand/package.nix
@@ -0,0 +1,31 @@
+{
+  bundlerApp,
+  bundlerUpdateScript,
+  defaultGemConfig,
+  lib,
+}:
+
+bundlerApp {
+  pname = "wifi-wand";
+  gemdir = ./.;
+  exes = [ "wifiwand" ];
+
+  gemConfig = defaultGemConfig // {
+    wifi-wand = attrs: {
+      patches = [ ./skip-os-detection.patch ];
+      dontBuild = false;
+    };
+  };
+
+  passthru.updateScript = bundlerUpdateScript "wifi-wand";
+
+  meta = {
+    description = "A command line interface for managing WiFi.
+";
+    homepage = "https://github.com/keithrbennett/wifiwand";
+    license = with lib.licenses; mit;
+    maintainers = with lib.maintainers; [ mightyiam ];
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "wifiwand";
+  };
+}
diff --git a/pkgs/by-name/wi/wifi-wand/skip-os-detection.patch b/pkgs/by-name/wi/wifi-wand/skip-os-detection.patch
new file mode 100644
index 000000000000..7d9b62666d40
--- /dev/null
+++ b/pkgs/by-name/wi/wifi-wand/skip-os-detection.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/wifi_wand/platforms/selection/ubuntu.rb b/lib/wifi_wand/platforms/selection/ubuntu.rb
+index b533cef..f2de5d1 100644
+--- a/lib/wifi_wand/platforms/selection/ubuntu.rb
++++ b/lib/wifi_wand/platforms/selection/ubuntu.rb
+@@ -9,6 +9,8 @@ module WifiWand
+         def initialize = super(:ubuntu, 'Ubuntu Linux')
+ 
+         def current_os_is_this_os?
++          return true
++
+           # Check /etc/os-release for Ubuntu or Ubuntu-based systems
+           if File.exist?('/etc/os-release')
+             content = File.read('/etc/os-release')
