From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-zoom: drop
Date: Sun, 24 Aug 2025 21:07:51 +0000
Message-ID: <436577.patch.44ddda97af83@nixpkgs.nixlore.dev>
In-Reply-To: <436577@nixpkgs.nixlore.dev>
References: <436577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436577/commits/44ddda97af83dc0e01435ac2c52edfff19856dba
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ruby-zoom/Gemfile      |  2 -
 pkgs/tools/text/ruby-zoom/Gemfile.lock | 24 ---------
 pkgs/tools/text/ruby-zoom/default.nix  | 26 ----------
 pkgs/tools/text/ruby-zoom/gemset.nix   | 70 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  2 -
 6 files changed, 1 insertion(+), 124 deletions(-)
 delete mode 100644 pkgs/tools/text/ruby-zoom/Gemfile
 delete mode 100644 pkgs/tools/text/ruby-zoom/Gemfile.lock
 delete mode 100644 pkgs/tools/text/ruby-zoom/default.nix
 delete mode 100644 pkgs/tools/text/ruby-zoom/gemset.nix

diff --git a/pkgs/tools/text/ruby-zoom/Gemfile b/pkgs/tools/text/ruby-zoom/Gemfile
deleted file mode 100644
index 4bb5d8c175d7..000000000000
--- a/pkgs/tools/text/ruby-zoom/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'ruby-zoom'
diff --git a/pkgs/tools/text/ruby-zoom/Gemfile.lock b/pkgs/tools/text/ruby-zoom/Gemfile.lock
deleted file mode 100644
index 820a972d106d..000000000000
--- a/pkgs/tools/text/ruby-zoom/Gemfile.lock
+++ /dev/null
@@ -1,24 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    djinni (2.2.4)
-      fagin (~> 1.2, >= 1.2.1)
-    fagin (1.2.1)
-    hilighter (1.2.3)
-    json_config (1.1.0)
-    ruby-zoom (5.3.0)
-      djinni (~> 2.2, >= 2.2.4)
-      fagin (~> 1.2, >= 1.2.1)
-      hilighter (~> 1.2, >= 1.2.3)
-      json_config (~> 1.0, >= 1.0.0)
-      scoobydoo (~> 1.0, >= 1.0.0)
-    scoobydoo (1.0.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  ruby-zoom
-
-BUNDLED WITH
-   1.17.2
diff --git a/pkgs/tools/text/ruby-zoom/default.nix b/pkgs/tools/text/ruby-zoom/default.nix
deleted file mode 100644
index 2364fa7fc4b4..000000000000
--- a/pkgs/tools/text/ruby-zoom/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  bundlerEnv,
-  ruby,
-  bundlerUpdateScript,
-}:
-
-bundlerEnv {
-  pname = "ruby-zoom";
-
-  inherit ruby;
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "ruby-zoom";
-
-  meta = with lib; {
-    description = "Quickly open CLI search results in your favorite editor";
-    homepage = "https://gitlab.com/mjwhitta/zoom";
-    license = with licenses; gpl3;
-    maintainers = with maintainers; [
-      vmandela
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/text/ruby-zoom/gemset.nix b/pkgs/tools/text/ruby-zoom/gemset.nix
deleted file mode 100644
index a3573c73705c..000000000000
--- a/pkgs/tools/text/ruby-zoom/gemset.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  djinni = {
-    dependencies = [ "fagin" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "18zk80jk70xq1bnsvzcgxb13x9fqdb5g4m02b2f6mvqm4cyw26pl";
-      type = "gem";
-    };
-    version = "2.2.4";
-  };
-  fagin = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0psyydh4hf2s1kz0r50aiyjf5v2pqhkbmy0gicxzaj5n17q2ga24";
-      type = "gem";
-    };
-    version = "1.2.1";
-  };
-  hilighter = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "03zm49g96dfpan5fhblcjxrzv7ldwan57sn0jcllkcmrqfd0zlyz";
-      type = "gem";
-    };
-    version = "1.2.3";
-  };
-  json_config = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0slb618n1ipn47j6dsxbfv2j9pl06dxn2i651llix09d529m7zwa";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  ruby-zoom = {
-    dependencies = [
-      "djinni"
-      "fagin"
-      "hilighter"
-      "json_config"
-      "scoobydoo"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0iqxc0rzypsxy4wbxnvgvk98dbcsrcczq3xi9xd4wz4ggwq564l3";
-      type = "gem";
-    };
-    version = "5.3.0";
-  };
-  scoobydoo = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "162p75nc9x078kqcpdsrsd7kngs6jc5n4injz3kzpwf0jgbbm8n7";
-      type = "gem";
-    };
-    version = "1.0.0";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a6ac68b11a7..201ca295580f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2032,6 +2032,7 @@ mapAliases {
   rpiboot-unstable = throw "'rpiboot-unstable' has been renamed to/replaced by 'rpiboot'"; # Converted to throw 2024-10-17
   rr-unstable = rr; # Added 2022-09-17
   rtx = mise; # Added 2024-01-05
+  ruby-zoom = throw "'ruby-zoom' has been removed due to lack of maintaince and had not been updated since 2020"; # Added 2025-08-24
   runCommandNoCC = runCommand;
   runCommandNoCCLocal = runCommandLocal;
   run-scaled = throw "run-scaled has been removed due to being deprecated. Consider using run_scaled from 'xpra' instead"; # Added 2025-03-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6d8b2a70fa6..ee6fbc8465ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10319,8 +10319,6 @@ with pkgs;
     stalwartEnterprise = true;
   };
 
-  ruby-zoom = callPackage ../tools/text/ruby-zoom { };
-
   inherit (callPackages ../servers/monitoring/sensu-go { })
     sensu-go-agent
     sensu-go-backend
