From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmate: init at 1.5.9
Date: Sat, 03 Jan 2026 00:37:10 +0000
Message-ID: <476435.patch.ff4181300f6b@nixpkgs.nixlore.dev>
In-Reply-To: <476435@nixpkgs.nixlore.dev>
References: <476435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476435/commits/ff4181300f6b8d2b2078897863da448ab6081e9c
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/with-packages/Gemfile |  1 +
 pkgs/top-level/all-packages.nix                     |  2 ++
 pkgs/top-level/ruby-packages.nix                    | 10 ++++++++++
 3 files changed, 13 insertions(+)

diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
index 15beee6b0113..3859205251ed 100644
--- a/pkgs/development/ruby-modules/with-packages/Gemfile
+++ b/pkgs/development/ruby-modules/with-packages/Gemfile
@@ -146,6 +146,7 @@ gem 'redis'
 gem 'redis-rack'
 gem 'rest-client'
 gem 'rmagick'
+gem 'rmate'
 gem 'rpam2'
 gem 'rspec'
 gem 'rubocop'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bce7e6e5c84..efff8a4f94bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3682,6 +3682,8 @@ with pkgs;
 
   reuse = with python3.pkgs; toPythonApplication reuse;
 
+  rmate = rubyPackages.rmate;
+
   rmlint = callPackage ../tools/misc/rmlint {
     inherit (python3Packages) sphinx;
   };
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index ab8da86f2c5c..8e31a3046942 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -3961,6 +3961,16 @@
     };
     version = "6.1.4";
   };
+  rmate = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01qyw345yg3n9z3xm98p9hqmgqri6yfhdd6d2kfqkg3ha8mi3xh5";
+      type = "gem";
+    };
+    version = "1.5.9";
+  };
   rouge = {
     groups = [ "default" ];
     platforms = [ ];
