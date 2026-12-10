From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaak: 2026.8.1 -> 2026.9.1
Date: Thu, 10 Dec 2026 22:39:17 +0000
Message-ID: <600534.patch.48a0b3bcdade@nixpkgs.nixlore.dev>
In-Reply-To: <600534@nixpkgs.nixlore.dev>
References: <600534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600534/commits/48a0b3bcdadee479555a6ba2a27721032b8a5ebe
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaak/package-lock.patch | 47 -------------------------
 pkgs/by-name/ya/yaak/package.nix        | 10 +++---
 2 files changed, 4 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/ya/yaak/package-lock.patch

diff --git a/pkgs/by-name/ya/yaak/package-lock.patch b/pkgs/by-name/ya/yaak/package-lock.patch
deleted file mode 100644
index 5c6929303a26..000000000000
--- a/pkgs/by-name/ya/yaak/package-lock.patch
+++ /dev/null
@@ -1,47 +0,0 @@
---- a/package-lock.json
-+++ b/package-lock.json
-@@ -200,6 +200,8 @@
-     },
-     "apps/yaak-client/node_modules/@types/node": {
-       "version": "24.12.0",
-+      "resolved": "https://registry.npmjs.org/@types/node/-/node-24.12.0.tgz",
-+      "integrity": "sha512-GYDxsZi3ChgmckRT9HPU0WEhKLP08ev/Yfcq2AstjrDASOYCSXeyjDsHg4v5t4jOj7cyDX3vmprafKlWIG9MXQ==",
-       "dev": true,
-       "license": "MIT",
-       "dependencies": {
-@@ -226,6 +228,8 @@
-     },
-     "apps/yaak-client/node_modules/undici-types": {
-       "version": "7.16.0",
-+      "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.16.0.tgz",
-+      "integrity": "sha512-Zz+aZWSj8LE6zoxD+xrjh4VfkIG8Ya6LvYkZqtUQGJPZjYl53ypCaUwWqo7eI0x66KBGeRo+mlBEkMSeSZ38Nw==",
-       "dev": true,
-       "license": "MIT"
-     },
-@@ -14944,6 +14948,8 @@
-     },
-     "packages/plugin-runtime/node_modules/@types/node": {
-       "version": "24.13.2",
-+      "resolved": "https://registry.npmjs.org/@types/node/-/node-24.13.2.tgz",
-+      "integrity": "sha512-fRa09kZTgu8o71KFcDjUFuc7F+dEbZYZmkI0mg5YBTRs0yMKjYHsq/c0urDKeDb+D5qVgXOdFcuu+DZPKOITwA==",
-       "dev": true,
-       "license": "MIT",
-       "dependencies": {
-@@ -14952,6 +14958,8 @@
-     },
-     "packages/plugin-runtime/node_modules/undici-types": {
-       "version": "7.18.2",
-+      "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.18.2.tgz",
-+      "integrity": "sha512-AsuCzffGHJybSaRrmr5eHr81mwJU3kjw6M+uprWvCXiNeN9SOGwQ3Jn8jb8m3Z6izVgknn1R0FTCEAP2QrLY/w==",
-       "dev": true,
-       "license": "MIT"
-     },
-@@ -14999,6 +15007,8 @@
-     },
-     "plugins-external/httpsnippet/node_modules/@types/node": {
-       "version": "22.19.15",
-+      "resolved": "https://registry.npmjs.org/@types/node/-/node-22.19.15.tgz",
-+      "integrity": "sha512-F0R/h2+dsy5wJAUe3tAU6oqa2qbWY5TpNfL/RGmo1y38hiyO1w3x2jPtt76wmuaJI4DQnOBu21cNXQ2STIUUWg==",
-       "dev": true,
-       "license": "MIT",
-       "dependencies": {
diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index b3460615f7af..c7854c46221f 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -36,28 +36,26 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yaak";
-  version = "2026.8.1";
+  version = "2026.9.1";
 
   src = fetchFromGitHub {
     owner = "mountain-loop";
     repo = "yaak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zVpgXGn3isKgma+H0bBkcKoShSCpYkp1mYiJxK32LC8=";
+    hash = "sha256-etNB9fnPPast7+ecjiD900u/9UOXqcLO/10EWGy8CHk=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src patches;
-    hash = "sha256-90qikEM4spYEfRC2aE00rSH0roYb4O58862VtlN7gzY=";
+    hash = "sha256-iosKkjM2jhSqbWtHPpdPAcyFcQu5A/Q8RuRJIJ3/zi8=";
     fetcherVersion = 2;
   };
 
-  cargoHash = "sha256-IWoO1jjPN6rUIj2duGhcfPvzhnzso6NKKXZO+W5bN9s=";
+  cargoHash = "sha256-3jGRKbFrHimIkjQRPUIBS1fuF8kvc0kWuqBOpFgEHRo=";
 
   cargoRoot = ".";
   buildAndTestSubdir = "crates-tauri/yaak-app-client";
 
-  patches = [ ./package-lock.patch ];
-
   nativeBuildInputs = [
     cargo-tauri.hook
     npmHooks.npmConfigHook
