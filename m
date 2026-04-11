From: "Tim Smith" <timsmith3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.nokolexbor: init at 0.7.0
Date: Sat, 11 Apr 2026 09:45:57 +0000
Message-ID: <508922.patch.47969af99c23@nixpkgs.nixlore.dev>
In-Reply-To: <508922@nixpkgs.nixlore.dev>
References: <508922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508922/commits/47969af99c23b33e3d7566d5bdc7cd48d57765a8
X-GitHub-Login: smithtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 10 ++++++++++
 pkgs/development/ruby-modules/with-packages/Gemfile  |  1 +
 pkgs/top-level/ruby-packages.nix                     | 10 ++++++++++
 3 files changed, 21 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index e509560fddee..03f5f322f8a9 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -810,6 +810,16 @@ in
       }
     );
 
+  nokolexbor = attrs: {
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+      git
+    ];
+    dontBuild = false;
+    dontUseCmakeConfigure = true;
+  };
+
   openssl = attrs: {
     # https://github.com/ruby/openssl/issues/369
     buildInputs = [ (if (lib.versionAtLeast attrs.version "3.0.0") then openssl else openssl_1_1) ];
diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 3859205251ed..3f653441fbc6 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -111,6 +111,7 @@ gem 'netrc'
 gem 'net-scp'
 gem 'net-ssh'
 gem 'nokogiri'
+gem 'nokolexbor'
 gem 'opus-ruby'
 gem 'ovirt-engine-sdk'
 gem 'pandocomatic'
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index d94f3651c962..52c637f30284 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3141,6 +3141,16 @@
     };
     version = "1.18.10";
   };
+  nokolexbor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1msxwhdnbrfv0ylcw64vzxa8s3dqjr67789lygsyggw0jafndpx6";
+      type = "gem";
+    };
+    version = "0.7.0";
+  };
   observer = {
     groups = [ "default" ];
     platforms = [ ];
