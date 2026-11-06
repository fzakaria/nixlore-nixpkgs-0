From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopamine: update better-sqlite3 patch to work with newer electron versions
Date: Fri, 06 Nov 2026 08:18:16 +0000
Message-ID: <583916.patch.2b0360a44df2@nixpkgs.nixlore.dev>
In-Reply-To: <583916@nixpkgs.nixlore.dev>
References: <583916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583916/commits/2b0360a44df2d72167ba80d49dbcd50161152157
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/dopamine/bump-better-sqlite3.patch     | 45 +++++++++++++------
 pkgs/by-name/do/dopamine/package.nix          | 19 +++-----
 2 files changed, 39 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/do/dopamine/bump-better-sqlite3.patch b/pkgs/by-name/do/dopamine/bump-better-sqlite3.patch
index 7c2f9f8e7c83..6eb419c9c1e8 100644
--- a/pkgs/by-name/do/dopamine/bump-better-sqlite3.patch
+++ b/pkgs/by-name/do/dopamine/bump-better-sqlite3.patch
@@ -1,5 +1,5 @@
 diff --git a/package-lock.json b/package-lock.json
-index 921ffcdc..f1a2aeeb 100644
+index 6e028b7..fab66b1 100644
 --- a/package-lock.json
 +++ b/package-lock.json
 @@ -17,7 +17,7 @@
@@ -7,42 +7,61 @@ index 921ffcdc..f1a2aeeb 100644
                  "@fortawesome/fontawesome-free": "^6.6.0",
                  "angular-split": "14.1.0",
 -                "better-sqlite3": "12.5.0",
-+                "better-sqlite3": "12.11.1",
++                "better-sqlite3": "13.0.3",
                  "cheerio": "1.0.0-rc.12",
                  "discord-rpc": "4.0.1",
                  "electron-log": "4.4.8",
-@@ -10353,9 +10353,9 @@
+@@ -10200,17 +10200,15 @@
              "license": "MIT"
          },
          "node_modules/better-sqlite3": {
 -            "version": "12.5.0",
 -            "resolved": "https://registry.npmjs.org/better-sqlite3/-/better-sqlite3-12.5.0.tgz",
 -            "integrity": "sha512-WwCZ/5Diz7rsF29o27o0Gcc1Du+l7Zsv7SYtVPG0X3G/uUI1LqdxrQI7c9Hs2FWpqXXERjW9hp6g3/tH7DlVKg==",
-+            "version": "12.11.1",
-+            "resolved": "https://registry.npmjs.org/better-sqlite3/-/better-sqlite3-12.11.1.tgz",
-+            "integrity": "sha512-dq9AtApgg5PGFtBzPFSBl3HZQjHok5gaQCM6zh2Yk0aSmDCs1CbnVI8/HgASQkNKsWFpseIO9beg5xxpYhbIfA==",
-             "hasInstallScript": true,
+-            "hasInstallScript": true,
++            "version": "13.0.3",
++            "resolved": "https://registry.npmjs.org/better-sqlite3/-/better-sqlite3-13.0.3.tgz",
++            "integrity": "sha512-RbOBxmLBG8uvFUc15X9+9SFemKcQ0WBuISBVkpuiaUB2qblC8UWlHEjdWVoZ8AdhSwmoEgsiXKfopX0CQxaACQ==",
              "license": "MIT",
              "dependencies": {
-@@ -10363,7 +10363,7 @@
-                 "prebuild-install": "^7.1.1"
+-                "bindings": "^1.5.0",
+-                "prebuild-install": "^7.1.1"
++                "node-addon-api": "^8.0.0"
              },
              "engines": {
 -                "node": "20.x || 22.x || 23.x || 24.x || 25.x"
-+                "node": "20.x || 22.x || 23.x || 24.x || 25.x || 26.x"
++                "node": ">=22"
              }
          },
          "node_modules/big.js": {
+@@ -18206,11 +18204,13 @@
+             }
+         },
+         "node_modules/node-addon-api": {
+-            "version": "1.7.2",
+-            "resolved": "https://registry.npmjs.org/node-addon-api/-/node-addon-api-1.7.2.tgz",
+-            "integrity": "sha512-ibPK3iA+vaY1eEjESkQkM0BbCqFOaZMiXRTtdB0u7b4djtY6JnsjvPdUHVMg6xQt3B8fpTTWHI9A+ADjM9frzg==",
++            "version": "8.9.2",
++            "resolved": "https://registry.npmjs.org/node-addon-api/-/node-addon-api-8.9.2.tgz",
++            "integrity": "sha512-VijLXbi3UACN69I0JVXJsX4tjACjNoQDgv2gTF6sx2wWEi8tkSg2eX8p5gSIFi8z2+DL3oHmY6OyKce38SDolg==",
+             "license": "MIT",
+-            "optional": true
++            "engines": {
++                "node": "^18 || ^20 || >= 21"
++            }
+         },
+         "node_modules/node-api-version": {
+             "version": "0.2.1",
 diff --git a/package.json b/package.json
-index 2c07792f..9023e10c 100644
+index 5d53010..2dd9327 100644
 --- a/package.json
 +++ b/package.json
-@@ -98,7 +98,7 @@
+@@ -99,7 +99,7 @@
          "@electron/remote": "2.1.3",
          "@fortawesome/fontawesome-free": "^6.6.0",
          "angular-split": "14.1.0",
 -        "better-sqlite3": "12.5.0",
-+        "better-sqlite3": "12.11.1",
++        "better-sqlite3": "13.0.3",
          "cheerio": "1.0.0-rc.12",
          "discord-rpc": "4.0.1",
          "electron-log": "4.4.8",
diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
index 4d9a4819a83f..fe8578524d54 100644
--- a/pkgs/by-name/do/dopamine/package.nix
+++ b/pkgs/by-name/do/dopamine/package.nix
@@ -3,13 +3,10 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  electron_43,
+  electron,
   python3,
   xcodebuild,
 }:
-let
-  electron = electron_43;
-in
 buildNpmPackage (finalAttrs: {
   pname = "dopamine";
   version = "3.0.9";
@@ -28,11 +25,11 @@ buildNpmPackage (finalAttrs: {
     # fixes node-addon-api errors with aarch64-darwin
     ./update-node-addon-api.patch
 
-    # bump better-sqlite3 to work with electron 41
+    # bump better-sqlite3 to work with newer electron
     ./bump-better-sqlite3.patch
   ];
 
-  npmDepsHash = "sha256-LaHqS36bMN/kkb6+3GpmTOTAEaEMH3yy04jM3OfR+1k=";
+  npmDepsHash = "sha256-ZaUf8c9Xuw0FcMD38SKHyw6EW9LiZyVm3wPZ2kvqCr4=";
 
   nativeBuildInputs = [
     (python3.withPackages (ps: with ps; [ distutils ]))
@@ -44,14 +41,12 @@ buildNpmPackage (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    # needed for better-sqlite3 rebuild
-    export npm_config_nodedir="${electron.headers}"
-    export npm_config_target="${electron.version}"
-
-    npm rebuild --verbose --no-progress --offline
+    # build better-sqlite3 from source
+    pushd node_modules/better-sqlite3
+    rm -rf prebuilds
+    ../.bin/node-gyp rebuild --release --nodedir="${electron.headers}"
 
     # reduce better-sqlite3 size
-    pushd node_modules/better-sqlite3
     rm -rf src deps build/{deps,Release/{.deps,obj,obj.target,test_extension.node}}
     popd
 
