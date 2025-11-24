From: "Jacob Koziej" <jacobkoziej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaitai-struct-visualizer: init at 0.11
Date: Mon, 24 Nov 2025 06:31:22 +0000
Message-ID: <464481.patch.e5ec84f9a4b7@nixpkgs.nixlore.dev>
In-Reply-To: <464481@nixpkgs.nixlore.dev>
References: <464481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464481/commits/e5ec84f9a4b70ec37080d7525df600ffe9e97d15
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ka/kaitai-struct-visualizer/Gemfile       |   4 +
 .../ka/kaitai-struct-visualizer/Gemfile.lock  |  53 +++++
 .../ka/kaitai-struct-visualizer/gemset.nix    | 204 ++++++++++++++++++
 .../ka/kaitai-struct-visualizer/package.nix   |  63 ++++++
 4 files changed, 324 insertions(+)
 create mode 100644 pkgs/by-name/ka/kaitai-struct-visualizer/Gemfile
 create mode 100644 pkgs/by-name/ka/kaitai-struct-visualizer/Gemfile.lock
 create mode 100644 pkgs/by-name/ka/kaitai-struct-visualizer/gemset.nix
 create mode 100644 pkgs/by-name/ka/kaitai-struct-visualizer/package.nix

diff --git a/pkgs/by-name/ka/kaitai-struct-visualizer/Gemfile b/pkgs/by-name/ka/kaitai-struct-visualizer/Gemfile
new file mode 100644
index 000000000000..ce403d133956
--- /dev/null
+++ b/pkgs/by-name/ka/kaitai-struct-visualizer/Gemfile
@@ -0,0 +1,4 @@
+source 'https://rubygems.org' do
+  gem 'kaitai-struct-visualizer'
+  gem 'rb-readline'
+end
diff --git a/pkgs/by-name/ka/kaitai-struct-visualizer/Gemfile.lock b/pkgs/by-name/ka/kaitai-struct-visualizer/Gemfile.lock
new file mode 100644
index 000000000000..6797ecc4992d
--- /dev/null
+++ b/pkgs/by-name/ka/kaitai-struct-visualizer/Gemfile.lock
@@ -0,0 +1,53 @@
+GEM
+  specs:
+
+GEM
+  remote: https://rubygems.org/
+  specs:
+    activesupport (8.1.1)
+      base64
+      bigdecimal
+      concurrent-ruby (~> 1.0, >= 1.3.1)
+      connection_pool (>= 2.2.5)
+      drb
+      i18n (>= 1.6, < 2)
+      json
+      logger (>= 1.4.2)
+      minitest (>= 5.1)
+      securerandom (>= 0.3)
+      tzinfo (~> 2.0, >= 2.0.5)
+      uri (>= 0.13.1)
+    base64 (0.3.0)
+    benchmark (0.4.1)
+    bigdecimal (3.3.1)
+    builder (3.3.0)
+    concurrent-ruby (1.3.5)
+    connection_pool (2.5.4)
+    drb (2.2.3)
+    i18n (1.14.7)
+      concurrent-ruby (~> 1.0)
+    json (2.16.0)
+    kaitai-struct (0.11)
+    kaitai-struct-visualizer (0.11)
+      activesupport (>= 5.0.0, < 9.0.0)
+      benchmark (>= 0.1.0, < 0.5.0)
+      builder (~> 3.3)
+      kaitai-struct (~> 0.7)
+    logger (1.7.0)
+    minitest (5.26.2)
+    rb-readline (0.5.5)
+    securerandom (0.4.1)
+    tzinfo (2.0.6)
+      concurrent-ruby (~> 1.0)
+    uri (1.1.1)
+
+PLATFORMS
+  ruby
+  x86_64-linux
+
+DEPENDENCIES
+  kaitai-struct-visualizer!
+  rb-readline!
+
+BUNDLED WITH
+   2.7.2
diff --git a/pkgs/by-name/ka/kaitai-struct-visualizer/gemset.nix b/pkgs/by-name/ka/kaitai-struct-visualizer/gemset.nix
new file mode 100644
index 000000000000..8e3bce14c8ad
--- /dev/null
+++ b/pkgs/by-name/ka/kaitai-struct-visualizer/gemset.nix
@@ -0,0 +1,204 @@
+{
+  activesupport = {
+    dependencies = [
+      "base64"
+      "bigdecimal"
+      "concurrent-ruby"
+      "connection_pool"
+      "drb"
+      "i18n"
+      "json"
+      "logger"
+      "minitest"
+      "securerandom"
+      "tzinfo"
+      "uri"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0rzadiafj8llldqry9jjnzbw2rgavdlrqy0nddg8p2qcim7574jy";
+      type = "gem";
+    };
+    version = "8.1.1";
+  };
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
+  benchmark = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1kicilpma5l0lwayqjb5577bm0hbjndj2gh150xz09xsgc1l1vyl";
+      type = "gem";
+    };
+    version = "0.4.1";
+  };
+  bigdecimal = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0612spks81fvpv2zrrv3371lbs6mwd7w6g5zafglyk75ici1x87a";
+      type = "gem";
+    };
+    version = "3.3.1";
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
+  concurrent-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
+      type = "gem";
+    };
+    version = "1.3.5";
+  };
+  connection_pool = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "02p7l47gvchbvnbag6kb4x2hg8n28r25ybslyvrr2q214wir5qg9";
+      type = "gem";
+    };
+    version = "2.5.4";
+  };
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
+  i18n = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "03sx3ahz1v5kbqjwxj48msw3maplpp2iyzs22l4jrzrqh4zmgfnf";
+      type = "gem";
+    };
+    version = "1.14.7";
+  };
+  json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "098m3q2jrx4xbf0knrbmflsynmmb5x9q9b0bzpmj7jmm1cr30mna";
+      type = "gem";
+    };
+    version = "2.16.0";
+  };
+  kaitai-struct = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ishknxdp3bbcgwzi6scm4shgs649hsypsg8wmprxmisq00vbbgd";
+      type = "gem";
+    };
+    version = "0.11";
+  };
+  kaitai-struct-visualizer = {
+    dependencies = [
+      "activesupport"
+      "benchmark"
+      "builder"
+      "kaitai-struct"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "123x3r974vai3nzj070c41bzshm8svcjxfbpfkg5by1a3zd3qb6r";
+      type = "gem";
+    };
+    version = "0.11";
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
+  minitest = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1qyda32pf9jivaw2m7yymxshqxxd0fhjn7zpbagvmfc5c65128gh";
+      type = "gem";
+    };
+    version = "5.26.2";
+  };
+  rb-readline = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14w79a121czmvk1s953qfzww30mqjb2zc0k9qhi0ivxxk3hxg6wy";
+      type = "gem";
+    };
+    version = "0.5.5";
+  };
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
+  tzinfo = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16w2g84dzaf3z13gxyzlzbf748kylk5bdgg3n1ipvkvvqy685bwd";
+      type = "gem";
+    };
+    version = "2.0.6";
+  };
+  uri = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ijpbj7mdrq7rhpq2kb51yykhrs2s54wfs6sm9z3icgz4y6sb7rp";
+      type = "gem";
+    };
+    version = "1.1.1";
+  };
+}
diff --git a/pkgs/by-name/ka/kaitai-struct-visualizer/package.nix b/pkgs/by-name/ka/kaitai-struct-visualizer/package.nix
new file mode 100644
index 000000000000..2a901ca34af0
--- /dev/null
+++ b/pkgs/by-name/ka/kaitai-struct-visualizer/package.nix
@@ -0,0 +1,63 @@
+{
+  bundlerApp,
+  bundlerUpdateScript,
+  kaitai-struct-compiler,
+  kaitai-struct-visualizer,
+  lib,
+  makeWrapper,
+  ruby_3_5,
+  testers,
+}:
+
+(bundlerApp.override { ruby = ruby_3_5; }) {
+  pname = "kaitai-struct-visualizer";
+
+  gemdir = ./.;
+
+  exes = [
+    "ksdump"
+    "ksv"
+  ];
+
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = kaitai-struct-visualizer;
+        version = with kaitai-struct-visualizer; ''
+          kaitai-struct-visualizer ${version}
+          kaitai-struct-compiler ${version}
+          kaitai-struct ${version} (Kaitai Struct runtime library for Ruby)
+        '';
+      };
+    };
+
+    updateScript = bundlerUpdateScript "kaitai-struct-compiler";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postBuild = ''
+    wrapProgram $out/bin/ksdump --prefix PATH : ${
+      lib.makeBinPath [
+        kaitai-struct-compiler
+      ]
+    }
+    wrapProgram $out/bin/ksv --prefix PATH : ${
+      lib.makeBinPath [
+        kaitai-struct-compiler
+      ]
+    }
+  '';
+
+  meta = with lib; {
+    description = "Console visualizer for the Kaitai Struct project";
+    homepage = "https://github.com/kaitai-io/kaitai_struct_visualizer";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [
+      jacobkoziej
+    ];
+    mainProgram = "ksv";
+  };
+}
