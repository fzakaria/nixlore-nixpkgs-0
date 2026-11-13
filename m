From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] manyfold: dynamically match ruby version in lockfile
Date: Fri, 13 Nov 2026 13:08:42 +0000
Message-ID: <587670.patch.b2f11ec1b9a1@nixpkgs.nixlore.dev>
In-Reply-To: <587670@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670/commits/b2f11ec1b9a13cdf38d54576549e487883b35752
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manyfold/Gemfile.lock | 2 +-
 pkgs/by-name/ma/manyfold/package.nix  | 8 ++++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/manyfold/Gemfile.lock b/pkgs/by-name/ma/manyfold/Gemfile.lock
index 4b2de4c6639e..053cfc3d2e81 100644
--- a/pkgs/by-name/ma/manyfold/Gemfile.lock
+++ b/pkgs/by-name/ma/manyfold/Gemfile.lock
@@ -1511,7 +1511,7 @@ CHECKSUMS
   zxcvbn (0.1.10) sha256=46e49a7cadcaab543b0073715341607ed99ffcacfc96d6f883bf1bfefaf0aaa5
 
 RUBY VERSION
-   ruby 3.4.11
+   ruby 3.4.12
 
 BUNDLED WITH
    2.7.2
diff --git a/pkgs/by-name/ma/manyfold/package.nix b/pkgs/by-name/ma/manyfold/package.nix
index 241bec9acb77..3758db04d82d 100644
--- a/pkgs/by-name/ma/manyfold/package.nix
+++ b/pkgs/by-name/ma/manyfold/package.nix
@@ -9,6 +9,7 @@
   libarchive,
   nodejs_24,
   ruby_3_4,
+  runCommand,
   stdenvNoCC,
   writeTextDir,
   yarn-berry_3,
@@ -17,9 +18,12 @@
 let
   yarn-berry = yarn-berry_3;
   ruby = ruby_3_4;
+  lockfile = runCommand "Gemfile.lock" { } ''
+    sed -E 's/ruby [0-9]+\.[0-9]+\.[0-9]+/ruby ${ruby.version}/' ${./Gemfile.lock} > $out
+  '';
   gems = bundlerEnv {
     name = "manyfold-env";
-    inherit ruby;
+    inherit ruby lockfile;
     gemdir = ./.;
     gemset = lib.recursiveUpdate (import ./gemset.nix) {
       byebug.platforms = [ ];
@@ -55,7 +59,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   prePatch = ''
     echo ${gems.ruby.version} >.ruby-version
-    cp -f ${./Gemfile.lock} Gemfile.lock
+    cp -f ${lockfile} Gemfile.lock
     chmod +w Gemfile.lock
 
     substituteInPlace app/lib/file_handlers/f3d_cli.rb \
