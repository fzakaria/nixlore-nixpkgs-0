From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rubyPackages: update
Date: Wed, 17 Sep 2025 08:01:24 +0000
Message-ID: <443679.patch.67d3432a25d5@nixpkgs.nixlore.dev>
In-Reply-To: <443679@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679/commits/67d3432a25d5f1dc8e2b4a9538923fd8629037d8
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ruby-packages.nix | 1369 +++++++++++++-----------------
 1 file changed, 568 insertions(+), 801 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 781b6c7cce22..7d5d53b82af6 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -1,59 +1,203 @@
 {
+  actioncable = {
+    dependencies = [
+      "actionpack"
+      "activesupport"
+      "nio4r"
+      "websocket-driver"
+      "zeitwerk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "18nn95z23m7cpfsypfnlvpblj9rbnkddbs396nljiflznc6v473g";
+      type = "gem";
+    };
+    version = "8.0.2.1";
+  };
+  actionmailbox = {
+    dependencies = [
+      "actionpack"
+      "activejob"
+      "activerecord"
+      "activestorage"
+      "activesupport"
+      "mail"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1bbc1a2m8zp0ci2js8wz00fgyamkflkjimn1dz0632a43viwda4f";
+      type = "gem";
+    };
+    version = "8.0.2.1";
+  };
   actionmailer = {
-    dependencies = [ "actionpack" ];
+    dependencies = [
+      "actionpack"
+      "actionview"
+      "activejob"
+      "activesupport"
+      "mail"
+      "rails-dom-testing"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15d35jhy32awgmw228yhjxpn8nknrlnb9bsyhb631g7h3mjam1ra";
+      sha256 = "176vgl9rhy9xqi5i1qdgw4ny8sr6jw32zjsq109sn7jl0j6lvq8d";
       type = "gem";
     };
-    version = "0.6.1";
+    version = "8.0.2.1";
   };
   actionpack = {
+    dependencies = [
+      "actionview"
+      "activesupport"
+      "nokogiri"
+      "rack"
+      "rack-session"
+      "rack-test"
+      "rails-dom-testing"
+      "rails-html-sanitizer"
+      "useragent"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0li02k7s2hxh7v0xlzr3pc2hblnhazpy5davjdm1w2z18l17ahix";
+      sha256 = "02ibk3ldqs1xk74b8lycqh1g6bm4vj5ph8bjlln1brfv64df3rv1";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "8.0.2.1";
+  };
+  actiontext = {
+    dependencies = [
+      "actionpack"
+      "activerecord"
+      "activestorage"
+      "activesupport"
+      "globalid"
+      "nokogiri"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1f6n43v5r9d0nq09g66rfkqfmx6pv89v01bvd731bndrrysv7i0c";
+      type = "gem";
+    };
+    version = "8.0.2.1";
+  };
+  actionview = {
+    dependencies = [
+      "activesupport"
+      "builder"
+      "erubi"
+      "rails-dom-testing"
+      "rails-html-sanitizer"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0izkrdg7r7432mw99d7cwhsr5s9whl3aqh5946i88yqbrc6d59if";
+      type = "gem";
+    };
+    version = "8.0.2.1";
+  };
+  activejob = {
+    dependencies = [
+      "activesupport"
+      "globalid"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "129bldx70vahaargg0spx5sdqw378591gbrq7b0zm3pc0zdg5rfn";
+      type = "gem";
+    };
+    version = "8.0.2.1";
+  };
+  activemodel = {
+    dependencies = [ "activesupport" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1i3y0ynf16cgc9p28603pxva528a91jgh8nz2d0q8cb5p36vdfhp";
+      type = "gem";
+    };
+    version = "8.0.2.1";
   };
   activerecord = {
+    dependencies = [
+      "activemodel"
+      "activesupport"
+      "timeout"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1wbdijshd3dqgzwhdpb32ig6rz8my5zkmanj32fqiwskvmxnwmd6";
+      type = "gem";
+    };
+    version = "8.0.2.1";
+  };
+  activestorage = {
+    dependencies = [
+      "actionpack"
+      "activejob"
+      "activerecord"
+      "activesupport"
+      "marcel"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xyjvy9w2sgz175r5xd9b75mhaj3my8v91rjdaiy91giy1fzmbkn";
+      sha256 = "1y3nmzzr17fzxxi9vwi1lc3vc58x1j0i6s56wq0y4wal26g3vfs3";
       type = "gem";
     };
-    version = "3.2.14";
+    version = "8.0.2.1";
   };
   activesupport = {
     dependencies = [
+      "base64"
+      "benchmark"
+      "bigdecimal"
+      "concurrent-ruby"
+      "connection_pool"
+      "drb"
       "i18n"
-      "multi_json"
+      "logger"
+      "minitest"
+      "securerandom"
+      "tzinfo"
+      "uri"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fyxqkkws4px4lzkbcqzp0bwai7nn7jk4p0bgfy0dny9cwm0qc9r";
+      sha256 = "1ik1sm5sizrsnr3di0klh7rvsy9r9mmd805fv5srk66as5psf184";
       type = "gem";
     };
-    version = "3.2.22.5";
+    version = "8.0.2.1";
   };
   addressable = {
-    dependencies = [ "public_suffix" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
+      sha256 = "0mpn7sbjl477h56gmxsjqb89r5s3w7vx5af994ssgc3iamvgzgvs";
       type = "gem";
     };
-    version = "2.8.7";
+    version = "2.4.0";
   };
   ansi = {
     groups = [ "default" ];
@@ -225,32 +369,16 @@
     };
     version = "3.1.0";
   };
-  certified = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1706p6p0a8adyvd943af2a3093xakvislgffw3v9dvp7j07dyk5a";
-      type = "gem";
-    };
-    version = "1.0.0";
-  };
   cf-uaa-lib = {
-    dependencies = [
-      "addressable"
-      "base64"
-      "httpclient"
-      "json"
-      "mutex_m"
-    ];
+    dependencies = [ "multi_json" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dp89j7q4zllfn9yn5z0ld2v0sd8s6c9jkcbr6w1n0cy04lf2miw";
+      sha256 = "1b0cfdarhqm5cf1xy2ifrgb0iijp9cjjdllfgy60fyzq6a9hfb2z";
       type = "gem";
     };
-    version = "4.0.9";
+    version = "2.0.1";
   };
   cf-uaac = {
     dependencies = [
@@ -258,7 +386,7 @@
       "em-http-request"
       "eventmachine"
       "highline"
-      "json"
+      "json_pure"
       "launchy"
       "rack"
     ];
@@ -266,10 +394,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1la4h74fxbx0dlb7mh3mkyh0vns25l3q87221vm7fg9pcx9qfy91";
+      sha256 = "0myj0rii0pnmwfhd117dydx0x2g76012jdlakca0362z6lidnvi4";
       type = "gem";
     };
-    version = "4.28.0";
+    version = "2.0.3";
   };
   charlock_holmes = {
     groups = [ "default" ];
@@ -281,16 +409,15 @@
     };
     version = "0.7.9";
   };
