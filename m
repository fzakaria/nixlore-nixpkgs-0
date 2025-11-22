From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asciidoctor: move to by-name
Date: Sat, 22 Nov 2025 15:20:22 +0000
Message-ID: <464023.patch.402d4fe8f6ae@nixpkgs.nixlore.dev>
In-Reply-To: <464023@nixpkgs.nixlore.dev>
References: <464023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464023/commits/402d4fe8f6ae8e0685740edbcd59186ee1fb02dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6061c5123ac1703a455ab7631b17da9f28fc7b6e)
---
 pkgs/by-name/as/asciidoctor/Gemfile           |   7 +
 pkgs/by-name/as/asciidoctor/Gemfile.lock      |  71 +++++
 pkgs/by-name/as/asciidoctor/gemset.nix        | 300 ++++++++++++++++++
 pkgs/by-name/as/asciidoctor/package.nix       |  30 ++
 pkgs/tools/typesetting/asciidoctor/Gemfile    |   7 -
 .../typesetting/asciidoctor/Gemfile.lock      |  71 -----
 .../tools/typesetting/asciidoctor/default.nix |  30 --
 pkgs/tools/typesetting/asciidoctor/gemset.nix | 300 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 408 insertions(+), 410 deletions(-)
 create mode 100644 pkgs/by-name/as/asciidoctor/Gemfile
 create mode 100644 pkgs/by-name/as/asciidoctor/Gemfile.lock
 create mode 100644 pkgs/by-name/as/asciidoctor/gemset.nix
 create mode 100644 pkgs/by-name/as/asciidoctor/package.nix
 delete mode 100644 pkgs/tools/typesetting/asciidoctor/Gemfile
 delete mode 100644 pkgs/tools/typesetting/asciidoctor/Gemfile.lock
 delete mode 100644 pkgs/tools/typesetting/asciidoctor/default.nix
 delete mode 100644 pkgs/tools/typesetting/asciidoctor/gemset.nix

