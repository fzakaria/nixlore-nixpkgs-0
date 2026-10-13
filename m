From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hiera-eyaml: unbreak - add missing `base64` dep
Date: Tue, 13 Oct 2026 22:36:35 +0000
Message-ID: <573811.patch.5af9a1d32518@nixpkgs.nixlore.dev>
In-Reply-To: <573811@nixpkgs.nixlore.dev>
References: <573811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573811/commits/5af9a1d325188acbf702b3c132ccb1299e30d24e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiera-eyaml/Gemfile      |  1 +
 pkgs/by-name/hi/hiera-eyaml/Gemfile.lock |  2 ++
 pkgs/by-name/hi/hiera-eyaml/gemset.nix   | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/by-name/hi/hiera-eyaml/Gemfile b/pkgs/by-name/hi/hiera-eyaml/Gemfile
index 2c2e8f27e403..41148972b7a2 100644
--- a/pkgs/by-name/hi/hiera-eyaml/Gemfile
+++ b/pkgs/by-name/hi/hiera-eyaml/Gemfile
@@ -1,3 +1,4 @@
 source 'https://rubygems.org'
 
 gem 'hiera-eyaml'
+gem "base64"
diff --git a/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock b/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock
index e1e54e6fc61b..8e7318b19240 100644
--- a/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock
+++ b/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock
@@ -2,6 +2,7 @@ GEM
   remote: https://rubygems.org/
   specs:
     hiera-eyaml (4.3.0)
+    base64 (0.2.0)
       highline (>= 2.1, < 4)
       optimist (~> 3.1)
     highline (3.1.2)
@@ -16,6 +17,7 @@ PLATFORMS
 
 DEPENDENCIES
   hiera-eyaml
+  base64
 
 BUNDLED WITH
    2.6.9
diff --git a/pkgs/by-name/hi/hiera-eyaml/gemset.nix b/pkgs/by-name/hi/hiera-eyaml/gemset.nix
index add0a9866f1f..c33397c75c9e 100644
--- a/pkgs/by-name/hi/hiera-eyaml/gemset.nix
+++ b/pkgs/by-name/hi/hiera-eyaml/gemset.nix
@@ -13,6 +13,16 @@
     };
     version = "4.3.0";
   };
+  base64 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01qml0yilb9basf7is2614skjp8384h2pycfx86cr8023arfj98g";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
   highline = {
     dependencies = [ "reline" ];
     groups = [ "default" ];