-  childprocess = {
-    dependencies = [ "logger" ];
+  claide = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v5nalaarxnfdm6rxb7q6fmc6nx097jd630ax6h9ch7xw95li3cs";
+      sha256 = "1lpm76j8d648i4f41kk7gkc2kgvfsjvw0sf8zknlr1gm38q68i75";
       type = "gem";
     };
-    version = "5.1.0";
+    version = "0.9.1";
   };
   clamp = {
     groups = [ "default" ];
@@ -634,20 +761,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xfshhlz808f8639wc88wgls1mww35sid8rd55vn0a4yqajf4vh9";
+      sha256 = "1907v9q1zcqmmyqzhzych5l7qifgls2rlbnbhy5vzyr7i7yicaz1";
       type = "gem";
     };
-    version = "1.11.1";
+    version = "1.12.2";
   };
   colorator = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0f7wvpam948cglrciyqd798gdc6z3cfijciavd0dfixgaypmvy72";
+      sha256 = "09zp15hyd9wlbgf1kmrf4rnry8cpvh1h9fj7afarlqcy4hrfdpvs";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "0.1";
   };
   colored = {
     groups = [ "default" ];
@@ -669,17 +796,6 @@
     };
     version = "4.0.3";
   };
-  commonmarker = {
-    dependencies = [ "ruby-enum" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1pmjm87p0hxnknp33cxyvkgbr1swfp9gcznssmalm9z8kwyancb9";
-      type = "gem";
-    };
-    version = "0.17.13";
-  };
   concurrent-ruby = {
     groups = [ "default" ];
     platforms = [ ];
@@ -721,6 +837,16 @@
     };
     version = "4.0.4";
   };
+  crass = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0pfl5c0pyqaparxaqxi6s4gfl21bdldwiawrc0aknyvflli60lfw";
+      type = "gem";
+    };
+    version = "1.0.6";
+  };
   csv = {
     groups = [ "default" ];
     platforms = [ ];
@@ -824,34 +950,15 @@
     version = "1.0.2";
   };
   dip = {
-    dependencies = [
-      "json-schema"
-      "public_suffix"
-      "thor"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0b3p0mjz6l4dya5k8z0nsq186r1yvkbkrwaqgrg23lr96l24r381";
-      type = "gem";
-    };
-    version = "8.2.5";
-  };
-  dnsruby = {
-    dependencies = [
-      "base64"
-      "logger"
-      "simpleidn"
-    ];
+    dependencies = [ "thor" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06pis5wwpan5flpbc7qj62d377zvm5bhbp11jkx14w0y6xw09h1r";
+      sha256 = "164f5fbdb3mkm026ql1gnvm467hm5r3r6rnypmcv7xwqk58g1vg9";
       type = "gem";
     };
-    version = "1.73.0";
+    version = "8.1.0";
   };
   do_sqlite3 = {
     dependencies = [ "data_objects" ];
@@ -894,6 +1001,26 @@
     };
     version = "3.1.8";
   };
+  drb = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0wrkl7yiix268s2md1h6wh91311w95ikd8fy8m5gx589npyxc00b";
+      type = "gem";
+    };
+    version = "2.2.3";
+  };
+  e2mmap = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0n8gxjb63dck3vrmsdcqqll7xs7f3wk78mw8w0gdk9wp5nx6pvj5";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
   elftools = {
     dependencies = [ "bindata" ];
     groups = [ "default" ];
@@ -936,19 +1063,15 @@
     };
     version = "0.3.3";
   };
-  em-websocket = {
-    dependencies = [
-      "eventmachine"
-      "http_parser.rb"
-    ];
+  erb = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a66b0kjk6jx7pai9gc7i27zd0a128gy73nmas98gjz6wjyr4spm";
+      sha256 = "03vcq8g8rxdq8njp9j9k9fxwjw19q4m08c7lxjs0yc6l8f0ja3yk";
       type = "gem";
     };
-    version = "0.5.3";
+    version = "5.0.2";
   };
   erb-formatter = {
     dependencies = [ "syntax_tree" ];
@@ -977,10 +1100,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kd7c61f28f810fgxg480j7457nlvqarza9c2ra0zhav0dd80288";
+      sha256 = "1d73yry0y96db22ks0bacjjjhwnbnajslipima3ayhq2cavpsiia";
       type = "gem";
     };
-    version = "0.15.0";
+    version = "0.17.0";
   };
   eventmachine = {
     groups = [ "default" ];
@@ -1134,10 +1257,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cjyqi1n6zpy8bhm9g40wq1ch20bi8dyfqrsgsjhxrg6kkkbj18a";
+      sha256 = "18jdg7y4746pfisvab6i3j1vl61bzhiap52dv8sf2i5g0kybian8";
       type = "gem";
     };
-    version = "1.2.0";
+    version = "1.2.1";
   };
   forwardable = {
     groups = [ "default" ];
@@ -1149,16 +1272,6 @@
     };
     version = "1.3.3";
   };
-  forwardable-extended = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "15zcqfxfvsnprwm8agia85x64vjzr2w0xn9vxfnxzgcv8s699v0v";
-      type = "gem";
-    };
-    version = "2.6.0";
-  };
   gdk3 = {
     dependencies = [
       "cairo-gobject"
@@ -1194,10 +1307,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vgklpmhdz98xayln5hhqv4ffdyrglzwdixkn5gsk9rj94pkymc0";
+      sha256 = "0n3r6p1lrcwq2y3fzbj350qai0z8giz8wjhhxall8qkvacrcbb6w";
       type = "gem";
     };
-    version = "3.0.1";
+    version = "2.1.0";
   };
   gettext = {
     dependencies = [
@@ -1231,62 +1344,35 @@
     version = "4.3.3";
   };
   git = {
-    dependencies = [
-      "addressable"
-      "rchardet"
-    ];
+    dependencies = [ "rchardet" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0w3xhay1z7qx9ab04wmy5p4f1fadvqa6239kib256wsiyvcj595h";
+      sha256 = "1wd0rvz6cybqm9svcx427hgpcz804am64s0sxxrh72i9m16vm5by";
       type = "gem";
     };
-    version = "1.19.1";
+    version = "1.11.0";
   };
   github-pages = {
     dependencies = [
       "github-pages-health-check"
       "jekyll"
-      "jekyll-avatar"
       "jekyll-coffeescript"
-      "jekyll-commonmark-ghpages"
-      "jekyll-default-layout"
       "jekyll-feed"
       "jekyll-gist"
       "jekyll-github-metadata"
       "jekyll-mentions"
-      "jekyll-optional-front-matter"
       "jekyll-paginate"
-      "jekyll-readme-index"
       "jekyll-redirect-from"
-      "jekyll-relative-links"
-      "jekyll-remote-theme"
       "jekyll-sass-converter"
       "jekyll-seo-tag"
       "jekyll-sitemap"
-      "jekyll-swiss"
-      "jekyll-theme-architect"
-      "jekyll-theme-cayman"
-      "jekyll-theme-dinky"
-      "jekyll-theme-hacker"
-      "jekyll-theme-leap-day"
-      "jekyll-theme-merlot"
-      "jekyll-theme-midnight"
-      "jekyll-theme-minimal"
-      "jekyll-theme-modernist"
-      "jekyll-theme-primer"
-      "jekyll-theme-slate"
-      "jekyll-theme-tactile"
-      "jekyll-theme-time-machine"
-      "jekyll-titles-from-headings"
       "jemoji"
       "kramdown"
-      "kramdown-parser-gfm"
       "liquid"
+      "listen"
       "mercenary"
-      "minima"
-      "nokogiri"
       "rouge"
       "terminal-table"
     ];
@@ -1294,15 +1380,15 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mfpk7bldjggbprc1n3slkg6zm0zga9zda6l2lw0kmg2miicr4k4";
+      sha256 = "15ngq2x2i4m7dp87lczv7w5xh5qxqnhn898jyaahgl6wgcq8fggc";
       type = "gem";
     };
-    version = "207";
+    version = "87";
   };
   github-pages-health-check = {
     dependencies = [
       "addressable"
-      "dnsruby"
+      "net-dns"
       "octokit"
       "public_suffix"
       "typhoeus"
@@ -1311,10 +1397,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07k88nxkfqa44vklm320p3jfxkvzmn1cfnydajlzdhgc21i70ybh";
+      sha256 = "0x1ccwi3nfb1s3lv9px6lx3fjbn0s1g1v1cm0jcs2gb2zixgn4nf";
       type = "gem";
     };
-    version = "1.16.1";
+    version = "1.1.0";
   };
   gitlab-markup = {
     groups = [ "default" ];
@@ -1340,6 +1426,17 @@
     };
     version = "4.3.3";
   };