diff --git a/pkgs/by-name/as/asciidoctor/Gemfile b/pkgs/by-name/as/asciidoctor/Gemfile
new file mode 100644
index 000000000000..a485cb2e12c3
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor/Gemfile
@@ -0,0 +1,7 @@
+source 'https://rubygems.org'
+gem 'asciidoctor'
+gem 'asciidoctor-pdf'
+gem 'coderay'
+gem 'pygments.rb'
+gem 'rouge'
+gem 'tilt'
diff --git a/pkgs/by-name/as/asciidoctor/Gemfile.lock b/pkgs/by-name/as/asciidoctor/Gemfile.lock
new file mode 100644
index 000000000000..0a8b2fae43fd
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor/Gemfile.lock
@@ -0,0 +1,71 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    Ascii85 (1.1.1)
+    addressable (2.8.7)
+      public_suffix (>= 2.0.2, < 7.0)
+    afm (0.2.2)
+    asciidoctor (2.0.23)
+    asciidoctor-pdf (2.3.19)
+      asciidoctor (~> 2.0)
+      concurrent-ruby (~> 1.1)
+      matrix (~> 0.4)
+      prawn (~> 2.4.0)
+      prawn-icon (~> 3.0.0)
+      prawn-svg (~> 0.34.0)
+      prawn-table (~> 0.2.0)
+      prawn-templates (~> 0.1.0)
+      treetop (~> 1.6.0)
+      ttfunk (~> 1.7.0)
+    coderay (1.1.3)
+    concurrent-ruby (1.3.4)
+    css_parser (1.19.1)
+      addressable
+    hashery (2.1.2)
+    matrix (0.4.2)
+    pdf-core (0.9.0)
+    pdf-reader (2.12.0)
+      Ascii85 (~> 1.0)
+      afm (~> 0.2.1)
+      hashery (~> 2.0)
+      ruby-rc4
+      ttfunk
+    polyglot (0.3.5)
+    prawn (2.4.0)
+      pdf-core (~> 0.9.0)
+      ttfunk (~> 1.7)
+    prawn-icon (3.0.0)
+      prawn (>= 1.1.0, < 3.0.0)
+    prawn-svg (0.34.2)
+      css_parser (~> 1.6)
+      matrix (~> 0.4.2)
+      prawn (>= 0.11.1, < 3)
+      rexml (~> 3.2)
+    prawn-table (0.2.2)
+      prawn (>= 1.3.0, < 3.0.0)
+    prawn-templates (0.1.2)
+      pdf-reader (~> 2.0)
+      prawn (~> 2.2)
+    public_suffix (6.0.1)
+    pygments.rb (3.0.0)
+    rexml (3.3.9)
+    rouge (4.4.0)
+    ruby-rc4 (0.1.5)
+    tilt (2.4.0)
+    treetop (1.6.12)
+      polyglot (~> 0.3)
+    ttfunk (1.7.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  asciidoctor
+  asciidoctor-pdf
+  coderay
+  pygments.rb
+  rouge
+  tilt
+
+BUNDLED WITH
+   2.5.16
diff --git a/pkgs/by-name/as/asciidoctor/gemset.nix b/pkgs/by-name/as/asciidoctor/gemset.nix
new file mode 100644
index 000000000000..675e85555138
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor/gemset.nix
@@ -0,0 +1,300 @@
+{
+  addressable = {
+    dependencies = [ "public_suffix" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
+      type = "gem";
+    };
+    version = "2.8.7";
+  };
+  afm = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "06kj9hgd0z8pj27bxp2diwqh6fv7qhwwm17z64rhdc4sfn76jgn8";
+      type = "gem";
+    };
+    version = "0.2.2";
+  };
+  Ascii85 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1c62cx96r0v265mywnlik43qx0wf6bjbzl54qa47x6dzjg861mvk";
+      type = "gem";
+    };
+    version = "1.1.1";
+  };
+  asciidoctor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1wyxgwmnz9bw377r3lba26b090hbsq9qnbw8575a1prpy83qh82j";
+      type = "gem";
+    };
+    version = "2.0.23";
+  };
+  asciidoctor-pdf = {
+    dependencies = [
+      "asciidoctor"
+      "concurrent-ruby"
+      "matrix"
+      "prawn"
+      "prawn-icon"
+      "prawn-svg"
+      "prawn-table"
+      "prawn-templates"
+      "treetop"
+      "ttfunk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ybkw3xjv75xsc0wbwg76bk83sfspr50k2phshpvh9ynchli8jh3";
+      type = "gem";
+    };
+    version = "2.3.19";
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
+  concurrent-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0chwfdq2a6kbj6xz9l6zrdfnyghnh32si82la1dnpa5h75ir5anl";
+      type = "gem";
+    };
+    version = "1.3.4";
+  };
+  css_parser = {
+    dependencies = [ "addressable" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17i0fn99kswvfps8r698zw2cr16rc98xdrl0d26y36rv3vhdqh0r";
+      type = "gem";
+    };
+    version = "1.19.1";
+  };
+  hashery = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qj8815bf7q6q7llm5rzdz279gzmpqmqqicxnzv066a020iwqffj";
+      type = "gem";
+    };
+    version = "2.1.2";
+  };
+  matrix = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1h2cgkpzkh3dd0flnnwfq6f3nl2b1zff9lvqz8xs853ssv5kq23i";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+  pdf-core = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1fz0yj4zrlii2j08kaw11j769s373ayz8jrdhxwwjzmm28pqndjg";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  pdf-reader = {
+    dependencies = [
+      "Ascii85"
+      "afm"
+      "hashery"
+      "ruby-rc4"
+      "ttfunk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0n0pp7blk3np3fqsb54l34fsamrww80cp3dhlhskfayg7542mrv1";
+      type = "gem";
+    };
+    version = "2.12.0";
+  };
+  polyglot = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
+      type = "gem";
+    };
+    version = "0.3.5";
+  };
+  prawn = {
+    dependencies = [
+      "pdf-core"
+      "ttfunk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1g9avv2rprsjisdk137s9ljr05r7ajhm78hxa1vjsv0jyx22f1l2";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  prawn-icon = {
+    dependencies = [ "prawn" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1xdnjik5zinnkjavmybbh2s52wzcpb8hzaqckiv0mxp0vs0x9j6s";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+  prawn-svg = {
+    dependencies = [
+      "css_parser"
+      "matrix"
+      "prawn"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "143sfwadbdrgi57am8ikalryjijdyl82h2sdc1cns3wl6b9pkzxg";
+      type = "gem";
+    };
+    version = "0.34.2";
+  };
+  prawn-table = {
+    dependencies = [ "prawn" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nxd6qmxqwl850icp18wjh5k0s3amxcajdrkjyzpfgq0kvilcv9k";
+      type = "gem";
+    };
+    version = "0.2.2";
+  };
+  prawn-templates = {
+    dependencies = [
+      "pdf-reader"
+      "prawn"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1w9irn3rllm992c6j7fsx81gg539i7yy8zfddyw7q53hnlys0yhi";
+      type = "gem";
+    };
+    version = "0.1.2";
+  };
+  public_suffix = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0vqcw3iwby3yc6avs1vb3gfd0vcp2v7q310665dvxfswmcf4xm31";
+      type = "gem";
+    };
+    version = "6.0.1";
+  };
+  "pygments.rb" = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14xhvfnj188pypy6pxj29hrn60pznv6dc4ycdgyd6jv2d769wwj1";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1j9p66pmfgxnzp76ksssyfyqqrg7281dyi3xyknl3wwraaw7a66p";
+      type = "gem";
+    };
+    version = "3.3.9";
+  };
+  rouge = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0r0b48945hakgy0y7lg6h1bb7pkfz8jqd0r6777f80ij3sansvbs";
+      type = "gem";
+    };
+    version = "4.4.0";
+  };
+  ruby-rc4 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00vci475258mmbvsdqkmqadlwn6gj9m01sp7b5a3zd90knil1k00";
+      type = "gem";
+    };
+    version = "0.1.5";
+  };
+  tilt = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0kds7wkxmb038cwp6ravnwn8k65ixc68wpm8j5jx5bhx8ndg4x6z";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  treetop = {
+    dependencies = [ "polyglot" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0adc8qblz8ii668r3rksjx83p675iryh52rvdvysimx2hkbasj7d";
+      type = "gem";
+    };
+    version = "1.6.12";
+  };
+  ttfunk = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "15iaxz9iak5643bq2bc0jkbjv8w2zn649lxgvh5wg48q9d4blw13";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
+}
diff --git a/pkgs/by-name/as/asciidoctor/package.nix b/pkgs/by-name/as/asciidoctor/package.nix
new file mode 100644
index 000000000000..43218736abc1
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "asciidoctor";
+  gemdir = ./.;
+
+  exes = [
+    "asciidoctor"
+    "asciidoctor-pdf"
+  ];
+
+  passthru = {
+    updateScript = bundlerUpdateScript "asciidoctor";
+  };
+
+  meta = with lib; {
+    description = "Faster Asciidoc processor written in Ruby";
+    homepage = "https://asciidoctor.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      gpyh
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile b/pkgs/tools/typesetting/asciidoctor/Gemfile
deleted file mode 100644
index a485cb2e12c3..000000000000
--- a/pkgs/tools/typesetting/asciidoctor/Gemfile
+++ /dev/null
@@ -1,7 +0,0 @@
-source 'https://rubygems.org'
-gem 'asciidoctor'
-gem 'asciidoctor-pdf'
-gem 'coderay'
-gem 'pygments.rb'
-gem 'rouge'
-gem 'tilt'
diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock b/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
deleted file mode 100644
index 0a8b2fae43fd..000000000000
--- a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
+++ /dev/null
@@ -1,71 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    Ascii85 (1.1.1)
-    addressable (2.8.7)
-      public_suffix (>= 2.0.2, < 7.0)
-    afm (0.2.2)
-    asciidoctor (2.0.23)
-    asciidoctor-pdf (2.3.19)
-      asciidoctor (~> 2.0)
-      concurrent-ruby (~> 1.1)
-      matrix (~> 0.4)
-      prawn (~> 2.4.0)
-      prawn-icon (~> 3.0.0)
-      prawn-svg (~> 0.34.0)
-      prawn-table (~> 0.2.0)
-      prawn-templates (~> 0.1.0)
-      treetop (~> 1.6.0)
-      ttfunk (~> 1.7.0)
-    coderay (1.1.3)
-    concurrent-ruby (1.3.4)
-    css_parser (1.19.1)
-      addressable
-    hashery (2.1.2)
-    matrix (0.4.2)
-    pdf-core (0.9.0)
-    pdf-reader (2.12.0)
-      Ascii85 (~> 1.0)
-      afm (~> 0.2.1)
-      hashery (~> 2.0)
-      ruby-rc4
-      ttfunk
-    polyglot (0.3.5)
-    prawn (2.4.0)
-      pdf-core (~> 0.9.0)
-      ttfunk (~> 1.7)
-    prawn-icon (3.0.0)
-      prawn (>= 1.1.0, < 3.0.0)
-    prawn-svg (0.34.2)
-      css_parser (~> 1.6)
-      matrix (~> 0.4.2)
-      prawn (>= 0.11.1, < 3)
-      rexml (~> 3.2)
-    prawn-table (0.2.2)
-      prawn (>= 1.3.0, < 3.0.0)
-    prawn-templates (0.1.2)
-      pdf-reader (~> 2.0)
-      prawn (~> 2.2)
-    public_suffix (6.0.1)
-    pygments.rb (3.0.0)
-    rexml (3.3.9)
-    rouge (4.4.0)
-    ruby-rc4 (0.1.5)
-    tilt (2.4.0)
-    treetop (1.6.12)
-      polyglot (~> 0.3)
-    ttfunk (1.7.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  asciidoctor
-  asciidoctor-pdf
-  coderay
-  pygments.rb
-  rouge
-  tilt
-
-BUNDLED WITH
-   2.5.16
diff --git a/pkgs/tools/typesetting/asciidoctor/default.nix b/pkgs/tools/typesetting/asciidoctor/default.nix
deleted file mode 100644
index 43218736abc1..000000000000
--- a/pkgs/tools/typesetting/asciidoctor/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "asciidoctor";
-  gemdir = ./.;
-
-  exes = [
-    "asciidoctor"
-    "asciidoctor-pdf"
-  ];
-
-  passthru = {
-    updateScript = bundlerUpdateScript "asciidoctor";
-  };
-
-  meta = with lib; {
-    description = "Faster Asciidoc processor written in Ruby";
-    homepage = "https://asciidoctor.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      gpyh
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/typesetting/asciidoctor/gemset.nix b/pkgs/tools/typesetting/asciidoctor/gemset.nix
deleted file mode 100644
index 675e85555138..000000000000
--- a/pkgs/tools/typesetting/asciidoctor/gemset.nix
+++ /dev/null
@@ -1,300 +0,0 @@
-{
-  addressable = {
-    dependencies = [ "public_suffix" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
-      type = "gem";
-    };
-    version = "2.8.7";
-  };
-  afm = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06kj9hgd0z8pj27bxp2diwqh6fv7qhwwm17z64rhdc4sfn76jgn8";
-      type = "gem";
-    };
-    version = "0.2.2";
-  };
-  Ascii85 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1c62cx96r0v265mywnlik43qx0wf6bjbzl54qa47x6dzjg861mvk";
-      type = "gem";
-    };
-    version = "1.1.1";
-  };
-  asciidoctor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1wyxgwmnz9bw377r3lba26b090hbsq9qnbw8575a1prpy83qh82j";
-      type = "gem";
-    };
-    version = "2.0.23";
-  };
-  asciidoctor-pdf = {
-    dependencies = [
-      "asciidoctor"
-      "concurrent-ruby"
-      "matrix"
-      "prawn"
-      "prawn-icon"
-      "prawn-svg"
-      "prawn-table"
-      "prawn-templates"
-      "treetop"
-      "ttfunk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ybkw3xjv75xsc0wbwg76bk83sfspr50k2phshpvh9ynchli8jh3";
-      type = "gem";
-    };
-    version = "2.3.19";
-  };
-  coderay = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0jvxqxzply1lwp7ysn94zjhh57vc14mcshw1ygw14ib8lhc00lyw";
-      type = "gem";
-    };
-    version = "1.1.3";
-  };
-  concurrent-ruby = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0chwfdq2a6kbj6xz9l6zrdfnyghnh32si82la1dnpa5h75ir5anl";
-      type = "gem";
-    };
-    version = "1.3.4";
-  };
-  css_parser = {
-    dependencies = [ "addressable" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17i0fn99kswvfps8r698zw2cr16rc98xdrl0d26y36rv3vhdqh0r";
-      type = "gem";
-    };
-    version = "1.19.1";
-  };
-  hashery = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0qj8815bf7q6q7llm5rzdz279gzmpqmqqicxnzv066a020iwqffj";
-      type = "gem";
-    };
-    version = "2.1.2";
-  };
-  matrix = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1h2cgkpzkh3dd0flnnwfq6f3nl2b1zff9lvqz8xs853ssv5kq23i";
-      type = "gem";
-    };
-    version = "0.4.2";
-  };
-  pdf-core = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1fz0yj4zrlii2j08kaw11j769s373ayz8jrdhxwwjzmm28pqndjg";
-      type = "gem";
-    };
-    version = "0.9.0";
-  };
-  pdf-reader = {
-    dependencies = [
-      "Ascii85"
-      "afm"
-      "hashery"
-      "ruby-rc4"
-      "ttfunk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0n0pp7blk3np3fqsb54l34fsamrww80cp3dhlhskfayg7542mrv1";
-      type = "gem";
-    };
-    version = "2.12.0";
-  };
-  polyglot = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
-      type = "gem";
-    };
-    version = "0.3.5";
-  };
-  prawn = {
-    dependencies = [
-      "pdf-core"
-      "ttfunk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1g9avv2rprsjisdk137s9ljr05r7ajhm78hxa1vjsv0jyx22f1l2";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  prawn-icon = {
-    dependencies = [ "prawn" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1xdnjik5zinnkjavmybbh2s52wzcpb8hzaqckiv0mxp0vs0x9j6s";
-      type = "gem";
-    };
-    version = "3.0.0";
-  };
-  prawn-svg = {
-    dependencies = [
-      "css_parser"
-      "matrix"
-      "prawn"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "143sfwadbdrgi57am8ikalryjijdyl82h2sdc1cns3wl6b9pkzxg";
-      type = "gem";
-    };
-    version = "0.34.2";
-  };
-  prawn-table = {
-    dependencies = [ "prawn" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1nxd6qmxqwl850icp18wjh5k0s3amxcajdrkjyzpfgq0kvilcv9k";
-      type = "gem";
-    };
-    version = "0.2.2";
-  };
-  prawn-templates = {
-    dependencies = [
-      "pdf-reader"
-      "prawn"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1w9irn3rllm992c6j7fsx81gg539i7yy8zfddyw7q53hnlys0yhi";
-      type = "gem";
-    };
-    version = "0.1.2";
-  };
-  public_suffix = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0vqcw3iwby3yc6avs1vb3gfd0vcp2v7q310665dvxfswmcf4xm31";
-      type = "gem";
-    };
-    version = "6.0.1";
-  };
-  "pygments.rb" = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "14xhvfnj188pypy6pxj29hrn60pznv6dc4ycdgyd6jv2d769wwj1";
-      type = "gem";
-    };
-    version = "3.0.0";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1j9p66pmfgxnzp76ksssyfyqqrg7281dyi3xyknl3wwraaw7a66p";
-      type = "gem";
-    };
-    version = "3.3.9";
-  };
-  rouge = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0r0b48945hakgy0y7lg6h1bb7pkfz8jqd0r6777f80ij3sansvbs";
-      type = "gem";
-    };
-    version = "4.4.0";
-  };
-  ruby-rc4 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "00vci475258mmbvsdqkmqadlwn6gj9m01sp7b5a3zd90knil1k00";
-      type = "gem";
-    };
-    version = "0.1.5";
-  };
-  tilt = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0kds7wkxmb038cwp6ravnwn8k65ixc68wpm8j5jx5bhx8ndg4x6z";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  treetop = {
-    dependencies = [ "polyglot" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0adc8qblz8ii668r3rksjx83p675iryh52rvdvysimx2hkbasj7d";
-      type = "gem";
-    };
-    version = "1.6.12";
-  };
-  ttfunk = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "15iaxz9iak5643bq2bc0jkbjv8w2zn649lxgvh5wg48q9d4blw13";
-      type = "gem";
-    };
-    version = "1.7.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4bb78987a428..1d1b5cbdd13e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2465,8 +2465,6 @@ with pkgs;
     enableExtraPlugins = true;
   };
 
-  asciidoctor = callPackage ../tools/typesetting/asciidoctor { };
-
   asciidoctor-with-extensions = callPackage ../tools/typesetting/asciidoctor-with-extensions { };
 
   b2sum = callPackage ../tools/security/b2sum {
