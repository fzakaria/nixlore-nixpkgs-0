From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.clock-weather-card: 2.9.2 -> 2.9.3
Date: Thu, 04 Jun 2026 17:46:46 +0000
Message-ID: <528051.patch.7e9a1cb22031@nixpkgs.nixlore.dev>
In-Reply-To: <528051@nixpkgs.nixlore.dev>
References: <528051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528051/commits/7e9a1cb2203186ab1dfd1a3b74f21f3f57fe998a
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../preserve-tar-owner-write-perms.patch      | 18 +++++++
 .../yarn-berry/fetcher/yarn-berry-fetcher.nix |  4 ++
 .../clock-weather-card/missing-hashes.json    | 27 ++++++++++
 .../clock-weather-card/package.nix            | 49 ++++++++++++-------
 .../yarn-4.14-support.patch                   | 10 ++++
 5 files changed, 89 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/ya/yarn-berry/fetcher/preserve-tar-owner-write-perms.patch
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/missing-hashes.json
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/yarn-4.14-support.patch

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/preserve-tar-owner-write-perms.patch b/pkgs/by-name/ya/yarn-berry/fetcher/preserve-tar-owner-write-perms.patch
new file mode 100644
index 000000000000..2f2f9003a873
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/preserve-tar-owner-write-perms.patch
@@ -0,0 +1,18 @@
+Some upstream tarballs ship files with read-only modes (e.g. 0o555).
+Real yarn 4 normalises permissions so the owner always has write
+(0o755), and the cache zip integrity recorded in yarn.lock is computed
+against that normalised form. Without this fix, yarn-berry-fetcher
+reproduces the source mode verbatim and produces zips that fail
+integrity validation for any package that lacks owner-write in its tar
+headers (e.g. @formatjs/intl-utils@3.8.4).
+
+--- a/src/zip.rs
++++ b/src/zip.rs
+@@ -137,6 +137,7 @@
+                         },
+                         Some(
+                             mode as u16 & 0o755
++                                | 0o200
+                                 | (if (mode & 0o111) != 0 { 0o111 } else { 0 })
+                                 | (if (mode & 0o444) != 0 { 0o444 } else { 0 }),
+                         ),
diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
index 2ab308b5901c..b305862f2e4d 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
@@ -23,6 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Qfhx1lwd050GabP2Xj0kRi4nIlOHUE4xbZO0kO0IJ8A=";
   };
 