+  globalid = {
+    dependencies = [ "activesupport" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1sbw6b66r7cwdx3jhs46s4lr991969hvigkjpbdl7y3i31qpdgvh";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
   gobject-introspection = {
     dependencies = [ "glib2" ];
     groups = [ "default" ];
@@ -1466,22 +1563,6 @@
     };
     version = "1.4.3";
   };
-  http = {
-    dependencies = [
-      "addressable"
-      "http-cookie"
-      "http-form_data"
-      "llhttp-ffi"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0z8x4c2bcg05x7ffrjy47cwarfqzlg8kcfxchk5jcfdyx7c04265";
-      type = "gem";
-    };
-    version = "5.3.1";
-  };
   http-accept = {
     groups = [ "default" ];
     platforms = [ ];
@@ -1503,16 +1584,6 @@
     };
     version = "1.0.8";
   };
-  http-form_data = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1wx591jdhy84901pklh1n9sgh74gnvq1qyqxwchni1yrc49ynknc";
-      type = "gem";
-    };
-    version = "2.3.0";
-  };
   "http_parser.rb" = {
     groups = [ "default" ];
     platforms = [ ];
@@ -1540,10 +1611,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "038qvz7kd3cfxk8bvagqhakx68pfbnmghpdkx7573wbf0maqp9a3";
+      sha256 = "03sx3ahz1v5kbqjwxj48msw3maplpp2iyzs22l4jrzrqh4zmgfnf";
       type = "gem";
     };
-    version = "0.9.5";
+    version = "1.14.7";
   };
   iconv = {
     groups = [ "default" ];
@@ -1565,30 +1636,30 @@
     };
     version = "0.1.5";
   };
-  indieweb-endpoints = {
-    dependencies = [
-      "http"
-      "link-header-parser"
-      "nokogiri"
-    ];
+  io-console = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yqy5clqrqwprmk8vwzni0vdgyvbzm5x36bj33qhv5b11kgskbwp";
+      sha256 = "1jszj95hazqqpnrjjzr326nn1j32xmsc9xvd97mbcrrgdc54858y";
       type = "gem";
     };
-    version = "8.0.0";
+    version = "0.8.1";
   };
