From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anystyle-cli: move to by-name
Date: Sat, 30 May 2026 19:31:15 +0000
Message-ID: <526093.patch.3c4b1a40740c@nixpkgs.nixlore.dev>
In-Reply-To: <526093@nixpkgs.nixlore.dev>
References: <526093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526093/commits/3c4b1a40740cb803f512d24bf10d4811b04ceda2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b45dd5a392d51f2a7bd58bf4175c6c6655365985)
---
 pkgs/by-name/an/anystyle-cli/Gemfile          |  10 +
 pkgs/by-name/an/anystyle-cli/Gemfile.lock     |  70 ++++
 .../an/anystyle-cli/anystyle-cli.gemspec      |  32 ++
 pkgs/by-name/an/anystyle-cli/gemset.nix       | 316 ++++++++++++++++++
 pkgs/by-name/an/anystyle-cli/package.nix      |  47 +++
 pkgs/tools/misc/anystyle-cli/Gemfile          |  10 -
 pkgs/tools/misc/anystyle-cli/Gemfile.lock     |  70 ----
 .../misc/anystyle-cli/anystyle-cli.gemspec    |  32 --
 pkgs/tools/misc/anystyle-cli/default.nix      |  47 ---
 pkgs/tools/misc/anystyle-cli/gemset.nix       | 316 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 11 files changed, 475 insertions(+), 477 deletions(-)
 create mode 100644 pkgs/by-name/an/anystyle-cli/Gemfile
 create mode 100644 pkgs/by-name/an/anystyle-cli/Gemfile.lock
 create mode 100644 pkgs/by-name/an/anystyle-cli/anystyle-cli.gemspec
 create mode 100644 pkgs/by-name/an/anystyle-cli/gemset.nix
 create mode 100644 pkgs/by-name/an/anystyle-cli/package.nix
 delete mode 100644 pkgs/tools/misc/anystyle-cli/Gemfile
 delete mode 100644 pkgs/tools/misc/anystyle-cli/Gemfile.lock
 delete mode 100644 pkgs/tools/misc/anystyle-cli/anystyle-cli.gemspec
 delete mode 100644 pkgs/tools/misc/anystyle-cli/default.nix
 delete mode 100644 pkgs/tools/misc/anystyle-cli/gemset.nix