+  patches = [
+    ./preserve-tar-owner-write-perms.patch
+  ];
+
   cargoHash = "sha256-tOu1x8kmVCXKvthV0xyzisTb7BwOtfWTyu/cv4HRbpc=";
 
   env.YARN_ZIP_SUPPORTED_CACHE_VERSION = berryCacheVersion;
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/missing-hashes.json b/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/missing-hashes.json
new file mode 100644
index 000000000000..415f0f6ec061
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/missing-hashes.json
@@ -0,0 +1,27 @@
+{
+  "@rollup/rollup-android-arm-eabi@npm:4.60.1": "0c9e39dd1f0ad043e1f9ddf8a46d1d47b81eba33997ac59e10c41ddb4705f30c2e0cd8aa40d6a97f3f5cbfd82db71c06f819480fabab8447bfbeb6b4b5dec8a2",
+  "@rollup/rollup-android-arm64@npm:4.60.1": "9f4f86ce20eae1a0a55b41bc8e157990cadaf68441b50184c691c24bdf7b4b6a08b4d3f7ddaaca2a53e398b3a38a57d6257fb8216165b1bd5008b340487689b4",
+  "@rollup/rollup-darwin-arm64@npm:4.60.1": "f019fbddb791781b495b8506fea270fe05ba6c2d87cc5301a7910218219d952371d83432d95251e6ef76710ab45f0c28b47a691bc2b6f899541277d567f69a09",
+  "@rollup/rollup-darwin-x64@npm:4.60.1": "914faebe151f0fb2908b68907ad370a33a68e1912bd0f4450c498204bcf95605ca45057bbaa328839f4b26f392604b347c281275b41ec2a193a30dd5c7eecfce",
+  "@rollup/rollup-freebsd-arm64@npm:4.60.1": "3c3eb08b469af8ecc554ffeddcfc485f277c25ff56554d0222ace745a3c3878a912bf78abe73e98b2e1d2707cf0116b6dda65c16a8f98b1f4467e45b542f6644",
+  "@rollup/rollup-freebsd-x64@npm:4.60.1": "81ae68a65e49da671cdf2d1042c8b03b398cd5eed84156db6730a5d3ef64cc9a011a4f6f9af224954091034794092594c0a8b229312350feaa5fbae226d3a077",
+  "@rollup/rollup-linux-arm-gnueabihf@npm:4.60.1": "34df701e43304676065a7b918f561016002848525eeb0e6eab695b7f70b284877ee1b903caa776dfcd94d517448d4675a4ac7761c1818f92cd418c8c7eb41dbd",
+  "@rollup/rollup-linux-arm-musleabihf@npm:4.60.1": "cf86a2a29dfa97687601bb9d8fab39263cda9571e2591f37837ca43ebec1a387145e1e9196e35dfd47bff0f84efbac7d95cf806341a52a20cd3ac395e6446f9c",
+  "@rollup/rollup-linux-arm64-gnu@npm:4.60.1": "f69c91d1267718ce1c4ed1956911810eb1764034886c2e28ee48c86f27ba6212d1a9eef05734c31a8023f38266a0c19178197f6935efce48b299565fdfdd46ac",
+  "@rollup/rollup-linux-arm64-musl@npm:4.60.1": "1bec894eb150a2379e28f91c5afc0cabe6b03c1f67769f7ba103680bf180082ebb6de6e72b14f5bb197a9af34e825bd0fdacf8b045b0c925232b63df27061029",
+  "@rollup/rollup-linux-loong64-gnu@npm:4.60.1": "7e4abb248d0a792773aaa9fe988d10b0d7ec5f7602f84a9fbe02bf3c58e6d9e920fefc44fc1e325c0acdc653e7f520acb663412c9f8e79c5e6ed7cbc4c166bf0",
+  "@rollup/rollup-linux-loong64-musl@npm:4.60.1": "d123cc24674c272ab5d1fdde34b179fccb361b5b7dcf222508ae31ffcf70c465c2aaedf74231e2e12de83fde7164129d0359020138c41b0abf4f301600c92d1f",
+  "@rollup/rollup-linux-ppc64-gnu@npm:4.60.1": "816e4de300cc1c142165d61ae527375e2466d2319c2d2ee135d419e1b78fef1ac560d08ee8913e41ce8c185ec1bd31b491a149e3b02f05ee8f0797e965c9e2c4",
+  "@rollup/rollup-linux-ppc64-musl@npm:4.60.1": "479175a7ecce9c8ef8e2cd4207499eff5a60a1fb34bbad716cf7d710c5d42782c6b3b8edd297c0edbd2486d98c9b1538acf30af116632c4d3f2a7877c778cfb4",
+  "@rollup/rollup-linux-riscv64-gnu@npm:4.60.1": "b63bc62c03d1c11fd68259a016891d10e8d94c937fae544f81e6cf457fca6ecacd6078b48db586b32da9874a5c743904ca21f01750c87f30ecdfafe09b6ec2c5",
+  "@rollup/rollup-linux-riscv64-musl@npm:4.60.1": "16e39ddd25fbc94a61d6ba99a9eac70908b895e22a6df3c89d12d69efa9dd363abb4a9b084b1f171f4ea3ad7d9008c652302556400cff8a38f3773561fd126a4",
+  "@rollup/rollup-linux-s390x-gnu@npm:4.60.1": "b4c1fe6c600ec9cc86571e70e87bd2c5623ce7c6f1fb9aee25609fd917f74ac2d252219762ecbd527f7c022d91624eacffcf5f4beee0c9905dc0eee67917a1a4",
+  "@rollup/rollup-linux-x64-gnu@npm:4.60.1": "51a29100c1f762f19588759372743061e914b2b3d0bdc4efa7551fb09150a53ac7b78258b6eb972ea295d42ab4be3edb8a55f4aa5379fb503d3df550690bd1bf",
+  "@rollup/rollup-linux-x64-musl@npm:4.60.1": "c0135af93cb1ad0845c070e284d7386a8531f52326dc43c6296c30c6c3588002a9792f94a116507a283ab671b91a9f11ab599411e4bd6a4d04ecc20de88a6031",
+  "@rollup/rollup-openbsd-x64@npm:4.60.1": "589d2065bde55e1b4b327a6ac0889faa499a62d5b8081221fc184be484e88dd4edcf676a79b547af2b4a84c595dc3a087773a623873da682a406641dd51b1eec",
+  "@rollup/rollup-openharmony-arm64@npm:4.60.1": "ce8b214f2c91f4fb305b6ceed4e64daad196477749a6e6fa6b58ca2ba9b5cda2b844529f811539c895d773bdcf315b9be093bdf8fac28858235d961a38a9d83b",
+  "@rollup/rollup-win32-arm64-msvc@npm:4.60.1": "0ca4f8f21554fde542a6c2765ec2d5fcb9698bc6d50ba66f036fedc92527583d5f22c75957695958e1ba42a894b586819fa7f213554a0ebe3e063e3d0ee2734b",
+  "@rollup/rollup-win32-ia32-msvc@npm:4.60.1": "4a9d30180e531f7fa371415e541dba271c9be433b950e63a35024a6efcf45ec39c52ba88356b513aa594340187e7d9d9ec78396be6309087b45e93095056d33c",
+  "@rollup/rollup-win32-x64-gnu@npm:4.60.1": "8446313af387b0fcadf9e2d12b11bf55072d0a15547ba532dff326b2ece04322d08998946aa5678ea2dad3de569a782647dd5c10f113b617695caf8ed7c39291",
+  "@rollup/rollup-win32-x64-msvc@npm:4.60.1": "1fad2d7a8a5fde0af97f1485325c57b74a05808699a95d22b03961e9476869be58da291f45d65266f52c98f0e49da678daa94dc75694e98948ef6255077fa363"
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/package.nix
index 59a5b9c5bab1..ea0d3b34c890 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/package.nix
@@ -2,38 +2,49 @@
   lib,
   fetchFromGitHub,
   stdenvNoCC,
-  fetchYarnDeps,
-  nodejs,
-  yarnConfigHook,
-  yarnBuildHook,
+  yarn-berry,
 }:
-stdenvNoCC.mkDerivation rec {
+
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "clock-weather-card";
-  version = "2.9.2";
+  version = "2.9.3";
 
   src = fetchFromGitHub {
     owner = "pkissling";
     repo = "clock-weather-card";
-    tag = "v${version}";
-    hash = "sha256-8srE601xz8AcFv+5swIUUqUlHif/Qfm1TdfA5HfDAnU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CeOrJFdvl9O6TF9E2W34mR6VmLnTzhXGmrBmbtsBLxA=";
   };
 
-  offlineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
-    hash = "sha256-hCniXzBsnTozR0PWEleTo7K9P/lqoKNF+L8EErjOdEg=";
-  };
+  patches = [
+    # Remove after upstream updates to Yarn 4.14
+    ./yarn-4.14-support.patch
+  ];
 
   nativeBuildInputs = [
-    nodejs
-    yarnConfigHook
-    yarnBuildHook
+    yarn-berry
+    yarn-berry.yarnBerryConfigHook
   ];
 
+  missingHashes = ./missing-hashes.json;
+
+  offlineCache = yarn-berry.fetchYarnBerryDeps {
+    inherit (finalAttrs) src patches missingHashes;
+    hash = "sha256-d0xLK8CwunIsa6qdp/4iQIQhO8GJT20pztbJDNcoYrY=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn build
+
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    cp ./dist/clock-weather-card.js $out/
+    install dist/clock-weather-card.js -Dt $out
 
     runHook postInstall
   '';
@@ -41,9 +52,9 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Home Assistant Card indicating today's date/time, along with an iOS inspired weather forecast for the next days with animated icons";
     homepage = "https://github.com/pkissling/clock-weather-card";
-    changelog = "https://github.com/pkissling/clock-weather-card/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/pkissling/clock-weather-card/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ oddlama ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/yarn-4.14-support.patch b/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/yarn-4.14-support.patch
new file mode 100644
index 000000000000..d13a8ec504c5
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/clock-weather-card/yarn-4.14-support.patch
@@ -0,0 +1,10 @@
+diff --git a/yarn.lock b/yarn.lock
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -2,6 +2,6 @@
+ # Manual changes might be lost - proceed with caution!
+
+ __metadata:
+-  version: 8
++  version: 9
+   cacheKey: 10c0