-  io-console = {
+  irb = {
+    dependencies = [
+      "pp"
+      "rdoc"
+      "reline"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jszj95hazqqpnrjjzr326nn1j32xmsc9xvd97mbcrrgdc54858y";
+      sha256 = "1fpxa2m83rb7xlzs57daqwnzqjmz6j35xr7zb15s73975sak4br2";
       type = "gem";
     };
-    version = "0.8.1";
+    version = "1.15.2";
   };
   jaro_winkler = {
     groups = [ "default" ];
@@ -1602,30 +1673,26 @@
   };
   jbuilder = {
     dependencies = [
+      "actionview"
       "activesupport"
-      "multi_json"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vf56x04iabv4a04sj3z02bsadpnplxqzrpkqlpfnk178xljjyi1";
+      sha256 = "0hmvz9lhx37x43gnms17hfczjwfj7i9xfvzxnh611vv0zxv67cjf";
       type = "gem";
     };
-    version = "2.6.4";
+    version = "2.14.1";
   };
   jekyll = {
     dependencies = [
-      "addressable"
       "colorator"
-      "em-websocket"
-      "i18n"
       "jekyll-sass-converter"
       "jekyll-watch"
       "kramdown"
       "liquid"
       "mercenary"
-      "pathutil"
       "rouge"
       "safe_yaml"
     ];
@@ -1633,10 +1700,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ci1v1mpad36191vzbm1050dxccwv6ky4yhdyvskmqxa6cf6v21j";
+      sha256 = "1l1kq96bps29sx1cawbn4p9al4cljkywlr02zwgbcdwrr0211rhp";
       type = "gem";
     };
-    version = "3.9.0";
+    version = "3.1.6";
   };
   jekyll-archives = {
     dependencies = [ "jekyll" ];
@@ -1644,125 +1711,70 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xkm6f0zvb7mb89nyqncids1rqm6a90smjg23zlaryqj4bi8rg9d";
-      type = "gem";
-    };
-    version = "2.3.0";
-  };
-  jekyll-avatar = {
-    dependencies = [ "jekyll" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "03bys2pl60vq92skfhlfqr2j68zhfjc86jffpg32f94wzjk8n0wk";
+      sha256 = "15s2pncica46l6aghyw71v8l5aaxazsiyjn5539bls4kpsqz9bb3";
       type = "gem";
     };
-    version = "0.7.0";
+    version = "2.1.1";
   };
   jekyll-coffeescript = {
-    dependencies = [
-      "coffee-script"
-      "coffee-script-source"
-    ];
+    dependencies = [ "coffee-script" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06qf4j9f6ysjb4bq6gsdaiz2ksmhc5yb484v458ra3s6ybccqvvy";
+      sha256 = "19nkqbaxqbzqbfbi7sgshshj2krp9ap88m9fc5pa6mglb2ypk3hg";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "1.0.1";
   };
-  jekyll-commonmark = {
+  jekyll-favicon = {
     dependencies = [
-      "commonmarker"
       "jekyll"
+      "mini_magick"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15kr36k56l4fh8yp7qswn9m91v7sa5kr2vq9w40li16z4n4akk57";
+      sha256 = "0gxz6db4gdz2x305xlfxi3lanndbx2nagqfl8qjnjzshxzq7zdyr";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "0.2.9";
   };
-  jekyll-commonmark-ghpages = {
-    dependencies = [
-      "commonmarker"
-      "jekyll-commonmark"
-      "rouge"
-    ];
+  jekyll-feed = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bhpk7iiz2p0hha650zxqq7rlbfj92m9qxxxasarrswszl4pcvp7";
+      sha256 = "0jq7048yynabd9c1s171bb0wp1qqkh00n1q15w16fdp4hrvvjmsh";
       type = "gem";
     };
-    version = "0.1.6";
+    version = "0.5.1";
   };
-  jekyll-default-layout = {
-    dependencies = [ "jekyll" ];
+  jekyll-gist = {
+    dependencies = [ "octokit" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "009zpd0mkmhkfp3s8yvh5mriqhil0ihv3gi2vw63flr3jz48y4kx";
+      sha256 = "1mjw9y7mqmglckn81ix9x1gqnvbxb28fbz72yhvmm5sdk2l957lr";
       type = "gem";
     };
-    version = "0.1.4";
+    version = "1.4.0";
   };
-  jekyll-favicon = {
+  jekyll-github-metadata = {
     dependencies = [
       "jekyll"
-      "mini_magick"
+      "octokit"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gxz6db4gdz2x305xlfxi3lanndbx2nagqfl8qjnjzshxzq7zdyr";
-      type = "gem";
-    };
-    version = "0.2.9";
-  };
-  jekyll-feed = {
-    dependencies = [ "jekyll" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1lx8nvkhd8l1wm3b6s506rycwbmpbzbsbjl65p21asjz6vbwf1ir";
+      sha256 = "0psxsfbic425qhniz0nxfr0qqjdwji06x66jpqxpyn9js0iqh5hj";
       type = "gem";
     };
-    version = "0.13.0";
-  };
-  jekyll-gist = {
-    dependencies = [ "octokit" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "03wz9j6yq3552nzf4g71qrdm9pfdgbm68abml9sjjgiaan1n8ns9";
-      type = "gem";
-    };
-    version = "1.5.0";
-  };
-  jekyll-github-metadata = {
-    dependencies = [
-      "jekyll"
-      "octokit"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0r4m7r4qyd3pqkp5xlyp3zzy47i18kjgwq995nrspysgkmc4qmw1";
-      type = "gem";
-    };
-    version = "2.13.0";
+    version = "2.0.2";
   };
   jekyll-mentions = {
     dependencies = [
@@ -1773,21 +1785,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1r81nbw598s485jsppbpy9kwa471w1rdkpdn3a1mq0swg87cp67v";
-      type = "gem";
-    };
-    version = "1.5.1";
-  };
-  jekyll-optional-front-matter = {
-    dependencies = [ "jekyll" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06vnxcmgkxm5nvrpv89qq0afjlxmadv63nh4ryglcwhlf4fhdp7c";
+      sha256 = "1ps50b62gn6dp7ga5wg5x4j1vr9wlw91sqhv9pkmbbv805w5fxbq";
       type = "gem";
     };
-    version = "0.3.2";
+    version = "1.1.3";
   };
   jekyll-paginate = {
     groups = [ "default" ];
@@ -1799,53 +1800,16 @@
     };
     version = "1.1.0";
   };
-  jekyll-readme-index = {
-    dependencies = [ "jekyll" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0chybr1zgnrmc7zf6psszcqnlrcy2jar8h77kci51lxj8vgc8k6p";
-      type = "gem";
-    };
-    version = "0.3.0";
-  };
   jekyll-redirect-from = {
     dependencies = [ "jekyll" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cwpr1z7irar81nm60prvl8ywadc82xhpdxs50n7kiic6q6lkjsb";
+      sha256 = "1s85rsjl7jd783iiwzd3vq84qcmcz86frl7mjhhlipski60x5fjp";
       type = "gem";
     };
-    version = "0.15.0";
-  };
-  jekyll-relative-links = {
-    dependencies = [ "jekyll" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0vfx90ajxyj24lz406k3pqknlbzy8nqs7wpz0in4ps9rggsh24yi";
-      type = "gem";
-    };
-    version = "0.6.1";
-  };
-  jekyll-remote-theme = {
-    dependencies = [
-      "addressable"
-      "jekyll"
-      "rubyzip"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "01f69d5wx9ra0y42j1789x09qhg469apb1i85q1n12aadhynfvkb";
-      type = "gem";
-    };
-    version = "0.4.1";
+    version = "0.11.0";
   };
   jekyll-sass-converter = {
     dependencies = [ "sass" ];
@@ -1853,10 +1817,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "008ikh5fk0n6ri54mylcl8jn0mq8p2nfyfqif2q3pp0lwilkcxsk";
+      sha256 = "1xqmlr87xmzpalf846gybkbfqkj48y3fva81r7c7175my9p4ykl1";
       type = "gem";
     };
-    version = "1.5.2";
+    version = "1.3.0";
   };
   jekyll-seo-tag = {
     dependencies = [ "jekyll" ];
@@ -1864,241 +1828,31 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p9fl2r4ni10lbx143zp41caldjs4hg27az5wg42sbwzb7s6z66m";
+      sha256 = "0y0szawdxs00qz13plxdfgy9njw40m0jcmg9l3ng2q0b2wnhf3cb";
       type = "gem";
     };
-    version = "2.6.1";
+    version = "2.0.0";
   };
   jekyll-sitemap = {
-    dependencies = [ "jekyll" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0622rwsn5i0m5xcyzdn86l68wgydqwji03lqixdfm1f1xdfqrq0d";
+      sha256 = "1sg0yzhzja2lw48w5l23l3612pig5c2x4hf883c8bgz0rvr81di1";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "0.10.0";
   };
   jekyll-spaceship = {
-    dependencies = [
-      "gemoji"
-      "jekyll"
-      "nokogiri"
-      "rainbow"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "142bp48vq9aqwpqig54anbv7ncwqv1h78mbqhckmnx0glnqlkyzh";
-      type = "gem";
-    };
-    version = "0.10.2";
-  };
-  jekyll-swiss = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "18w893f2snpbvgl80jnmq3xxsl5yi5a5qm11iy3gx0d8viasi6f2";
-      type = "gem";
-    };
-    version = "1.0.0";
-  };
-  jekyll-theme-architect = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0v4y0lqg1x7b94zw922qp6f3fixni9l4b9d1yavr1nswf8jmpcya";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-cayman = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1wdbvmnabzlqpq8hj7k5h9bwv96k05rx8z45f1mkqrbmy0x9gxmf";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-dinky = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0dxs6c13fas8wbcigvs8d70p7601g627i3mpchcpapwj8cfd631v";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-hacker = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06283hj1yihyir1s60jq35950hns1lda04pa6qndvjvpwrslwnhf";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-leap-day = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1pw1qbrq2f8gyzrmwxdlsqhkzpk5cdv594aia7f6wwdxm6sjvhp2";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-merlot = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1iiaqxyfgrrsgrsbvmzfwz8m4jwx73cxvy9zw81ir5pxpbhf0rwl";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-midnight = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jbna13cjfqd3i1m4vp8izznkxn1w1ih54zdyz004g32fwpcqbpp";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-minimal = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "078rlgpc902f5kslxj2zc85y53ywngbx81zhwvz1p0nbil4f4k1s";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-modernist = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0a7gg944c1d730ss0fx9qvxwfabwsyd3xgyfwr18cx22zx9mbbvm";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-primer = {
-    dependencies = [
-      "jekyll"
-      "jekyll-github-metadata"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0c7p3393mr3znjpvz3plbrws9jdwcz3872v9f027p7hqffhhmh9k";
-      type = "gem";
-    };
-    version = "0.5.4";
-  };
-  jekyll-theme-slate = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "026p01a5jr42gar6d1kwrr39jd40h91ilvkn8969hydv7yd0ld67";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-tactile = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1904cbjrv7mqkrzhwlip18krr6jk8fkzrxkyq139b20rbkp1qx5y";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-theme-time-machine = {
-    dependencies = [
-      "jekyll"
-      "jekyll-seo-tag"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "010gzncy2vav0rdga78x4ls0dda400lxy186knsl72yk8pa807n0";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  jekyll-titles-from-headings = {
-    dependencies = [ "jekyll" ];
+    dependencies = [ "nokogiri" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10c4sa3gwyidmkcs8h6223lmqpw3h09mn7w8hxfppsk1wda6fdkp";
+      sha256 = "0spwqvcimrhx8bmws8vzh5siray3i80b5cm8aqncfbj4al69fdvb";
       type = "gem";
     };
-    version = "0.5.3";
+    version = "0.4.1";
   };
   jekyll-watch = {
     dependencies = [ "listen" ];
@@ -2106,29 +1860,26 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qd7hy1kl87fl7l0frw5qbn22x7ayfzlv9a5ca1m59g0ym1ysi5w";
+      sha256 = "1f0p3jbvp9gafbddkbpk78gb6837d2qdhw97py3svsk3d9vkbcdn";
       type = "gem";
     };
-    version = "2.2.1";
+    version = "1.5.1";
   };
   jekyll-webmention_io = {
     dependencies = [
       "htmlbeautifier"
       "jekyll"
       "json"
-      "openssl"
       "string_inflection"
-      "uglifier"
-      "webmention"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "OOjCoBKKzgmylgDumA2H6+b+633Wox4dE4uHLqcbuA8=";
+      sha256 = "18xqb812y8a4cixsjp4nr21dz4rpsgq9rn4k4q85vs5r18lavpkn";
       type = "gem";
     };
-    version = "4.1.0";
+    version = "2.0.8";
   };
   jemoji = {
     dependencies = [
@@ -2140,10 +1891,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yd77r5jvh9chf5qcp6z63gg40yp5n1sr7nv1hlmbq3xjzlhs6h6";
+      sha256 = "090zxsm77ag8phb8c3mhrqcivq1kazs10srqnxc8wjbvcp37qrdi";
       type = "gem";
     };
-    version = "0.11.1";
+    version = "0.6.2";
   };
   jmespath = {
     groups = [ "default" ];
@@ -2165,20 +1916,6 @@
     };
     version = "2.13.2";
   };
