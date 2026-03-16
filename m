From: "Raphael Borun Das Gupta" <raphael.dasgupta@ost.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse-theme: init at 2.1.6
Date: Mon, 16 Mar 2026 21:26:36 +0000
Message-ID: <500520.patch.09603857ce8b@nixpkgs.nixlore.dev>
In-Reply-To: <500520@nixpkgs.nixlore.dev>
References: <500520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500520/commits/09603857ce8bbe532cd47b848a0afba110048940
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discourse-theme/Gemfile      |   3 +
 pkgs/by-name/di/discourse-theme/Gemfile.lock |  76 ++++++
 pkgs/by-name/di/discourse-theme/gemset.nix   | 233 +++++++++++++++++++
 pkgs/by-name/di/discourse-theme/package.nix  |  23 ++
 4 files changed, 335 insertions(+)
 create mode 100644 pkgs/by-name/di/discourse-theme/Gemfile
 create mode 100644 pkgs/by-name/di/discourse-theme/Gemfile.lock
 create mode 100644 pkgs/by-name/di/discourse-theme/gemset.nix
 create mode 100644 pkgs/by-name/di/discourse-theme/package.nix

diff --git a/pkgs/by-name/di/discourse-theme/Gemfile b/pkgs/by-name/di/discourse-theme/Gemfile
new file mode 100644
index 000000000000..1df38a8a7160
--- /dev/null
+++ b/pkgs/by-name/di/discourse-theme/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org' do
+  gem 'discourse_theme'
+end
diff --git a/pkgs/by-name/di/discourse-theme/Gemfile.lock b/pkgs/by-name/di/discourse-theme/Gemfile.lock
new file mode 100644
index 000000000000..8e5ee04e1999
--- /dev/null
+++ b/pkgs/by-name/di/discourse-theme/Gemfile.lock
@@ -0,0 +1,76 @@
+GEM
+  specs:
+
+GEM
+  remote: https://rubygems.org/
+  specs:
+    base64 (0.3.0)
+    discourse_theme (2.1.6)
+      listen (~> 3.1)
+      minitar (~> 0.6)
+      multipart-post (~> 2.0)
+      rubyzip (~> 2.3)
+      selenium-webdriver (> 4.11)
+      tty-prompt (~> 0.18)
+    ffi (1.17.3)
+    ffi (1.17.3-aarch64-linux-gnu)
+    ffi (1.17.3-aarch64-linux-musl)
+    ffi (1.17.3-arm-linux-gnu)
+    ffi (1.17.3-arm-linux-musl)
+    ffi (1.17.3-arm64-darwin)
+    ffi (1.17.3-x86-linux-gnu)
+    ffi (1.17.3-x86-linux-musl)
+    ffi (1.17.3-x86_64-darwin)
+    ffi (1.17.3-x86_64-linux-gnu)
+    ffi (1.17.3-x86_64-linux-musl)
+    listen (3.10.0)
+      logger
+      rb-fsevent (~> 0.10, >= 0.10.3)
+      rb-inotify (~> 0.9, >= 0.9.10)
+    logger (1.7.0)
+    minitar (0.12.1)
+    multipart-post (2.4.1)
+    pastel (0.8.0)
+      tty-color (~> 0.5)
+    rb-fsevent (0.11.2)
+    rb-inotify (0.11.1)
+      ffi (~> 1.0)
+    rexml (3.4.4)
+    rubyzip (2.4.1)
+    selenium-webdriver (4.41.0)
+      base64 (~> 0.2)
+      logger (~> 1.4)
+      rexml (~> 3.2, >= 3.2.5)
+      rubyzip (>= 1.2.2, < 4.0)
+      websocket (~> 1.0)
+    tty-color (0.6.0)
+    tty-cursor (0.7.1)
+    tty-prompt (0.23.1)
+      pastel (~> 0.8)
+      tty-reader (~> 0.8)
+    tty-reader (0.9.0)
+      tty-cursor (~> 0.7)
+      tty-screen (~> 0.8)
+      wisper (~> 2.0)
+    tty-screen (0.8.2)
+    websocket (1.2.11)
+    wisper (2.0.1)
+
+PLATFORMS
+  aarch64-linux-gnu
+  aarch64-linux-musl
+  arm-linux-gnu
+  arm-linux-musl
+  arm64-darwin
+  ruby
+  x86-linux-gnu
+  x86-linux-musl
+  x86_64-darwin
+  x86_64-linux-gnu
+  x86_64-linux-musl
+
+DEPENDENCIES
+  discourse_theme!
+
+BUNDLED WITH
+   2.6.9
diff --git a/pkgs/by-name/di/discourse-theme/gemset.nix b/pkgs/by-name/di/discourse-theme/gemset.nix
new file mode 100644
index 000000000000..dd49088543b2
--- /dev/null
+++ b/pkgs/by-name/di/discourse-theme/gemset.nix
@@ -0,0 +1,233 @@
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
+  discourse_theme = {
+    dependencies = [
+      "listen"
+      "minitar"
+      "multipart-post"
+      "rubyzip"
+      "selenium-webdriver"
+      "tty-prompt"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "12cdzsazfrc3qj1bv77zm29jsjvcd7xr3cn071ypmi9kw1lzib46";
+      type = "gem";
+    };
+    version = "2.1.6";
+  };
+  ffi = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0k1xaqw2jk13q3ss7cnyvkp8fzp75dk4kazysrxgfd1rpgvkk7qf";
+      type = "gem";
+    };
+    version = "1.17.3";
+  };
+  listen = {
+    dependencies = [
+      "logger"
+      "rb-fsevent"
+      "rb-inotify"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ln9c0vx165hkfbn2817qw4m6i77xcxh6q0r5v6fqfhlcbdq5qf6";
+      type = "gem";
+    };
+    version = "3.10.0";
+  };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
+  minitar = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0f307mpj4j0gp7iq77xj4p149f4krcvbll9rismng3jcijpbn79s";
+      type = "gem";
+    };
+    version = "0.12.1";
+  };
+  multipart-post = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1a5lrlvmg2kb2dhw3lxcsv6x276bwgsxpnka1752082miqxd0wlq";
+      type = "gem";
+    };
+    version = "2.4.1";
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
+  rb-fsevent = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zmf31rnpm8553lqwibvv3kkx0v7majm1f341xbxc0bk5sbhp423";
+      type = "gem";
+    };
+    version = "0.11.2";
+  };
+  rb-inotify = {
+    dependencies = [ "ffi" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0vmy8xgahixcz6hzwy4zdcyn2y6d6ri8dqv5xccgzc1r292019x0";
+      type = "gem";
+    };
+    version = "0.11.1";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0hninnbvqd2pn40h863lbrn9p11gvdxp928izkag5ysx8b1s5q0r";
+      type = "gem";
+    };
+    version = "3.4.4";
+  };
+  rubyzip = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05an0wz87vkmqwcwyh5rjiaavydfn5f4q1lixcsqkphzvj7chxw5";
+      type = "gem";
+    };
+    version = "2.4.1";
+  };
+  selenium-webdriver = {
+    dependencies = [
+      "base64"
+      "logger"
+      "rexml"
+      "rubyzip"
+      "websocket"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08nxpr0lxn95ml19n0vy6dnw1gnhq9n1b0za5h18dwawsly1ghfd";
+      type = "gem";
+    };
+    version = "4.41.0";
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
+      sha256 = "0l4vh6g333jxm9lakilkva2gn17j6gb052626r1pdbmy2lhnb460";
+      type = "gem";
+    };
+    version = "0.8.2";
+  };
+  websocket = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dr78vh3ag0d1q5gfd8960g1ca9g6arjd2w54mffid8h4i7agrxp";
+      type = "gem";
+    };
+    version = "1.2.11";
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
diff --git a/pkgs/by-name/di/discourse-theme/package.nix b/pkgs/by-name/di/discourse-theme/package.nix
new file mode 100644
index 000000000000..667b016d41dc
--- /dev/null
+++ b/pkgs/by-name/di/discourse-theme/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "discourse_theme";
+
+  gemdir = ./.;
+  exes = [ "discourse_theme" ];
+
+  passthru.updateScript = bundlerUpdateScript "discourse_theme";
+
+  meta = {
+    description = "CLI helper for creating and maintaining Discourse themes and theme components";
+    homepage = "https://meta.discourse.org/t/install-the-discourse-theme-cli-console-app-to-help-you-build-themes/82950";
+    license = lib.licenses.mit;
+    mainProgram = "discourse_theme";
+    maintainers = with lib.maintainers; [ das-g ];
+    platforms = lib.platforms.unix;
+  };
+}
