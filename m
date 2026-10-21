From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_4_1: init at 4.1.0-preview2
Date: Wed, 21 Oct 2026 12:10:39 +0000
Message-ID: <576805.patch.a3da4737657e@nixpkgs.nixlore.dev>
In-Reply-To: <576805@nixpkgs.nixlore.dev>
References: <576805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576805/commits/a3da4737657e8365d3c07a99dcedc97cf312cdff
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/ruby/default.nix | 20 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index bf62f59681aa..6f7e327f372c 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -124,6 +124,8 @@ let
           pname = "ruby";
           inherit version;
 
+          __structuredAttrs = lib.versionAtLeast ver.majMin "4.1";
+
           src = fetchurl {
             url = "https://cache.ruby-lang.org/pub/ruby/${ver.majMin}/ruby-${ver}.tar.gz";
             inherit hash;
@@ -216,10 +218,14 @@ let
           '';
 
           # Ruby >= 2.1.0 tries to download config.{guess,sub}; copy it from autoconf instead.
-          postPatch = ''
-            sed -i configure.ac -e '/config.guess/d'
-            cp --remove-destination ${autoconf}/share/autoconf/build-aux/config.{guess,sub} tool/
-          '';
+          # Ruby >= 4.1 only downloads them when missing.
+          postPatch =
+            lib.optionalString (lib.versionOlder ver.majMin "4.1") ''
+              sed -i configure.ac -e '/config.guess/d'
+            ''
+            + ''
+              cp --remove-destination ${autoconf}/share/autoconf/build-aux/config.{guess,sub} tool/
+            '';
 
           configureFlags = [
             (lib.enableFeature (!stdenv.hostPlatform.isStatic) "shared")
@@ -410,4 +416,10 @@ in
     cargoHash = "sha256-z7NwWc4TaR042hNx0xgRkh/BQEpEJtE53cfrN0qNiE0=";
   };
 
+  ruby_4_1 = generic {
+    version = rubyVersion "4" "1" "0" "preview2";
+    hash = "sha256-Gn5rX3TdQfTq1Lelg0p72CTbudzMRMIJqU2JCHLuzkw=";
+    cargoHash = "sha256-r1G5JdMJHhDb9U9z4xvWNQAshquRyTMHQhHa/GBo2zg=";
+  };
+
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b81ae5b6b9a9..4f7830d2cc65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4225,6 +4225,7 @@ with pkgs;
     mkRuby
     ruby_3_4
     ruby_4_0
+    ruby_4_1
     ;
 
   ruby = ruby_3_4;
@@ -4232,6 +4233,7 @@ with pkgs;
 
   rubyPackages_3_4 = recurseIntoAttrs ruby_3_4.gems;
   rubyPackages_4_0 = recurseIntoAttrs ruby_4_0.gems;
+  rubyPackages_4_1 = recurseIntoAttrs ruby_4_1.gems;
 
   inherit (callPackages ../applications/networking/cluster/spark { })
     spark_4_0