-  json-schema = {
-    dependencies = [
-      "addressable"
-      "bigdecimal"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ma0k5889hzydba2ci8lqg87pxsh9zabz7jchm9cbacwsw7axgk0";
-      type = "gem";
-    };
-    version = "5.2.2";
-  };
   json_pure = {
     groups = [ "default" ];
     platforms = [ ];
@@ -2223,42 +1960,25 @@
     version = "0.9.0";
   };
   kramdown = {
-    dependencies = [ "rexml" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1vmw752c26ny2jwl0npn0gbyqwgz4hdmlpxnsld9qi9xhk5b1qh7";
-      type = "gem";
-    };
-    version = "2.3.0";
-  };
-  kramdown-parser-gfm = {
-    dependencies = [ "kramdown" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a8pb3v951f4x7h968rqfsa19c8arz21zw1vaj42jza22rap8fgv";
+      sha256 = "05ljwi07hjjwgnjg19sg8mkyxf1an5xn8kn1717d5qrrqkzn3zq1";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.11.1";
   };
   kramdown-rfc2629 = {
-    dependencies = [
-      "certified"
-      "json_pure"
-      "kramdown"
-      "kramdown-parser-gfm"
-    ];
+    dependencies = [ "kramdown" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fp062fcp85p71pz4l470006b7g0v3yfll84zp6if9fillmkvhms";
+      sha256 = "1ay4jy434mpcn72l1rx2cj2gp8lv0z8r5skxyzs1r79yljmxkx4b";
       type = "gem";
     };
-    version = "1.6.6";
+    version = "1.0.32";
   };
   language_server-protocol = {
     groups = [ "default" ];
@@ -2271,19 +1991,15 @@
     version = "3.17.0.5";
   };
   launchy = {
-    dependencies = [
-      "addressable"
-      "childprocess"
-      "logger"
-    ];
+    dependencies = [ "addressable" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17h522xhwi5m4n6n9m22kw8z0vy8100sz5f3wbfqj5cnrjslgf3j";
+      sha256 = "190lfbiy1vwxhbgn4nl4dcbzxvm049jwc158r2x7kq3g5khjrxa2";
       type = "gem";
     };
-    version = "3.1.1";
+    version = "2.4.3";
   };
   libxml-ruby = {
     groups = [ "default" ];
@@ -2293,65 +2009,31 @@
       sha256 = "16jfgrgb3ys7lk4b7m6s5kg3jdd5w976k6hmf1fmbpw254ahgg7i";
       type = "gem";
     };
-    version = "5.0.5";
-  };
-  link-header-parser = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1bm32imabc12rjjw8ysca55c99flcsichynfflphxy8gda07dj9x";
-      type = "gem";
-    };
-    version = "5.1.1";
-  };
-  lint_roller = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "11yc0d84hsnlvx8cpk4cbj6a4dz9pk0r1k29p0n1fz9acddq831c";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  liquid = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0zhg5ha8zy8zw9qr3fl4wgk4r5940n4128xm2pn4shpbzdbsj5by";
-      type = "gem";
-    };
-    version = "4.0.3";
-  };
-  listen = {
-    dependencies = [
-      "rb-fsevent"
-      "rb-inotify"
-    ];
+    version = "5.0.5";
+  };
+  liquid = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rwwsmvq79qwzl6324yc53py02kbrcww35si720490z5w0j497nv";
+      sha256 = "033png37ym4jrjz5bi7zb4ic4yxacwvnllm1xxmrnr4swgyyygc2";
       type = "gem";
     };
-    version = "3.9.0";
+    version = "3.0.6";
   };
-  llhttp-ffi = {
+  listen = {
     dependencies = [
-      "ffi-compiler"
-      "rake"
+      "rb-fsevent"
+      "rb-inotify"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g57iw0l3y7x50132x6a1jyssxa6pw7srh69g0d6j7ri37yaf9cs";
+      sha256 = "0zv8rdn3nwnmf5iyxv7ync46wjk8z2sxjpda1j9pjc5n2mkdz97b";
       type = "gem";
     };
-    version = "0.5.1";
+    version = "3.0.6";
   };
   locale = {
     groups = [ "default" ];
@@ -2373,6 +2055,20 @@
     };
     version = "1.7.0";
   };
+  loofah = {
+    dependencies = [
+      "crass"
+      "nokogiri"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dx316q03x6rpdbl610rdaj2vfd5s8fanixk21j4gv3h5f230nk5";
+      type = "gem";
+    };
+    version = "2.24.1";
+  };
   mab = {
     groups = [ "default" ];
     platforms = [ ];
@@ -2410,6 +2106,16 @@
     };
     version = "2.8.1";
   };
