From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dawarich: 1.19.0 -> 1.21.0
Date: Sat, 07 Nov 2026 16:42:04 +0000
Message-ID: <584565.patch.41a76eba95b3@nixpkgs.nixlore.dev>
In-Reply-To: <584565@nixpkgs.nixlore.dev>
References: <584565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584565/commits/41a76eba95b3c8da47cf248a3b776773efe6e0f8
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Freika/dawarich/releases/tag/1.20.0
https://github.com/Freika/dawarich/releases/tag/1.20.1
https://github.com/Freika/dawarich/releases/tag/1.21.0

New gem tzf2 requires building a rust crate, so we have to handle that too.
---
 pkgs/by-name/da/dawarich/gemset.nix   | 52 +++++++++++++++++++++------
 pkgs/by-name/da/dawarich/package.nix  | 40 +++++++++++++++++++++
 pkgs/by-name/da/dawarich/sources.json |  4 +--
 3 files changed, 84 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/da/dawarich/gemset.nix b/pkgs/by-name/da/dawarich/gemset.nix
index 18cdb5e2099e..08166bcc09cd 100644
--- a/pkgs/by-name/da/dawarich/gemset.nix
+++ b/pkgs/by-name/da/dawarich/gemset.nix
@@ -247,10 +247,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1by7h2lwziiblizpd5yx87jsq8ppdhzvwf08ga34wzqgcv1nmpvz";
+      sha256 = "0456x4wxahdscbld1z2lqr6kamdf06agnhfffl7261zfsvkwf5wi";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.9.2";
   };
   aes_key_wrap = {
     groups = [ "default" ];
@@ -1547,10 +1547,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "062r891hxis58j5q735kk9sj5srxx0rv813f8m95bilsjm3gf1r0";
+      sha256 = "0p0qn2srqbak6x75qp2igv0bfcijb46m6q7m1pl7sancy3p18psl";
       type = "gem";
     };
-    version = "2.25.2";
+    version = "2.25.3";
   };
   mail = {
     dependencies = [
@@ -1776,10 +1776,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d9safb4dly6qmc2g06444l0zifby52yy6j1a5fa1g4j3ihm3jah";
+      sha256 = "1f4jz6yhzj7i8gl2zif4pld2plxalkf6pcbp4y3qzcacql3lbsdb";
       type = "gem";
     };
-    version = "1.19.4";
+    version = "1.19.7";
   };
   oauth2 = {
     dependencies = [
@@ -2245,10 +2245,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dwgab330lsv4qppw3f52mc4ihr8lagxgll53mkmcdgr4hf3xqck";
+      sha256 = "1isfvhl6r55ddxwq8qsmn6zbljfmzjgq5zszjhm7mg1y8rgciv0z";
       type = "gem";
     };
-    version = "3.2.7";
+    version = "3.2.8";
   };
   rack-attack = {
     dependencies = [ "rack" ];
@@ -2415,10 +2415,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hi25xz5ijz3kjx4vsiywqbq05mlkas7di8pwc3p6mhyn34sg5z7";
+      sha256 = "0914z9493y3bjhm1c5hn4yp8djqlfma3qiw24a7gqfb6g9dz87m2";
       type = "gem";
     };
-    version = "1.7.1";
+    version = "1.7.2";
   };
   rails_icons = {
     dependencies = [
@@ -2487,6 +2487,27 @@
     };
     version = "13.4.2";
   };
+  rake-compiler-dock = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08w033c3p25wr0zwbgx0b4mb4ha5kqd4j0ydmx9j0gcgfg10acpi";
+      type = "gem";
+    };
+    version = "1.12.0";
+  };
+  rb_sys = {
+    dependencies = [ "rake-compiler-dock" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05c6ak9wgzf7xqnrnn5j9axr1sjszih9ibyy2man60nsq6cnsj3x";
+      type = "gem";
+    };
+    version = "0.9.130";
+  };
   rbs = {
     dependencies = [
       "logger"
@@ -3302,6 +3323,17 @@
     };
     version = "2.0.23";
   };
+  tzf2 = {
+    dependencies = [ "rb_sys" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0af97ksp9j8cj2w4qa1hp98x58lp8z6hilgqd50yhbhl8dzphk0q";
+      type = "gem";
+    };
+    version = "0.0.1";
+  };
   tzinfo = {
     dependencies = [ "concurrent-ruby" ];
     groups = [
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 3c780e447b58..cbd8b883d911 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -1,13 +1,18 @@
 {
   lib,
   applyPatches,
+  buildRubyGem,
   bundlerEnv,
+  cargo,
+  defaultGemConfig,
   fetchFromGitHub,
   fetchNpmDeps,
   nixosTests,
   nodejs,
   npmHooks,
   ruby_4_0,
+  rustPlatform,
+  rustc,
   stdenv,
   tailwindcss_3,
   gemset ? import ./gemset.nix,
@@ -53,6 +58,41 @@ stdenv.mkDerivation (finalAttrs: {
     inherit gemset ruby;
     inherit (finalAttrs) version;
     gemdir = finalAttrs.src;
+
+    gemConfig = defaultGemConfig // {
+      tzf2 = attrs: {
+        cargoDeps = rustPlatform.fetchCargoVendor {
+          inherit (buildRubyGem { inherit (attrs) gemName version source; })
+            name
+            src
+            unpackPhase
+            nativeBuildInputs
+            ;
+          hash = "sha256-O2VVj6VnqVSYUXgbb8fzXcgjhQMnKYKsWlj/rAN4kh0=";
+        };
+
+        dontBuild = false;
+
+        nativeBuildInputs = [
+          cargo
+          rustc
+          rustPlatform.cargoSetupHook
+          rustPlatform.bindgenHook
+        ];
+
+        disallowedReferences = [
+          rustc.unwrapped
+        ];
+
+        preInstall = ''
+          export CARGO_HOME="$NIX_BUILD_TOP/.cargo"
+        '';
+
+        postInstall = ''
+          find $out -type f -name .rustc_info.json -delete
+        '';
+      };
+    };
   };
 
   npmDeps = fetchNpmDeps {
diff --git a/pkgs/by-name/da/dawarich/sources.json b/pkgs/by-name/da/dawarich/sources.json
index 13763e8ec1cb..b0b74c2b7706 100644
--- a/pkgs/by-name/da/dawarich/sources.json
+++ b/pkgs/by-name/da/dawarich/sources.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.19.0",
-  "hash": "sha256-GMq7bJ6omzwcqrBstnR2Go3bhMkRZ2LFkOihOGYbNs8=",
+  "version": "1.21.0",
+  "hash": "sha256-GPrqWW0WiNq2SchE1n7tpuHcRsQ21lZr1HIq1lPIIhY=",
   "npmHash": "sha256-6UEB+hAHELI5c3Yqq1P/qCyw9Lv8QBGNX+PCnOBm7A8="
 }