diff --git a/pkgs/by-name/an/anystyle-cli/Gemfile b/pkgs/by-name/an/anystyle-cli/Gemfile
new file mode 100644
index 000000000000..8d6364f03b20
--- /dev/null
+++ b/pkgs/by-name/an/anystyle-cli/Gemfile
@@ -0,0 +1,10 @@
+source 'https://rubygems.org'
+gemspec
+
+group :development, :test do
+  gem 'anystyle', github: 'inukshuk/anystyle'
+end
+
+group :debug do
+  gem 'debug', require: false
+end
diff --git a/pkgs/by-name/an/anystyle-cli/Gemfile.lock b/pkgs/by-name/an/anystyle-cli/Gemfile.lock
new file mode 100644
index 000000000000..f32ab35dd7c4
--- /dev/null
+++ b/pkgs/by-name/an/anystyle-cli/Gemfile.lock
@@ -0,0 +1,70 @@
+GIT
+  remote: https://github.com/inukshuk/anystyle.git
+  revision: c6f5fb2fa6e8ce9456ad1e1e88d6bba5f3d7731d
+  specs:
+    anystyle (1.6.0)
+      anystyle-data (~> 1.3)
+      bibtex-ruby (~> 6.0)
+      namae (~> 1.0)
+      wapiti (~> 2.1)
+
+PATH
+  remote: .
+  specs:
+    anystyle-cli (1.5.0)
+      anystyle (~> 1.6)
+      gli (~> 2.17)
+
+GEM
+  remote: https://rubygems.org/
+  specs:
+    anystyle-data (1.3.0)
+    bibtex-ruby (6.1.0)
+      latex-decode (~> 0.0)
+      racc (~> 1.7)
+    builder (3.3.0)
+    date (3.4.1)
+    debug (1.10.0)
+      irb (~> 1.10)
+      reline (>= 0.3.8)
+    erb (5.0.1)
+    gli (2.22.2)
+      ostruct
+    io-console (0.8.0)
+    irb (1.15.2)
+      pp (>= 0.6.0)
+      rdoc (>= 4.0.0)
+      reline (>= 0.4.2)
+    latex-decode (0.4.0)
+    namae (1.2.0)
+      racc (~> 1.7)
+    ostruct (0.6.1)
+    pp (0.6.2)
+      prettyprint
+    prettyprint (0.2.0)
+    psych (5.2.6)
+      date
+      stringio
+    racc (1.8.1)
+    rdoc (6.14.0)
+      erb
+      psych (>= 4.0.0)
+    reline (0.6.1)
+      io-console (~> 0.5)
+    rexml (3.4.1)
+    stringio (3.1.7)
+    wapiti (2.1.0)
+      builder (~> 3.2)
+      rexml (~> 3.0)
+
+PLATFORMS
+  arm64-darwin-24
+  ruby
+
+DEPENDENCIES
+  anystyle!
+  anystyle-cli!
+  debug
+
+BUNDLED WITH
+   2.5.22
diff --git a/pkgs/by-name/an/anystyle-cli/anystyle-cli.gemspec b/pkgs/by-name/an/anystyle-cli/anystyle-cli.gemspec
new file mode 100644
index 000000000000..51c9f782a75a
--- /dev/null
+++ b/pkgs/by-name/an/anystyle-cli/anystyle-cli.gemspec
@@ -0,0 +1,32 @@
+# -*- encoding: utf-8 -*-
+lib = File.expand_path('../lib/', __FILE__)
+$:.unshift lib unless $:.include?(lib)
+
+require 'anystyle/cli/version'
+
+Gem::Specification.new do |s|
+  s.name         = 'anystyle-cli'
+  s.version      = AnyStyle::CLI::VERSION.dup
+  s.platform     = Gem::Platform::RUBY
+  s.authors      = ['Sylvester Keil']
+  s.email        = ['http://sylvester.keil.or.at']
+  s.homepage     = 'http://anystyle.io'
+  s.summary      = 'AnyStyle CLI'
+  s.description  = 'A command line interface to the AnyStyle Parser and Finder.'
+  s.license      = 'BSD-2-Clause'
+  s.require_path = 'lib'
+  s.bindir       = 'bin'
+  s.executables  = ['anystyle']
+  s.required_ruby_version = '>= 2.3'
+
+  s.add_runtime_dependency('anystyle', '~>1.6')
+  s.add_runtime_dependency('gli', '~>2.17')
+
+  s.files = `git ls-files`.split("\n") - %w{
+    .gitignore
+    Gemfile
+    anystyle-cli.gemspec
+  }
+end
+
+# vim: syntax=ruby
diff --git a/pkgs/by-name/an/anystyle-cli/gemset.nix b/pkgs/by-name/an/anystyle-cli/gemset.nix
new file mode 100644
index 000000000000..6532e1277684
--- /dev/null
+++ b/pkgs/by-name/an/anystyle-cli/gemset.nix
@@ -0,0 +1,316 @@
+{
+  anystyle = {
+    dependencies = [
+      "anystyle-data"
+      "bibtex-ruby"
+      "namae"
+      "wapiti"
+    ];
+    groups = [
+      "development"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      fetchSubmodules = false;
+      rev = "c6f5fb2fa6e8ce9456ad1e1e88d6bba5f3d7731d";
+      sha256 = "1fshijsay20dqcvjwrdifv6z1w4xyc3j2rn3648cvq57gjrmxwl2";
+      type = "git";
+      url = "https://github.com/inukshuk/anystyle.git";
+    };
+    version = "1.6.0";
+  };
+  anystyle-cli = {
+    dependencies = [
+      "anystyle"
+      "gli"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      path = ./.;
+      type = "path";
+    };
+    version = "1.5.0";
+  };
+  anystyle-data = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l28mxgcfdbcrb4w0vn293spwxff9ahcmxfs5cws2yq0w5x656y4";
+      type = "gem";
+    };
+    version = "1.3.0";
+  };
+  bibtex-ruby = {
+    dependencies = [
+      "latex-decode"
+      "racc"
+    ];
+    groups = [ "extra" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ggx2j1gi46f1a6p45l1abk3nryfg1pj0cdlyrnilnqqpr1cfc96";
+      type = "gem";
+    };
+    version = "6.1.0";
+  };
+  builder = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0pw3r2lyagsxkm71bf44v5b74f7l9r7di22brbyji9fwz791hya9";
+      type = "gem";
+    };
+    version = "3.3.0";
+  };
+  date = {
+    groups = [
+      "debug"
+      "default"
+      "extra"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0kz6mc4b9m49iaans6cbx031j9y7ldghpi5fzsdh0n3ixwa8w9mz";
+      type = "gem";
+    };
+    version = "3.4.1";
+  };
+  debug = {
+    dependencies = [
+      "irb"
+      "reline"
+    ];
+    groups = [ "debug" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1977s95s9ns6mpbhg68pg6ggnpxxf8wly4244ihrx5vm92kqrqhi";
+      type = "gem";
+    };
+    version = "1.10.0";
+  };
+  erb = {
+    groups = [
+      "debug"
+      "default"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08rc8pzri3g7c85c76x84j05hkk12jvalrm2m3n97k1n7f03j13n";
+      type = "gem";
+    };
+    version = "5.0.1";
+  };
+  gli = {
+    dependencies = [ "ostruct" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1c2x5wh3d3mz8vg5bs7c5is0zvc56j6a2b4biv5z1w5hi1n8s3jq";
+      type = "gem";
+    };
+    version = "2.22.2";
+  };
+  io-console = {
+    groups = [
+      "debug"
+      "default"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "18pgvl7lfjpichdfh1g50rpz0zpaqrpr52ybn9liv1v9pjn9ysnd";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
+  irb = {
+    dependencies = [
+      "pp"
+      "rdoc"
+      "reline"
+    ];
+    groups = [
+      "debug"
+      "default"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1fpxa2m83rb7xlzs57daqwnzqjmz6j35xr7zb15s73975sak4br2";
+      type = "gem";
+    };
+    version = "1.15.2";
+  };
+  latex-decode = {
+    groups = [
+      "default"
+      "extra"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1y5xn3zwghpqr6lvs4s0mn5knms8zw3zk7jb58zkkiagb386nq72";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  namae = {
+    dependencies = [ "racc" ];
+    groups = [
+      "default"
+      "extra"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17fmp6p74ai2w984xayv3kz2nh44w81hqqvn4cfrim3g115wwh9m";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  ostruct = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
+  pp = {
+    dependencies = [ "prettyprint" ];
+    groups = [
+      "debug"
+      "default"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zxnfxjni0r9l2x42fyq0sqpnaf5nakjbap8irgik4kg1h9c6zll";
+      type = "gem";
+    };
+    version = "0.6.2";
+  };
+  prettyprint = {
+    groups = [
+      "debug"
+      "default"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  psych = {
+    dependencies = [
+      "date"
+      "stringio"
+    ];
+    groups = [
+      "debug"
+      "default"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0vii1xc7x81hicdbp7dlllhmbw5w3jy20shj696n0vfbbnm2hhw1";
+      type = "gem";
+    };
+    version = "5.2.6";
+  };
+  racc = {
+    groups = [
+      "default"
+      "extra"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
+      type = "gem";
+    };
+    version = "1.8.1";
+  };
+  rdoc = {
+    dependencies = [
+      "erb"
+      "psych"
+    ];
+    groups = [
+      "debug"
+      "default"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nyp5vc9nm46nc3aq58f2lackgbip4ynxmznzi1qg6qjsxcdwiic";
+      type = "gem";
+    };
+    version = "6.14.0";
+  };
+  reline = {
+    dependencies = [ "io-console" ];
+    groups = [
+      "debug"
+      "default"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1yvm0svcdk6377ng6l00g39ldkjijbqg4whdg2zcsa8hrgbwkz0s";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      type = "gem";
+    };
+    version = "3.4.1";
+  };
+  stringio = {
+    groups = [
+      "debug"
+      "default"
+      "extra"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1yh78pg6lm28c3k0pfd2ipskii1fsraq46m6zjs5yc9a4k5vfy2v";
+      type = "gem";
+    };
+    version = "3.1.7";
+  };
+  wapiti = {
+    dependencies = [
+      "builder"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "19bh7nb05pbkix43i7alfg8pzcqid31q5q0g06x2my7gcj79nhad";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+}
diff --git a/pkgs/by-name/an/anystyle-cli/package.nix b/pkgs/by-name/an/anystyle-cli/package.nix
new file mode 100644
index 000000000000..54c43750c479
--- /dev/null
+++ b/pkgs/by-name/an/anystyle-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildRubyGem,
+  bundlerEnv,
+  ruby,
+  poppler-utils,
+}:
+let
+  deps = bundlerEnv rec {
+    name = "anystyle-cli-${version}";
+    source.sha256 = lib.fakeSha256;
+    version = "1.5.0";
+    inherit ruby;
+    gemdir = ./.;
+    gemset = lib.recursiveUpdate (import ./gemset.nix) {
+      anystyle.source = {
+        remotes = [ "https://rubygems.org" ];
+        sha256 = "C/OrU7guHzHdY80upEXRfhWmUYDxpI54NIvIjKv0znw=";
+        type = "gem";
+      };
+    };
+  };
+in
+buildRubyGem rec {
+  inherit ruby;
+  gemName = "anystyle-cli";
+  pname = gemName;
+  version = "1.5.0";
+  source.sha256 = "Bkk00PBk/6noCXgAbr1XUcdBq5vpdeL0ES02eeNA594=";
+
+  propagatedBuildInputs = [ deps ];
+
+  preFixup = ''
+    wrapProgram $out/bin/anystyle --prefix PATH : ${poppler-utils}/bin
+  '';
+
+  meta = {
+    description = "Command line interface to the AnyStyle Parser and Finder";
+    homepage = "https://anystyle.io/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      aschleck
+    ];
+    mainProgram = "anystyle";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/misc/anystyle-cli/Gemfile b/pkgs/tools/misc/anystyle-cli/Gemfile
deleted file mode 100644
index 8d6364f03b20..000000000000
--- a/pkgs/tools/misc/anystyle-cli/Gemfile
+++ /dev/null
@@ -1,10 +0,0 @@
-source 'https://rubygems.org'
-gemspec
-
-group :development, :test do
-  gem 'anystyle', github: 'inukshuk/anystyle'
-end
-
-group :debug do
-  gem 'debug', require: false
-end
diff --git a/pkgs/tools/misc/anystyle-cli/Gemfile.lock b/pkgs/tools/misc/anystyle-cli/Gemfile.lock
deleted file mode 100644
index f32ab35dd7c4..000000000000
--- a/pkgs/tools/misc/anystyle-cli/Gemfile.lock
+++ /dev/null
@@ -1,70 +0,0 @@
-GIT
-  remote: https://github.com/inukshuk/anystyle.git
-  revision: c6f5fb2fa6e8ce9456ad1e1e88d6bba5f3d7731d
-  specs:
-    anystyle (1.6.0)
-      anystyle-data (~> 1.3)
-      bibtex-ruby (~> 6.0)
-      namae (~> 1.0)
-      wapiti (~> 2.1)
-
-PATH
-  remote: .
-  specs:
-    anystyle-cli (1.5.0)
-      anystyle (~> 1.6)
-      gli (~> 2.17)
-
-GEM
-  remote: https://rubygems.org/
-  specs:
-    anystyle-data (1.3.0)
-    bibtex-ruby (6.1.0)
-      latex-decode (~> 0.0)
-      racc (~> 1.7)
-    builder (3.3.0)
-    date (3.4.1)
-    debug (1.10.0)
-      irb (~> 1.10)
-      reline (>= 0.3.8)
-    erb (5.0.1)
-    gli (2.22.2)
-      ostruct
-    io-console (0.8.0)
-    irb (1.15.2)
-      pp (>= 0.6.0)
-      rdoc (>= 4.0.0)
-      reline (>= 0.4.2)
-    latex-decode (0.4.0)
-    namae (1.2.0)
-      racc (~> 1.7)
-    ostruct (0.6.1)
-    pp (0.6.2)
-      prettyprint
-    prettyprint (0.2.0)
-    psych (5.2.6)
-      date
-      stringio
-    racc (1.8.1)
-    rdoc (6.14.0)
-      erb
-      psych (>= 4.0.0)
-    reline (0.6.1)
-      io-console (~> 0.5)
-    rexml (3.4.1)
-    stringio (3.1.7)
-    wapiti (2.1.0)
-      builder (~> 3.2)
-      rexml (~> 3.0)
-
-PLATFORMS
-  arm64-darwin-24
-  ruby
-
-DEPENDENCIES
-  anystyle!
-  anystyle-cli!
-  debug
-
-BUNDLED WITH
-   2.5.22
diff --git a/pkgs/tools/misc/anystyle-cli/anystyle-cli.gemspec b/pkgs/tools/misc/anystyle-cli/anystyle-cli.gemspec
deleted file mode 100644
index 51c9f782a75a..000000000000
--- a/pkgs/tools/misc/anystyle-cli/anystyle-cli.gemspec
+++ /dev/null
@@ -1,32 +0,0 @@
-# -*- encoding: utf-8 -*-
-lib = File.expand_path('../lib/', __FILE__)
-$:.unshift lib unless $:.include?(lib)
-
-require 'anystyle/cli/version'
-
-Gem::Specification.new do |s|
-  s.name         = 'anystyle-cli'
-  s.version      = AnyStyle::CLI::VERSION.dup
-  s.platform     = Gem::Platform::RUBY
-  s.authors      = ['Sylvester Keil']
-  s.email        = ['http://sylvester.keil.or.at']
-  s.homepage     = 'http://anystyle.io'
-  s.summary      = 'AnyStyle CLI'
-  s.description  = 'A command line interface to the AnyStyle Parser and Finder.'
-  s.license      = 'BSD-2-Clause'
-  s.require_path = 'lib'
-  s.bindir       = 'bin'
-  s.executables  = ['anystyle']
-  s.required_ruby_version = '>= 2.3'
-
-  s.add_runtime_dependency('anystyle', '~>1.6')
-  s.add_runtime_dependency('gli', '~>2.17')
-
-  s.files = `git ls-files`.split("\n") - %w{
-    .gitignore
-    Gemfile
-    anystyle-cli.gemspec
-  }
-end
-
-# vim: syntax=ruby
diff --git a/pkgs/tools/misc/anystyle-cli/default.nix b/pkgs/tools/misc/anystyle-cli/default.nix
deleted file mode 100644
index 54c43750c479..000000000000
--- a/pkgs/tools/misc/anystyle-cli/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildRubyGem,
-  bundlerEnv,
-  ruby,
-  poppler-utils,
-}:
-let
-  deps = bundlerEnv rec {
-    name = "anystyle-cli-${version}";
-    source.sha256 = lib.fakeSha256;
-    version = "1.5.0";
-    inherit ruby;
-    gemdir = ./.;
-    gemset = lib.recursiveUpdate (import ./gemset.nix) {
-      anystyle.source = {
-        remotes = [ "https://rubygems.org" ];
-        sha256 = "C/OrU7guHzHdY80upEXRfhWmUYDxpI54NIvIjKv0znw=";
-        type = "gem";
-      };
-    };
-  };
-in
-buildRubyGem rec {
-  inherit ruby;
-  gemName = "anystyle-cli";
-  pname = gemName;
-  version = "1.5.0";
-  source.sha256 = "Bkk00PBk/6noCXgAbr1XUcdBq5vpdeL0ES02eeNA594=";
-
-  propagatedBuildInputs = [ deps ];
-
-  preFixup = ''
-    wrapProgram $out/bin/anystyle --prefix PATH : ${poppler-utils}/bin
-  '';
-
-  meta = {
-    description = "Command line interface to the AnyStyle Parser and Finder";
-    homepage = "https://anystyle.io/";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [
-      aschleck
-    ];
-    mainProgram = "anystyle";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/misc/anystyle-cli/gemset.nix b/pkgs/tools/misc/anystyle-cli/gemset.nix
deleted file mode 100644
index 6532e1277684..000000000000
--- a/pkgs/tools/misc/anystyle-cli/gemset.nix
+++ /dev/null
@@ -1,316 +0,0 @@
-{
-  anystyle = {
-    dependencies = [
-      "anystyle-data"
-      "bibtex-ruby"
-      "namae"
-      "wapiti"
-    ];
-    groups = [
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      fetchSubmodules = false;
-      rev = "c6f5fb2fa6e8ce9456ad1e1e88d6bba5f3d7731d";
-      sha256 = "1fshijsay20dqcvjwrdifv6z1w4xyc3j2rn3648cvq57gjrmxwl2";
-      type = "git";
-      url = "https://github.com/inukshuk/anystyle.git";
-    };
-    version = "1.6.0";
-  };
-  anystyle-cli = {
-    dependencies = [
-      "anystyle"
-      "gli"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      path = ./.;
-      type = "path";
-    };
-    version = "1.5.0";
-  };
-  anystyle-data = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0l28mxgcfdbcrb4w0vn293spwxff9ahcmxfs5cws2yq0w5x656y4";
-      type = "gem";
-    };
-    version = "1.3.0";
-  };
-  bibtex-ruby = {
-    dependencies = [
-      "latex-decode"
-      "racc"
-    ];
-    groups = [ "extra" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ggx2j1gi46f1a6p45l1abk3nryfg1pj0cdlyrnilnqqpr1cfc96";
-      type = "gem";
-    };
-    version = "6.1.0";
-  };
-  builder = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0pw3r2lyagsxkm71bf44v5b74f7l9r7di22brbyji9fwz791hya9";
-      type = "gem";
-    };
-    version = "3.3.0";
-  };
-  date = {
-    groups = [
-      "debug"
-      "default"
-      "extra"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0kz6mc4b9m49iaans6cbx031j9y7ldghpi5fzsdh0n3ixwa8w9mz";
-      type = "gem";
-    };
-    version = "3.4.1";
-  };
-  debug = {
-    dependencies = [
-      "irb"
-      "reline"
-    ];
-    groups = [ "debug" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1977s95s9ns6mpbhg68pg6ggnpxxf8wly4244ihrx5vm92kqrqhi";
-      type = "gem";
-    };
-    version = "1.10.0";
-  };
-  erb = {
-    groups = [
-      "debug"
-      "default"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "08rc8pzri3g7c85c76x84j05hkk12jvalrm2m3n97k1n7f03j13n";
-      type = "gem";
-    };
-    version = "5.0.1";
-  };
-  gli = {
-    dependencies = [ "ostruct" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1c2x5wh3d3mz8vg5bs7c5is0zvc56j6a2b4biv5z1w5hi1n8s3jq";
-      type = "gem";
-    };
-    version = "2.22.2";
-  };
-  io-console = {
-    groups = [
-      "debug"
-      "default"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "18pgvl7lfjpichdfh1g50rpz0zpaqrpr52ybn9liv1v9pjn9ysnd";
-      type = "gem";
-    };
-    version = "0.8.0";
-  };
-  irb = {
-    dependencies = [
-      "pp"
-      "rdoc"
-      "reline"
-    ];
-    groups = [
-      "debug"
-      "default"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1fpxa2m83rb7xlzs57daqwnzqjmz6j35xr7zb15s73975sak4br2";
-      type = "gem";
-    };
-    version = "1.15.2";
-  };
-  latex-decode = {
-    groups = [
-      "default"
-      "extra"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1y5xn3zwghpqr6lvs4s0mn5knms8zw3zk7jb58zkkiagb386nq72";
-      type = "gem";
-    };
-    version = "0.4.0";
-  };
-  namae = {
-    dependencies = [ "racc" ];
-    groups = [
-      "default"
-      "extra"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17fmp6p74ai2w984xayv3kz2nh44w81hqqvn4cfrim3g115wwh9m";
-      type = "gem";
-    };
-    version = "1.2.0";
-  };
-  ostruct = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
-      type = "gem";
-    };
-    version = "0.6.1";
-  };
-  pp = {
-    dependencies = [ "prettyprint" ];
-    groups = [
-      "debug"
-      "default"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1zxnfxjni0r9l2x42fyq0sqpnaf5nakjbap8irgik4kg1h9c6zll";
-      type = "gem";
-    };
-    version = "0.6.2";
-  };
-  prettyprint = {
-    groups = [
-      "debug"
-      "default"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
-      type = "gem";
-    };
-    version = "0.2.0";
-  };
-  psych = {
-    dependencies = [
-      "date"
-      "stringio"
-    ];
-    groups = [
-      "debug"
-      "default"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0vii1xc7x81hicdbp7dlllhmbw5w3jy20shj696n0vfbbnm2hhw1";
-      type = "gem";
-    };
-    version = "5.2.6";
-  };
-  racc = {
-    groups = [
-      "default"
-      "extra"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
-      type = "gem";
-    };
-    version = "1.8.1";
-  };
-  rdoc = {
-    dependencies = [
-      "erb"
-      "psych"
-    ];
-    groups = [
-      "debug"
-      "default"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1nyp5vc9nm46nc3aq58f2lackgbip4ynxmznzi1qg6qjsxcdwiic";
-      type = "gem";
-    };
-    version = "6.14.0";
-  };
-  reline = {
-    dependencies = [ "io-console" ];
-    groups = [
-      "debug"
-      "default"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1yvm0svcdk6377ng6l00g39ldkjijbqg4whdg2zcsa8hrgbwkz0s";
-      type = "gem";
-    };
-    version = "0.6.1";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
-      type = "gem";
-    };
-    version = "3.4.1";
-  };
-  stringio = {
-    groups = [
-      "debug"
-      "default"
-      "extra"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1yh78pg6lm28c3k0pfd2ipskii1fsraq46m6zjs5yc9a4k5vfy2v";
-      type = "gem";
-    };
-    version = "3.1.7";
-  };
-  wapiti = {
-    dependencies = [
-      "builder"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "19bh7nb05pbkix43i7alfg8pzcqid31q5q0g06x2my7gcj79nhad";
-      type = "gem";
-    };
-    version = "2.1.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46e44a50d09b..f3a2abad50d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1890,8 +1890,6 @@ with pkgs;
 
   bmrsa = callPackage ../tools/security/bmrsa/11.nix { };
 
-  anystyle-cli = callPackage ../tools/misc/anystyle-cli { };
-
   bzip2 = callPackage ../tools/compression/bzip2 { };
 
   bzip2_1_1 = callPackage ../tools/compression/bzip2/1_1.nix { };