+  marcel = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vhb1sbzlq42k2pzd9v0w5ws4kjx184y8h4d63296bn57jiwzkzx";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
   markaby = {
     dependencies = [ "builder" ];
     groups = [ "default" ];
@@ -2421,6 +2127,16 @@
     };
     version = "0.9.4";
   };
+  maruku = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1r7bxpgnx2hp3g12bjrmdrpv663dfqxsdp0af69kjhxmaxpia56x";
+      type = "gem";
+    };
+    version = "0.7.3";
+  };
   matrix = {
     groups = [ "default" ];
     platforms = [ ];
@@ -2470,10 +2186,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bmmppgrwxi5riss36zc9wykk5pxrc8kwy209nb5ph4qin5b7r53";
+      sha256 = "0706xids054kgngsgnywajcwydxkhnlydvy3yb202j5c8hv7h3hb";
       type = "gem";
     };
-    version = "3.2025.0909";
+    version = "3.2025.0916";
   };
   mini_magick = {
     dependencies = [ "logger" ];
@@ -2506,20 +2222,15 @@
     };
     version = "2.8.9";
   };
-  minima = {
-    dependencies = [
-      "jekyll"
-      "jekyll-feed"
-      "jekyll-seo-tag"
-    ];
+  minitest = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gk7jmriiswda1ykjzpsw9cpiya4m9n0yrh0h6xnrc8zcfy543jj";
+      sha256 = "0mn7q9yzrwinvfvkyjiz548a4rmcwbmz2fn9nyzh4j1snin6q6rr";
       type = "gem";
     };
-    version = "2.5.1";
+    version = "5.25.5";
   };
   msgpack = {
     groups = [ "default" ];
@@ -2602,6 +2313,16 @@
     };
     version = "1.4.13";
   };
+  net-dns = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1kx45zwamdnxr5naf7r0c7f1chlz1q2rgpy43ns905k4wq5a4h4k";
+      type = "gem";
+    };
+    version = "0.20.0";
+  };
   net-http = {
     dependencies = [ "uri" ];
     groups = [ "default" ];
@@ -2710,10 +2431,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0czsh9d738kj0bmpkjnczq9j924hg103gc00i0wfyg0fzn9psnmc";
+      sha256 = "1hcwwr2h8jnqqxmf8mfb52b0dchr7pm064ingflb78wa00qhgk6m";
       type = "gem";
     };
-    version = "1.18.9";
+    version = "1.18.10";
   };
   observer = {
     groups = [ "default" ];
@@ -2761,16 +2482,6 @@
     };
     version = "1.7.4";
   };
-  openssl = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0ygfbbs3c61d32ymja2k6sznj5pr540cip9z91lhzcvsr4zmffpz";
-      type = "gem";
-    };
-    version = "3.3.0";
-  };
   optimist = {
     groups = [ "default" ];
     platforms = [ ];
@@ -2802,16 +2513,6 @@
     };
     version = "1.1.4";
   };
-  ostruct = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "04nrir9wdpc4izqwqbysxyly8y7hsfr4fsv69rw91lfi9d5fv8lm";
-      type = "gem";
-    };
-    version = "0.6.3";
-  };
   ovirt-engine-sdk = {
     dependencies = [ "json" ];
     groups = [ "default" ];
@@ -2863,18 +2564,15 @@
     version = "1.27.0";
   };
   parser = {
-    dependencies = [
-      "ast"
-      "racc"
-    ];
+    dependencies = [ "ast" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wl7frfk68q6gsf6q6j32jl5m3yc0b9x8ycxz3hy79miaj9r5mll";
+      sha256 = "1f7gmm60yla325wlnd3qkxs59qm2y0aan8ljpg6k18rwzrrfil6z";
       type = "gem";
     };
-    version = "3.3.9.0";
+    version = "2.7.2.0";
   };
   paru = {
     dependencies = [ "csv" ];
@@ -2898,17 +2596,6 @@
     };
     version = "0.8.0";
   };
-  pathutil = {
-    dependencies = [ "forwardable-extended" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "12fm93ljw9fbxmv2krki5k5wkvr7560qy8p4spvb9jiiaqv78fz4";
-      type = "gem";
-    };
-    version = "0.16.2";
-  };
   patron = {
     groups = [ "default" ];
     platforms = [ ];
@@ -2959,6 +2646,17 @@
     };
     version = "0.3.5";
   };
+  pp = {
+    dependencies = [ "prettyprint" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zxnfxjni0r9l2x42fyq0sqpnaf5nakjbap8irgik4kg1h9c6zll";
+      type = "gem";
+    };
+    version = "0.6.2";
+  };
   prettier = {
     dependencies = [
       "syntax_tree"
@@ -2984,6 +2682,16 @@
     };
     version = "1.2.1";
   };
+  prettyprint = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
   prime = {
     dependencies = [
       "forwardable"
@@ -3003,10 +2711,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gkhpdjib9zi9i27vd9djrxiwjia03cijmd6q8yj2q1ix403w3nw";
+      sha256 = "0d3i31npmlhmigcs1zlb9lksg7z7lv6nffams71wrz5rriv1n35l";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.5.1";
   };
   pry = {
     dependencies = [
@@ -3050,15 +2758,29 @@
     };
     version = "1.6.0";
   };
+  psych = {
+    dependencies = [
+      "date"
+      "stringio"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0vii1xc7x81hicdbp7dlllhmbw5w3jy20shj696n0vfbbnm2hhw1";
+      type = "gem";
+    };
+    version = "5.2.6";
+  };
   public_suffix = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g9ds2ffzljl6jjmkjffwxc1z6lh5nkqqmhhkxjk71q5ggv0rkpm";
+      sha256 = "02rqflr53584j1278hxvhxyrc6hqasv33qiqb7j186ji3s018y5c";
       type = "gem";
     };
-    version = "3.1.1";
+    version = "1.5.3";
   };
   puma = {
     dependencies = [ "nio4r" ];
@@ -3066,10 +2788,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "10hcw8ympvs95hq6n5n610mir9a0gvccxmx45j2j5lfvncj9chfb";
+      sha256 = "19cbhqf0yl74prdwybw44b7s8pp72ihr1knd2i8l9hl95k85y6qk";
       type = "gem";
     };
-    version = "7.0.2";
+    version = "7.0.3";
   };
   pwntools = {
     dependencies = [
@@ -3141,6 +2863,17 @@
     };
     version = "2.1.1";
   };
+  rack-test = {
+    dependencies = [ "rack" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qy4ylhcfdn65a5mz2hly7g9vl0g13p5a0rmm6sc0sih5ilkcnh0";
+      type = "gem";
+    };
+    version = "2.2.0";
+  };
   rackup = {
     dependencies = [
       "rack"
@@ -3157,19 +2890,75 @@
   };
   rails = {
     dependencies = [
+      "actioncable"
+      "actionmailbox"
       "actionmailer"
       "actionpack"
+      "actiontext"
+      "actionview"
+      "activejob"
+      "activemodel"
       "activerecord"
+      "activestorage"
+      "activesupport"
+      "railties"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1b5k9608wxp8hksyvnc3vvdrairyv2qldcw48cv4xrv9amhrbaqk";
+      type = "gem";
+    };
+    version = "8.0.2.1";
+  };
+  rails-dom-testing = {
+    dependencies = [
+      "activesupport"
+      "minitest"
+      "nokogiri"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "07awj8bp7jib54d0khqw391ryw8nphvqgw4bb12cl4drlx9pkk4a";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+  rails-html-sanitizer = {
+    dependencies = [
+      "loofah"
+      "nokogiri"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0q55i6mpad20m2x1lg5pkqfpbmmapk0sjsrvr1sqgnj2hb5f5z1m";
+      type = "gem";
+    };
+    version = "1.6.2";
+  };
+  railties = {
+    dependencies = [
+      "actionpack"
+      "activesupport"
+      "irb"
+      "rackup"
       "rake"
+      "thor"
+      "zeitwerk"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wk6m7y0z3z2ff61r209dbxj41gdra4m2asc138jxz3fgv1x40wa";
+      sha256 = "0k0x630ipimzv6vzhwflsjl7n1fvrmvf196mfbspha7wf4bhxr2l";
       type = "gem";
     };
-    version = "0.9.5";
+    version = "8.0.2.1";
   };
   rainbow = {
     groups = [ "default" ];
@@ -3239,10 +3028,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h1jal1sv47saxyk33nnjk2ywrsf35aar18p7mc48s2m33876wpd";
+      sha256 = "1c0r26dhdr4jiklc0g7wjmr5q56dp7hwcfa8z75khkp8mrhazfpa";
       type = "gem";
     };
-    version = "3.6.1";
+    version = "3.9.5";
   };
   rchardet = {
     groups = [ "default" ];
@@ -3254,6 +3043,20 @@
     };
     version = "1.10.0";
   };
+  rdoc = {
+    dependencies = [
+      "erb"
+      "psych"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "09lj8d16wx5byj0nbcb9wc6v9farsvgn98n91kknm18g2ggl9pcz";
+      type = "gem";
+    };
+    version = "6.14.2";
+  };
   re2 = {
     dependencies = [ "mini_portile2" ];
     groups = [ "default" ];
@@ -3341,10 +3144,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "167zy35y4sasqx7wdpv757vigxl1znphfa0xmd9xxn7zhla9qpjy";
+      sha256 = "192mzi0wgwl024pwpbfa6c2a2xlvbh3mjd75a0sakdvkl60z64ya";
       type = "gem";
     };
-    version = "2.11.2";
+    version = "2.11.3";
   };
   reline = {
     dependencies = [ "io-console" ];
@@ -3379,10 +3182,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "195c7yra7amggqj7rir0yr09r4v29c2hgkbkb21mj0jsfs3868mb";
+      sha256 = "0087vhw5ik50lxvddicns01clkx800fk5v5qnrvi3b42nrk6885j";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "2.1.1";
   };
   rexml = {
     groups = [ "default" ];
@@ -3413,10 +3216,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "102rc07d78k5bkl0s9nd1gw6wz0w0zcvg4g5sl7z9xxi4r793c35";
+      sha256 = "13amckbdknnc5491ag28y8pqbyfpbzx5n4rlmadxhd3wkrhp92c8";
       type = "gem";
     };
-    version = "3.19.0";
+    version = "1.11.1";
   };
   rpam2 = {
     groups = [ "default" ];
@@ -3487,20 +3290,18 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1gwz4ykvj69n7dm6n5w64z8zmzc7z4gb96i0y4c4plaxafplbmxd";
+      sha256 = "1cmgz34hwj5s3jwxhyl8mszs24nci12ffbrmr5jb1si74iqf739f";
       type = "gem";
     };
-    version = "3.13.5";
+    version = "3.13.6";
   };
   rubocop = {
     dependencies = [
-      "json"
-      "language_server-protocol"
-      "lint_roller"
       "parallel"
       "parser"
       "rainbow"
       "regexp_parser"
+      "rexml"
       "rubocop-ast"
       "ruby-progressbar"
       "unicode-display_width"
@@ -3509,28 +3310,24 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1x5bv4yrm02ma8qy5127arz3zx0y7cjmw7mrnffijp6gxw7z71b4";
+      sha256 = "0jrfcxs7qm2jamh44djz322c8xpg8zyllg6xyk0r0qnvk71dwlrn";
       type = "gem";
     };
-    version = "1.80.2";
+    version = "0.92.0";
   };
   rubocop-ast = {
-    dependencies = [
-      "parser"
-      "prism"
-    ];
+    dependencies = [ "parser" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ar3y8w36am483ynyzg0x8iwhn8h34y8f4agny4lyqcqbfnzd9qd";
+      sha256 = "0gkf1p8yal38nlvdb39qaiy0gr85fxfr09j5dxh8qvrgpncpnk78";
       type = "gem";
     };
-    version = "1.46.0";
+    version = "1.4.1";
   };
   rubocop-performance = {
     dependencies = [
-      "lint_roller"
       "rubocop"
       "rubocop-ast"
     ];
@@ -3538,21 +3335,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h9flnqk2f3llwf8g0mk0fvzzznfj7hsil3qg88m803pi9b06zbg";
+      sha256 = "13v66wi5l56bvp97nlmyxscq8ipkzfha1g7nlhcrbikvmrm3h5kf";
       type = "gem";
     };
-    version = "1.25.0";
-  };
-  ruby-enum = {
-    dependencies = [ "i18n" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1pys90hxylhyg969iw9lz3qai5lblf8xwbdg1g5aj52731a9k83p";
-      type = "gem";
-    };
-    version = "0.9.0";
+    version = "1.8.1";
   };
   ruby-graphviz = {
     dependencies = [ "rexml" ];
@@ -3802,15 +3588,25 @@
     };
     version = "1.6.1";
   };
+  securerandom = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1cd0iriqfsf1z91qg271sm88xjnfd92b832z49p1nd542ka96lfc";
+      type = "gem";
+    };
+    version = "0.4.1";
+  };
   semian = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17maaffasl6plaa5i5wsbp9n585z1y4rix0azv8afaz6p3rp8vqy";
+      sha256 = "13fknb3gswpfysxnkizxcdhvsar4a9wpndg88vnlrikqxkghmm79";
       type = "gem";
     };
-    version = "0.25.2";
+    version = "0.25.3";
   };
   sequel = {
     dependencies = [ "bigdecimal" ];
@@ -3929,10 +3725,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0b6v4d5y042qd9grsfr2hh82i3lvc7lkjlf0jab1037dy10926nv";
+      sha256 = "0i1h1kr5j6v8kzrcdfrjxdf1qnnrwhxl9i5vkr8wgbspp5raissq";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.3.0";
   };
   slop = {
     groups = [ "default" ];
@@ -3968,31 +3764,25 @@
     dependencies = [
       "backport"
       "benchmark"
-      "diff-lcs"
+      "e2mmap"
       "jaro_winkler"
-      "kramdown"
-      "kramdown-parser-gfm"
-      "logger"
-      "observer"
-      "ostruct"
+      "maruku"
+      "nokogiri"
       "parser"
-      "prism"
-      "rbs"
       "reverse_markdown"
       "rubocop"
       "thor"
       "tilt"
       "yard"
-      "yard-solargraph"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1f2jfwplbw5d1i2g81vqsczfvpjlqakwwawa4c374787fcwhpk5k";
+      sha256 = "06fby6dpq1jcq30x8ladig4dvz8j2pxd08mkrad3d41jx33zd2hg";
       type = "gem";
     };
-    version = "0.56.2";
+    version = "0.39.17";
   };
   sqlite3 = {
     dependencies = [ "mini_portile2" ];
@@ -4007,58 +3797,37 @@
   };
   standard = {
     dependencies = [
-      "language_server-protocol"
-      "lint_roller"
-      "rubocop"
-      "standard-custom"
-      "standard-performance"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "10psjid1xm5x31fbcmr2w4r6vrha86304199z5i4lisvrxymplmn";
-      type = "gem";
-    };
-    version = "1.51.0";
-  };
-  standard-custom = {
-    dependencies = [
-      "lint_roller"
       "rubocop"
+      "rubocop-performance"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0av55ai0nv23z5mhrwj1clmxpgyngk7vk6rh58d4y1ws2y2dqjj2";
+      sha256 = "1vz4z94i6ql5sa6qjvdsjwhw54nw5qkn5qk25zl9xkk1z0870fjw";
       type = "gem";
     };
-    version = "1.0.2";
+    version = "0.7";
   };
-  standard-performance = {
-    dependencies = [
-      "lint_roller"
-      "rubocop-performance"
-    ];
+  string_inflection = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "125pjbfasldlmhk2zwhh4gry4fclcbplnhyxj6da3ck1w38bf5zd";
+      sha256 = "0v57afc7rdr58xd6mayf9giifqgav3hqjr54kagi7iki3hn6vjag";
       type = "gem";
     };
-    version = "1.8.0";
+    version = "0.1.2";
   };
-  string_inflection = {
+  stringio = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0v57afc7rdr58xd6mayf9giifqgav3hqjr54kagi7iki3hn6vjag";
+      sha256 = "1yh78pg6lm28c3k0pfd2ipskii1fsraq46m6zjs5yc9a4k5vfy2v";
       type = "gem";
     };
-    version = "0.1.2";
+    version = "3.1.7";
   };
   syntax_tree = {
     dependencies = [ "prettier_print" ];
@@ -4122,14 +3891,15 @@
     version = "0.10.4";
   };
   terminal-table = {
+    dependencies = [ "unicode-display_width" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hbmzfr17ji5ws5x5z3kypmb5irwwss7q7kkad0gs005ibqrxv0a";
+      sha256 = "1512cngw35hsmhvw4c05rscihc59mnj09m249sm9p3pik831ydqk";
       type = "gem";
     };
-    version = "1.6.0";
+    version = "1.8.0";
   };
   text = {
     groups = [ "default" ];
@@ -4240,10 +4010,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fryvvqz7432lvi8rrrqy0b0jnzih2w6s5rqx70fc5gm3vnnf2qj";
+      sha256 = "03x3fxjsnhgayl4s96h0a9975awlvx2v9nmx2ba0cnliglyczdr8";
       type = "gem";
     };
-    version = "1.5.0";
+    version = "0.8.0";
   };
   tzinfo = {
     dependencies = [ "concurrent-ruby" ];
@@ -4256,17 +4026,6 @@
     };
     version = "2.0.6";
   };
-  uglifier = {
-    dependencies = [ "execjs" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1apmqsad2y1avffh79f4lfysfppz94fvpyi7lkkj3z8bn60jpm3m";
-      type = "gem";
-    };
-    version = "4.2.1";
-  };
   unf_ext = {
     groups = [ "default" ];
     platforms = [ ];
@@ -4278,35 +4037,34 @@
     version = "0.0.9.1";
   };
   unicode-display_width = {
-    dependencies = [ "unicode-emoji" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hiwhnqpq271xqari6mg996fgjps42sffm9cpk6ljn8sd2srdp8c";
+      sha256 = "1204c1jx2g89pc25qk5150mk7j5k90692i7ihgfzqnad6qni74h2";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "1.8.0";
   };
-  unicode-emoji = {
+  uri = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1995yfjbvjlwrslq48gzzc9j0blkdzlbda9h90pjbm0yvzax55s9";
+      sha256 = "04bhfvc25b07jaiaf62yrach7khhr5jlr5bx6nygg8pf11329wp9";
       type = "gem";
     };
-    version = "4.1.0";
+    version = "1.0.3";
   };
-  uri = {
+  useragent = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04bhfvc25b07jaiaf62yrach7khhr5jlr5bx6nygg8pf11329wp9";
+      sha256 = "0i1q2xdjam4d7gwwc35lfnz0wyyzvnca0zslcfxm9fabml9n83kh";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "0.16.11";
   };
   uuid4r = {
     groups = [ "default" ];
@@ -4318,30 +4076,39 @@
     };
     version = "0.2.0";
   };
-  webmention = {
+  webrick = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "12d9n8hll67j737ym2zw4v23cn4vxyfkb6vyv1rzpwv6y6a3qbdl";
+      type = "gem";
+    };
+    version = "1.9.1";
+  };
+  websocket-driver = {
     dependencies = [
-      "http"
-      "indieweb-endpoints"
-      "nokogiri"
+      "base64"
+      "websocket-extensions"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ag06gal14r3rlcv0c951w1a9wb0d04mk5pz2v0f71q9fzwxwwmi";
+      sha256 = "0qj9dmkmgahmadgh88kydb7cv15w13l1fj3kk9zz28iwji5vl3gd";
       type = "gem";
     };
-    version = "7.0.0";
+    version = "0.8.0";
   };
-  webrick = {
+  websocket-extensions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12d9n8hll67j737ym2zw4v23cn4vxyfkb6vyv1rzpwv6y6a3qbdl";
+      sha256 = "0hc2g9qps8lmhibl5baa91b4qx8wqw872rgwagml78ydj8qacsqw";
       type = "gem";
     };
-    version = "1.9.1";
+    version = "0.1.5";
   };
   whois = {
     groups = [ "default" ];
@@ -4356,16 +4123,17 @@
   xcodeproj = {
     dependencies = [
       "activesupport"
+      "claide"
       "colored"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1al9p580rg5g91fzp267a6b66i3cr534xmfd1q03rvl8jybdd8ny";
+      sha256 = "080xdnlkx8zfh2ka5jzgmj4k5jqxirfzggpjrc5q5q1mh5jamfwj";
       type = "gem";
     };
-    version = "0.19.4";
+    version = "0.28.2";
   };
   xctasks = {
     groups = [ "default" ];
@@ -4387,16 +4155,15 @@
     };
     version = "0.9.37";
   };
-  yard-solargraph = {
-    dependencies = [ "yard" ];
+  zeitwerk = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03lklm47k6k294ww97x6zpvlqlyjm5q8jidrixhil622r4cld6m1";
+      sha256 = "119ypabas886gd0n9kiid3q41w76gz60s8qmiak6pljpkd56ps5j";
       type = "gem";
     };
-    version = "0.1.0";
+    version = "2.7.3";
   };
   zookeeper = {
     groups = [ "default" ];
