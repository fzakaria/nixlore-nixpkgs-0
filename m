From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] funkwhale: 2.0.2 -> 2.0.17
Date: Tue, 21 Apr 2026 10:18:01 +0000
Message-ID: <512046.patch.28b529af3352@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/28b529af3352c9e093ad270b26c8f21992a4953d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add update script
- update patches and missing hashes for 2.0.17
- support Yarn Berry 4.19 and lockfile version 10
- add django-allauth >= 65.18 compatibility patch

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../fu/funkwhale/django-allauth-compat.patch  |  33 ++++++
 pkgs/by-name/fu/funkwhale/frontend.nix        |  25 ++---
 pkgs/by-name/fu/funkwhale/missing-hashes.json | 104 ++++++++----------
 pkgs/by-name/fu/funkwhale/package.nix         |  37 +++----
 .../funkwhale/replace-unicode-slugify.patch   |  24 ++--
 pkgs/by-name/fu/funkwhale/signup-bug.patch    |  18 +--
 pkgs/by-name/fu/funkwhale/update.sh           |  22 ++++
 .../fu/funkwhale/yarn-4.14-support.patch      |   2 +-
 8 files changed, 149 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/by-name/fu/funkwhale/django-allauth-compat.patch
 create mode 100755 pkgs/by-name/fu/funkwhale/update.sh

diff --git a/pkgs/by-name/fu/funkwhale/django-allauth-compat.patch b/pkgs/by-name/fu/funkwhale/django-allauth-compat.patch
new file mode 100644
index 000000000000..e7d4d4e48a32
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/django-allauth-compat.patch
@@ -0,0 +1,33 @@
+--- a/funkwhale_api/users/auth_backends.py	2026-11-22 19:27:06.204680438 +0530
++++ b/funkwhale_api/users/auth_backends.py	2026-11-22 19:27:06.205019838 +0530
+@@ -22,12 +22,24 @@
+     return inner
+ 
+ 
+-auth_backends.filter_users_by_email = decorate_for_auth(
+-    auth_backends.filter_users_by_email
+-)
+-auth_backends.filter_users_by_username = decorate_for_auth(
+-    auth_backends.filter_users_by_username
+-)
++try:
++    from allauth.account.internal import userkit
++
++    userkit.filter_users_by_email = decorate_for_auth(userkit.filter_users_by_email)
++    userkit.filter_users_by_username = decorate_for_auth(
++        userkit.filter_users_by_username
++    )
++except ImportError:
++    pass
++
++if hasattr(auth_backends, "filter_users_by_email"):
++    auth_backends.filter_users_by_email = decorate_for_auth(
++        auth_backends.filter_users_by_email
++    )
++if hasattr(auth_backends, "filter_users_by_username"):
++    auth_backends.filter_users_by_username = decorate_for_auth(
++        auth_backends.filter_users_by_username
++    )
+ 
+ 
+ class ModelBackend(backends.ModelBackend):
diff --git a/pkgs/by-name/fu/funkwhale/frontend.nix b/pkgs/by-name/fu/funkwhale/frontend.nix
index bceafc8eacec..f15733a27da5 100644
--- a/pkgs/by-name/fu/funkwhale/frontend.nix
+++ b/pkgs/by-name/fu/funkwhale/frontend.nix
@@ -3,13 +3,9 @@
   stdenv,
   yarn-berry_4,
   nodejs,
-  cypress,
   dart-sass,
   funkwhale,
 }:
-let
-  yarn-berry = yarn-berry_4;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "funkwhale-frontend";
   inherit (funkwhale) version src;
@@ -25,27 +21,26 @@ stdenv.mkDerivation (finalAttrs: {
     # https://dev.funkwhale.audio/funkwhale/funkwhale/-/blob/develop/front/package.json?ref_type=heads#L139
     ./yarn-4.14-support.patch
 
-    # when singing up the ui errors with a length not found in the console
+    # when signing up the ui errors with a length not found in the console
     ./signup-bug.patch
   ];
 
-  # TODO update script
-  # yarn-berry-fetcher missing-hashes $(nix-build -A funkwhale.frontend.src)/front/yarn.lock >pkgs/by-name/fu/funkwhale/missing-hashes.json
   missingHashes = ./missing-hashes.json;
-  offlineCache = yarn-berry.fetchYarnBerryDeps {
+  offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit (finalAttrs) src patches sourceRoot;
     missingHashes = ./missing-hashes.json;
-    hash = "sha256-qY0yJk6IY8srLNJWSj4eBTuGoVFOBX8cc1QLODP8qMA=";
+    hash = "sha256-N6hgAw1mi+vazXJGO+t5kqoGrmz8AmosLObcZMVhQBg=";
   };
 
-  env = {
-    CYPRESS_INSTALL_BINARY = 0;
-    CYPRESS_RUN_BINARY = lib.getExe cypress;
-  };
+  # There are basic cypress tests which are testing the demo deployment
+  # So it requires a running funkwhale server to test it, we do it without cypress in nixos test
+  doCheck = false;
+
+  env.CYPRESS_INSTALL_BINARY = 0;
 
   nativeBuildInputs = [
-    yarn-berry.yarnBerryConfigHook
-    yarn-berry
+    yarn-berry_4.yarnBerryConfigHook
+    yarn-berry_4
     nodejs
     dart-sass
   ];
diff --git a/pkgs/by-name/fu/funkwhale/missing-hashes.json b/pkgs/by-name/fu/funkwhale/missing-hashes.json
index 6f398b623844..95d7e2bcba0b 100644
--- a/pkgs/by-name/fu/funkwhale/missing-hashes.json
+++ b/pkgs/by-name/fu/funkwhale/missing-hashes.json
@@ -25,6 +25,26 @@
   "@esbuild/win32-arm64@npm:0.25.11": "01a7db317fecb784cd273ddfb0f3eb35871709904cc879adfbeca139cb33fbe8db6d33ee53ae4eb3b4185ef9fb6d6f140d9ac0fcbbe61518cf546487d7430dcb",
   "@esbuild/win32-ia32@npm:0.25.11": "cdb90fcd780022685374b762b2f6fdd19501ff43c4b4b63b9b875cdb56d4c79b4747f36f4893ce57d3f0c520aaf30b0f31309e606bae14738300b22bbb30b1df",
   "@esbuild/win32-x64@npm:0.25.11": "a7b6080abc4d575c0572e880cefcb24faf89f7e48057652d6ab11e2e5b3fbd4555d27246ee281d5a1ac1f744a29ff90573e7075310e171ade9e2838665caefce",
+  "@oxc-minify/binding-android-arm-eabi@npm:0.127.0": "1cf13d692c2bb2f2514a0a35ce963a0738fcc50637da256b80c00b70ea826acf509a221e5b850f41de13d8904f3a64d538b0b41a6314149b732cf8bfe85e8317",
+  "@oxc-minify/binding-android-arm64@npm:0.127.0": "26eca7244d49e7d7abac38eb5c20f80ebe84901a00995c5ffd87642d742d8c9c9d8e8427f026825027749bbafc7e3c3719976b3ed97ffb25df65aa72cc112e27",
+  "@oxc-minify/binding-darwin-arm64@npm:0.127.0": "c15b08abc8bab159328299acf9d4be5528bec31947a58519bf26e314fd156e2630c20d87e496f7850515ebbff50f645f00833ba42194a29eceb9fbb0a17a056b",
+  "@oxc-minify/binding-darwin-x64@npm:0.127.0": "1ecfba466042f144f8aaa43a90016f4aeb1a9a476319c353bd6ffda29d20b4931822656f832e8196f9e532cfa45478026a3aeb9bc8db12be0f62ee9e4f9c6b21",
+  "@oxc-minify/binding-freebsd-x64@npm:0.127.0": "6e665aca51962cfde890b6f2c3e15a305cc8d164d6a16f68557eac98710be492f1503a702bb050fd345a1d41cd9675f01b26e2d14b90dd2a132c5c17dddc8b95",
+  "@oxc-minify/binding-linux-arm-gnueabihf@npm:0.127.0": "4cafe9bd28b7ce4214a8e1d80f65e5eda3ae0c3636247d524344ced5f9675b8e7d80f88162ce676af167dfa4f6de6803f1bf0a00c42845d471a8b2f3125424e3",
+  "@oxc-minify/binding-linux-arm-musleabihf@npm:0.127.0": "363ff83fb93d484af5dc1ab60a5341aee1733d999a74396b7a91fcdc3e8f8e22b0008b63316125e2caeaa3b171e10ef61aa51f5526d9daeecc96b5f7a20f3c96",
+  "@oxc-minify/binding-linux-arm64-gnu@npm:0.127.0": "a5778336157943dece2a464df71ba6677760e88f87d7c11d30daa98b148c80dde910a352c7f69799b4f4d21504f3b7b91640e1884b2577af55289e4af3acb078",
+  "@oxc-minify/binding-linux-arm64-musl@npm:0.127.0": "3e8f84477b503674d4e93669447645d38a80289e9a8bcae8502d52a6a35ce73c4751c199fed956406bd9adc1228b87075ff7398f8ec5ade4dd6c37265729d693",
+  "@oxc-minify/binding-linux-ppc64-gnu@npm:0.127.0": "e128d0d559bd5edf69d110b0f625cec77343d4296e1342cd90da7729e390ab25a7907a49d720e3b6f695c693b30055ef162dcc9cb54bb4b1ecb1b2238acf0357",
+  "@oxc-minify/binding-linux-riscv64-gnu@npm:0.127.0": "6f8563a00a51451c683fadb3a4cb8e373bb8de4df797f5c8db42d5eef74f4e78376d44793e9f69f1ffe4ed6bd1279e620759b1cbc5ba5080d47fb06a1820b428",
+  "@oxc-minify/binding-linux-riscv64-musl@npm:0.127.0": "bee4ff0fdaa83c29eb70a375c0474d5d1a6cfd8a4201baccc1ceade1cd778ccffacb44b80f450851c84e9e286792b00a9e5b621b7d6b52a884337cdc9f3b79c3",
+  "@oxc-minify/binding-linux-s390x-gnu@npm:0.127.0": "a583265f1a84dacd8de34562947a8b2f2a22db6782bf9280e4d886e3c44d7209bbd725e620da28ae13b8ef2dcf987665fe0d4a34f34153b5d1ebb4164d38fbe8",
+  "@oxc-minify/binding-linux-x64-gnu@npm:0.127.0": "d7c1ca2bbcde97c422a1ec91c5426bde1fa53fd8a772e7e9380469603388637d88935374eb165577c02a1543392119c1aebc0632da8714b1f7ca3bcd07d9e0b5",
+  "@oxc-minify/binding-linux-x64-musl@npm:0.127.0": "481e912c66621432096095a7d307df6c64f8e4e8a0ee8593992c8d0dd92bc59ce354522808e779eedd4e7403befd791ce5510553aed49df4d9ca1d46048a9b83",
+  "@oxc-minify/binding-openharmony-arm64@npm:0.127.0": "bd05f87336cba92fdef1e2494da395efe3bef644f8d01c4d4d7467bd5a0cf0835e13531526a11fe5bb235a2d28d44af4efdd737e652cc9b957074604ab98d30f",
+  "@oxc-minify/binding-wasm32-wasi@npm:0.127.0": "f7b337800e1177a4385e32d8d6045cda48b7cb18d9ef22309d857a962e0e5080a28baa019491471563dc8a77cfed43f162e9ede309a282d093eda947c1995a6a",
+  "@oxc-minify/binding-win32-arm64-msvc@npm:0.127.0": "cd2d6dff2fbbb40b67aa9109d2a86d0d5acd6a12458f97b14ee6d30c7a5fba4512a81681871fcb0844e1e829fa01afb1bd3ccc6744d3fc6383389a71e3b69b4d",
+  "@oxc-minify/binding-win32-ia32-msvc@npm:0.127.0": "1772fddb4bb8eeb5a600c933938042df01cd7457751ef941912c1cfec94d60c71f50bf3895ebb0b2a6684b679b3a9129fb6f4474959437d02f3f01db1ed2fe42",
+  "@oxc-minify/binding-win32-x64-msvc@npm:0.127.0": "5e47d7480a076e385cf4ce59164c03222916b29ef5010369ebb8996981a3bca10ec9a45826efa95fe22c3d14296415b8b162fabb36a24d11810497d27c81d518",
   "@oxc-resolver/binding-darwin-arm64@npm:4.2.0": "fc9857144a9bf00fb3cac55c9bad278e833be224edf714525928c69447ec4f55d1648d0cc5b000aa695910a2f6f4520dccdc21f79ca878bcb555b7ab515a57d4",
   "@oxc-resolver/binding-darwin-x64@npm:4.2.0": "944b3f8951d8e08ebc889daf1e0fa44755f6543964f83f439897b1b9ed1948afda1c2e26184cf8118c71cf384a6a6b0e621d709bd6ca36497816746127282dcb",
   "@oxc-resolver/binding-freebsd-x64@npm:4.2.0": "525cbf569ea8df05b184154184fd036036a7255e0ef54292882563a76ce4f1fc1fa43c996f2152197be808fd384bd8b4f31e76f874dcabf4425981fe7add2be8",
@@ -49,64 +69,32 @@
   "@parcel/watcher-win32-arm64@npm:2.5.1": "e015314d6b9b727cbe25eedf963ca8b23bf6d4e78d3c28008bd0d2657940ad54a271330486df3a93a5f1a30f2b8d052d14415b85cc7e7b747c6c73b5dc055628",
   "@parcel/watcher-win32-ia32@npm:2.5.1": "920b6ad6a2095aeb9c2d329c5118472a3c14669fa93eaa99aa8050c76c5c2d3d76d92677167ed748c2ac5487c568d5df16d5d94f4bc7c354094fccd8e0d6350c",
   "@parcel/watcher-win32-x64@npm:2.5.1": "8f1c8e41ec9f86e4dcd0d4db0a077742d5dcc853f15ea888387183e34e2efcff09fd1cc9ec46fc1121b9ad4ddc0e221283f2ffb23cfd7dbcbb8b03060b461963",
-  "@rolldown/binding-android-arm64@npm:1.0.0-beta.43": "568548358ad3e55e7a5de1a0fbd07164288a362097d41a0dd08d662ffb9243120516d1972dcfabd510f7436a270afa5163cc0e2feb0877e2c45f7b934a5b0972",
-  "@rolldown/binding-darwin-arm64@npm:1.0.0-beta.43": "b0dd869770a55597fdfcf8b06bae41d5d1be41e2c6d8df8c6d48bf57c54084af0713398f31dbef711c6489c1ecf40777b2a301d0320af9ad7fea05e61299d4c8",
-  "@rolldown/binding-darwin-x64@npm:1.0.0-beta.43": "ef0ec9868c8c03c526fa4a593a312bea31f5ecb899912fb10a025aba4ffe3b5416912f9286bb2d7ae96683e73779fce4f5e4eb5ccc6869759c97f05cfcb37775",
-  "@rolldown/binding-freebsd-x64@npm:1.0.0-beta.43": "8b7bf0ef55e7f6c9c0177c3e300c48f76a13b9f9bada74a8d6e1d57f2659d401d6b226a9c8dd5cf6aaca9b5a32e680cc1e738040a4c12dc324ae46722b1ca1d4",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.0.0-beta.43": "4c6fb444cc9723b3210154cdb31cbe122859ef032c301699ae62cbdb7c426aa236effd931056f09ac439d560751526fac976decbc5adc8258c9ff9ed7db517ff",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.0.0-beta.43": "58cadbcb7a26f9d4af68025d49156bc28058742d6fe0264ffc61eb7f9ae3d07bbad225f78f59924e396c8172a223bdf6db2b112fd50ab20946f4bc9070eda37b",
-  "@rolldown/binding-linux-arm64-musl@npm:1.0.0-beta.43": "2ff14364914fa7996797a755d14dc61ee944f66bf54e59ee0d88cd68e71671f94d0ae1e0e0308d3dd38390e8b00f989a53dcfc42a074ba97721670c897813e17",
-  "@rolldown/binding-linux-x64-gnu@npm:1.0.0-beta.43": "f8d8010fd7427120b42b32bce1b8d4f2d63fe0a38c28ec24abbe1c11d7400c80f116569e18c3d186bab10d2c3a90df591742e050d93a0551aaec566da99ff14b",
-  "@rolldown/binding-linux-x64-musl@npm:1.0.0-beta.43": "3cfb9c0f5dd6c1d2f8c60e46cf48a67eed1299dce4fb7e13547f89adb7266557014c0376aeb282e0969f6109733925345cda4ef8d27eda161da5d7365390710a",
-  "@rolldown/binding-openharmony-arm64@npm:1.0.0-beta.43": "4c8a36968600f6962fe149b3c4faba4466eb499ebfb7941dace01ce80616745660af084ec4aa997c7dbf1ead1558eeca355e1e33f0aaa4b96e588b26c3816ac0",
-  "@rolldown/binding-wasm32-wasi@npm:1.0.0-beta.43": "25d79c08fcd18b7269a6dd1073a2bb358fbd816880909bcf6599c4de7e7e0bb72236f59efc9ef62db6a508e650fc338986bc0960fb8c752aad121af322469386",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.0.0-beta.43": "d829b0d94d301c5f51466ecf85656d24cd2f5f71a532972e2c3bec7f72e5a58b557e0ce49081159a969047ebac056230ac41cc91f61874ee248bf3611ccdfdb7",
-  "@rolldown/binding-win32-ia32-msvc@npm:1.0.0-beta.43": "5ce15eb693a2243d47a844fe442e71919050146c86655ebf80524b3de5850669915e14cf1d74310e8f41fc0252a97af0c49862126c90f06fddf590ec5b230a8f",
-  "@rolldown/binding-win32-x64-msvc@npm:1.0.0-beta.43": "09b130cfacc3d60dee4525622c0e933630aeebbca25d0f778802d20667635510c505f410b7f85bec2921eb21f141a1ff234aaea9c79eaf30ee3dc0b3d9b8ec59",
-  "@rollup/rollup-android-arm-eabi@npm:4.52.5": "62451748fde2f4a8e8423b2e7f83fd0342e57433fa0f71d378ea38ed3f85dc6a0706ef9feae21d79428f4e274da45c07bc49eb1b3a82c08f6b98d8cf20de83f7",
-  "@rollup/rollup-android-arm64@npm:4.52.5": "d050880ec4e14c0d1ab7e32e6a843c3f39b4161ddd574532482807e6e559e34dee8bfe3862bf06a62e79e46a410afaa3dafedc5e0db41db5cf39c10bbcf32330",
-  "@rollup/rollup-darwin-arm64@npm:4.52.5": "4c7a2994ec5bb915b5b455a507b296c892c914ed0c0c3e8e1958d7e021dc47627a27c756f1628aca2e2ace8487dc93dd801483f0ec40f92603b6a788322e66ed",
-  "@rollup/rollup-darwin-x64@npm:4.52.5": "fcdc3b7954afea6dc191a6244e793a32e8373e1798020d1cfcaf5da48bd23c533b661763d2dbfb87412bf5b1a59377ec06560f64da869126ab8c995391de9047",
-  "@rollup/rollup-freebsd-arm64@npm:4.52.5": "f52788b616f5bc4c5edbc41ca2ac4fde7fbed678a0d2c3249111f4322a76550e682037563d07a0f07eb21f82289e9c5616c41797f3d9caa6d5b4261b8e1ce642",
-  "@rollup/rollup-freebsd-x64@npm:4.52.5": "8fcb45fd9b7ec02848230cefac866bca73f38071e2e85e1217627007df211e814743e3e2525b236dc410acea7f7c4484050e2338391bda509bac34e7e0bc9ca4",
-  "@rollup/rollup-linux-arm-gnueabihf@npm:4.52.5": "ff055f9efd2f8d1e1ced74a0defa0d089b54789f2b3d3d8f9261180059d6cd45fb895399c938c87467419ce1b37f7c50eaec333d5f140e7d8b53874cfba7bad9",
-  "@rollup/rollup-linux-arm-musleabihf@npm:4.52.5": "2932799d8e79831d1f79032d2bced666503466a5d3b87e98a12f577400bad80dfb5ce2883318059c038d061319ed51ed58213bc9b253b3c60a1ac5ca3807ba46",
-  "@rollup/rollup-linux-arm64-gnu@npm:4.52.5": "f2bf47b114856efd75e23baa3c3954fc2a8b864d678610fec5c2ecdab5736d1068fe3c813d29592a9de3f54c0de4055190670ef842333f5bc9e34e1221fb403e",
-  "@rollup/rollup-linux-arm64-musl@npm:4.52.5": "26c8ded405da1a31c414677de84c261d1139cd7bf568e979036d39c613a2783bff559ba9cd4ebeda06c517d709050fea97ed65ca482316322984a1bad51ccc05",
-  "@rollup/rollup-linux-loong64-gnu@npm:4.52.5": "3fec9dbb69d304495c40c26d49e736ae98ac173368ed0f0115fdf90b464e8bdd716b5a10f0458438a8ee31d5b13cb219ceff2ea0773537a87b597a3aaf6c0fbd",
-  "@rollup/rollup-linux-ppc64-gnu@npm:4.52.5": "542b1171f910f3298a1f326ca6dfb41463ac8a9291f21502830a75217d91c38a0701517c4424c1d114b7fcba06b5fdc1ac95b9814ff542fc1c5741c965a12fc0",
-  "@rollup/rollup-linux-riscv64-gnu@npm:4.52.5": "3f8a728b372d5cd2964281bdfe6184cd6dcff579681ea3a9bcb240d2fdaa0181a763f6f34930eae206d00c687cbecfa3d3b18b49bfdef0b772809fac80e007d8",
-  "@rollup/rollup-linux-riscv64-musl@npm:4.52.5": "26b5a6d0983aeea544421d697787a540de653a84f948389280cfde0add366fa0fb7af4a5e67ca490a63a8fabca801f04b23a70bb948cbe06d48aa0ab0b3fff73",
-  "@rollup/rollup-linux-s390x-gnu@npm:4.52.5": "6f4b1605d9cb191ec404ad2418f5fbc43d5585a83eeb33f8a8de6d2393e4ec85fb42a4e55da7d100bdd708e830e89b815d4e444f34b3002096370b1e1e80bee7",
-  "@rollup/rollup-linux-x64-gnu@npm:4.52.5": "70fdee240db9c56c9a2a202450f4fb2b8cad059bb001c10cfc37b8ba1a333f1ad61b4a9bc01df005d9d0eb9c7ae57103c70c4ba58ef89942e11b0eb449cb3fd8",
-  "@rollup/rollup-linux-x64-musl@npm:4.52.5": "871865574e0a5f79af49151685b1e243d43f0eb11100cffb9d835c4aa3423a471dfbb56ba7d16928eb11df7956e307c74d0b5cd872db711cd382bc36e487be9a",
-  "@rollup/rollup-openharmony-arm64@npm:4.52.5": "15150989aa46138a5675962f1bfb01640a212e26976e799be4b0029c2e6f0e7a21b32754457b13dac05d02aa04814b6d0a6ee43dbf3473dc9fce00c7d8c0155f",
-  "@rollup/rollup-win32-arm64-msvc@npm:4.52.5": "6433d349de33e71bb1cd11192ac58827630ef1b4eef79af40708cd7a8375922bfdcde69ed9e31309ae9b9224e3d9237ac00191a1c8406c7e3bbfa99d57baae00",
-  "@rollup/rollup-win32-ia32-msvc@npm:4.52.5": "0da2d66ad1bc046a601b9de5a1266ba61a08e211df670d056451a58ee92a1a1de3739cfae853bf133c4204802ec7c72d2fae607f7ef31789e6124c23441f3f07",
-  "@rollup/rollup-win32-x64-gnu@npm:4.52.5": "a7d3489e79f1cd8e4d34e784f3e32e9681170e4fc7d568cf43b31511c6b9c0e03db722c76baa595799c85ebd96a7e6ce66670ec00ed253e674d7e732a244c554",
-  "@rollup/rollup-win32-x64-msvc@npm:4.52.5": "eb1c823b1e13f27b49321ae56f4c35710194d674034820f6c0b66a2309cbefaff7bc4a58e6c3fbb2453f8913f4aa1cc173cf9f6e9085df47f1922626630260da",
-  "@tauri-apps/cli-darwin-arm64@npm:2.8.4": "de198401193ce2ca4c07ed43ef9a89db2d352290479779ba2465a3aead697c86bd489a262e96e08dfeac1c563e3db706ba82f0e1e142638494aa4a9800816a1e",
-  "@tauri-apps/cli-darwin-x64@npm:2.8.4": "f708ba1a329d907e675612b8458ba5ada9649731857d4ac57d89e8913f213acbc85ccd40617063edcbee199f024474820d41e5381b0020323a6fb6b5de7877f5",
-  "@tauri-apps/cli-linux-arm-gnueabihf@npm:2.8.4": "a2d64ec5120f1fae3e6a3af28e5ccd3543c94f97277765f97a4bb2932143530eb16de2d2a6dd9f581fca44bb0522ee0551e6211d3f314d15d5f4a20771b272cc",
-  "@tauri-apps/cli-linux-arm64-gnu@npm:2.8.4": "a7cde7b644fed1404cd6d2a863b11e6734fe5a3f23af56cb4a319cf785fe14d6d8109a3fab0c484563e9273e31e5147b64ebd652de64417bf16546776ecdcd86",
-  "@tauri-apps/cli-linux-arm64-musl@npm:2.8.4": "5c7f527c46e7052d14732bcc08cf3a6fc0a011302e3c4e55248c98b439eb1c4eaced2fd262a6f700cb5ca37770d39f755d2f1c44ae4a21ad3fc323538e1954be",
-  "@tauri-apps/cli-linux-riscv64-gnu@npm:2.8.4": "3858837346d2ca006e4b8418dda4b68102059280e76aef2ebe4b90577a41407adf9f16674402140bf01b120f455453ea0099ff3f88274645e3b748c3c45c30fa",
-  "@tauri-apps/cli-linux-x64-gnu@npm:2.8.4": "b2d7c74bf0a7ad34b0009bd19e6f0bd388775e43365ca3d1bda75be06e15f38ec2d53f528bd08d14cfa170252943d656ce5ab554d5687d288a85071c47c0c7a6",
-  "@tauri-apps/cli-linux-x64-musl@npm:2.8.4": "d7f2755cfdc74bb416c73a1510002c1e8ba8450aa44cd5d562ee08ccfe20dec95d962f6098d8c70a29fb4ad1088b9583bc34191def6cfbaa05bb313cfffc250c",
-  "@tauri-apps/cli-win32-arm64-msvc@npm:2.8.4": "cc00c4edace7f25f11d5789f9727d9861dcb15181bdfac222d2be66ade3558d941e2b523d51c7468227633fd4bd14fdd49cba4433677bf9da97ce82f5a40aad1",
-  "@tauri-apps/cli-win32-ia32-msvc@npm:2.8.4": "e25cb4cfe210ae6a3c4599b58a5c437004f0219483206b3f4b58d4023d1eccf2859037e37b9a4fa65ee974c2e0052a36889dd414003a764757b413edcd15c1c9",
-  "@tauri-apps/cli-win32-x64-msvc@npm:2.8.4": "2619e879a1df1deae8aa026fd4b2ed5d9b618abeef40328549f2eda3d5669136ea2c07338ef424f7072d4d0be2d977cf467b15b3697abf5a7323ff4932eae692",
-  "lightningcss-android-arm64@npm:1.30.2": "7b8a62c7aa787251381e9e082fc19991e8bca696f17be4dad0a5c3a31483d1452e6f8b04713b9c9221ef8d9b011510ee10d69c34005294be92ba2e57ad075a90",
-  "lightningcss-darwin-arm64@npm:1.30.2": "fe4f6eb4af66f95a0f83a9b4970f863417ae9ac394b5c963a20cda24ae08ae0ce6ebdc6f8e664d8b53717afb936242b9a73394584b55ecf2978babab50364e93",
-  "lightningcss-darwin-x64@npm:1.30.2": "b2d82add63e88d77dbd08508a32c1c28a12de826d4dd70f6ec17ffae9d3c5bf1be7a7c35f154bf98bca4164b7390ba515202884e4cabaa83ed7f1727baaa08fa",
-  "lightningcss-freebsd-x64@npm:1.30.2": "cea6113555ed6fd69e10c67a8616d3b4c743eacd817e93d290b7d85d1c2eb29386466e55f61890f4aee87cafe062ef037b92824160418dd1c299bb7d15796cec",
-  "lightningcss-linux-arm-gnueabihf@npm:1.30.2": "93119a9476759aff2a1a3fe35dfdfd39b0eab320b76725b36bddfc11f258f80140831169ed10f5528349863f7c6497358ec73d3c13054e6dc72ef5b26a22bd26",
-  "lightningcss-linux-arm64-gnu@npm:1.30.2": "c52236dd9777f150b849e0ed4ec1a4d17dc2bbe1ffa802286483d9c71e868eef16b54e348e410d44921262beb4474d2b4c90c268aa2c1109e55899d7cf8294c8",
-  "lightningcss-linux-arm64-musl@npm:1.30.2": "85b54252172367c9b15be312c55f982d0541063b0626faa370c26d5eb8bedc36e036b6081374aba35f68d9e82c729239fb7af52f997004df715b09a6f7c5d453",
-  "lightningcss-linux-x64-gnu@npm:1.30.2": "658f54482728885541331184a5fefc3df76e1f4d691ad28d70b559dc391d552837bc95676449e48cbdcda8d63165f0f56c921a09ec2c6fc591b427c566e0b9ed",
-  "lightningcss-linux-x64-musl@npm:1.30.2": "6b046d57dab2237729953f1350a922844fafd16bdbae3a9ee17b04abdc2e2d2392ccd61932e7210276bf18938165d900517d2079ec57d866fd288b8bba28dbd4",
-  "lightningcss-win32-arm64-msvc@npm:1.30.2": "f8383d06fe81494ba34b9bd7eb713ad91dbd84d4f321526b5190d7908e95591e462159acf71f6d3a0c33ea1251d5e80c012d255d94e9aa4187a476a810a249bc",
-  "lightningcss-win32-x64-msvc@npm:1.30.2": "ab86748b46ca851d29c387cb349cd35ca9da6fc73082b759ef84d358ec08ece6491e0eb137ea8b30b85419c20075c59f44620ab026d9a0aa0e86d3e0a610a960",
+  "@rolldown/binding-android-arm64@npm:1.0.0-rc.15": "0c78d6321d2dedc0c6ed4b5541328f6c04e8530a3c294b477cd9741e2af7c8377a51474f0171c85ecf63bff5c8bb31ee586f40f13fa265a869247ec3d6293204",
+  "@rolldown/binding-darwin-arm64@npm:1.0.0-rc.15": "598b8cb87d8ba8df4e880e0d6903f7f4f32b3e7b2804429cb3ccc47a69b8e7b852b2e3115a8c3a882d14979909f9464e8da55c2c52a52cb18a81df7e8a1aa654",
+  "@rolldown/binding-darwin-x64@npm:1.0.0-rc.15": "92fdfa58a8d9edaec4c1766c38c34f657715d2c8faec141590812d11ba6a6ce52530e55a6a2515fcd2ec6287e50187a458f06ca3c6813130cb9869a99c9f6f29",
+  "@rolldown/binding-freebsd-x64@npm:1.0.0-rc.15": "04e8288accf007c82e8bbe75af62d4ed570bddd7b25a178506fcf97daa0907cf6f85ea095be5826095242ac1a4923196059f53a9e8fdd0e3c34d9ed1c00d64ae",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.0.0-rc.15": "4cd7452e4fe4433b730585bcbaf210efc50621bca5906204179ffe80748bea187398d4091dae64079f0c7ebfea1987f0b1c045ff60209ab0f60be9e04eccbef7",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.0.0-rc.15": "fbddea791134b45a94aa5aea640a177d6feacd81a44f9ee3615da3daa824dc2a193ced6e8f2a0bb0676fca7b224525513b451cd8f78b379d7b1983fe6a0360ff",
+  "@rolldown/binding-linux-arm64-musl@npm:1.0.0-rc.15": "b325fa98753bf41100c5d95145f30ce92b5f69f6989973306344b1644fb21633454aa216f28355c74d0e7bd5885bb6d2c80d0f96dcc2b869ca7e63d8b22dbe91",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.0.0-rc.15": "0bff0d2724912079dcedfbc0a86dbad8e3e376d2d619cf36917964701b9ae5a39afa5ff49d3cb5b2c3e17437c559314cf8e17433ad3bfb4b64229d9c8bf1ebca",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.0.0-rc.15": "6718fd91ead389f3bdefe22fd0344b490d3f9350697e4aa35a0fb55957aa1b127d26aaecf9bc2d49f1dfde62d9d4717cf5dfb7d93ce3b871372ef9c6cb7a1b1a",
+  "@rolldown/binding-linux-x64-gnu@npm:1.0.0-rc.15": "cb7628e1a7398ab5fd07dc79a38c73a27524d45adc989b5d906ea37e23b7692123d607d07fb9fda35485d6caba545ae41c561b9632aefa0bff76997208f83eae",
+  "@rolldown/binding-linux-x64-musl@npm:1.0.0-rc.15": "f59fb354b8cac55d123f6f3fe7bf8210402f97ed4be3f3a883c6c544ce1b825e36154f479d45f6e9f23c1fcd8861e9f3873dc24278631db871d263db3bea5580",
+  "@rolldown/binding-openharmony-arm64@npm:1.0.0-rc.15": "b6c220a48ace9c381d238dce2caaa8453da1d3fe9312bab7babf127a500bdec2bbe30bd381f9945af79c30fe9ca0185108b86ef311fc83ecb83ef24f7a587902",
+  "@rolldown/binding-wasm32-wasi@npm:1.0.0-rc.15": "9cd39e02ad5f43fc45901d074df10c0e3532d9077a6e334e431de60f90555c15e5445d1b5156c10df49d28839f9f15d5d808666bc8e70ab065bb9af3b8567e7a",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.0.0-rc.15": "cfc32a72e8a3900f356b0b359520df3f18ac79379a273a4c53b00b1555123dcfd8204cf9976762664898b0c6c949c0edd4be850ae254d2e84a40fcb8352858eb",
+  "@rolldown/binding-win32-x64-msvc@npm:1.0.0-rc.15": "f0bd2876247f0834f135c1ae150b7d5626d54ff399b4a6193626dc46a0eca22374a43c64afdf3eff8e8e9cf1f20df826bcd9fd4219df3fece03972b8ae080e20",
+  "lightningcss-android-arm64@npm:1.32.0": "1cb326ad39dcb02cf9f45025c167b6900e3a04b08f5149d3c5ee26054b00d08db3736fb69183a6c3ed1cb32dddd148608c784b6631b4777623f7dd0c032c392d",
+  "lightningcss-darwin-arm64@npm:1.32.0": "da954d0c215d0e95f15a92c8717f871017586e1332b98fd40e96196571d2fd3d51a727dc530768afee9f6a04da210510740574dd0c8dbf2ecced79e5996f1a06",
+  "lightningcss-darwin-x64@npm:1.32.0": "b1d298c9173f839e8447d1917ed8bc5ab098ed0fc4e4b419d36ac5afe8b27bf21cb47d00a35c3d2edadcac598086e9b4f26c992a809d79f9681d6865a230d79e",
+  "lightningcss-freebsd-x64@npm:1.32.0": "0eb59f6acf2fcdc944c921b0ac2a16ee803452b9438f573ad6bc41be00040b791ed698698ed5c06f98ef43a6fed0a54987ba3a88da204de9978db2fca96a4a65",
+  "lightningcss-linux-arm-gnueabihf@npm:1.32.0": "7d1ea43986d2370a90cefc920dac3e041e0d19445cc4fdaf244644b57b6937588d7c3a464c31440617231f55a6dad79744cf707912e05f3b46a1694abb5b4e00",
+  "lightningcss-linux-arm64-gnu@npm:1.32.0": "f01ede75f41480a164d18338fa46d9fccdb4a821717174ce848ff8b2aa4badba4f1d331deb3ebec3ee2f0eb95bfa2e35f54877f371427b04e6f36a4783aa1414",
+  "lightningcss-linux-arm64-musl@npm:1.32.0": "38d373f99768f1c5ab6a9c87e1c0ec45eccdb3fe4d216dd5cd06629648c4b0689570ad4e89285d490662cde1790cd36e6b3d176c14e5e31f6869c604aa2df820",
+  "lightningcss-linux-x64-gnu@npm:1.32.0": "0a1433d46a4a010f87b615c3fa43725a456bae259858a2c927899cbf93074f0ae40f49901bf6af6daa30a4d169c86f594f6341fd775bf7b59293b8d7947b81c5",
+  "lightningcss-linux-x64-musl@npm:1.32.0": "a6f48ccc30a73d30563c7b61856d1fd6a8812ce62b1bee797f227e06612df70aab4ccd1908552952f77ca7ff2a51019f62d14ae5310ca67311635eeec55d3a9e",
+  "lightningcss-win32-arm64-msvc@npm:1.32.0": "a919be7fb298c1102bccf18b6f83d54946adfac70ab2ac9c95e4ae38ded76d8f530215b0bcda4d38df4ffc40a70abe3afd91d01d35fd122e7d119ed0e46972d0",
+  "lightningcss-win32-x64-msvc@npm:1.32.0": "5b8d3431aadbdc40a0a7eae32f2415e4f28b547af1a1cd5b35a35d67f772a89492c7fa03e9fc88ce804b14f5f88e412e49fff40d1b0aad67177de815c434207e",
   "sass-embedded-all-unknown@npm:1.93.2": "a71f67fb4b9602e914cf752217769a60f4f458cf16f02b6c9a037c7f8ef4e0e47b2ef3459994e66ba783588594df37985ac5f7f4b27ed392c1f9dbef35660357",
   "sass-embedded-android-arm64@npm:1.93.2": "64c9befadbb9e25573c4bc136ee6426f8e7e066c239171777a358f00e60e44fd57203c325206e27fe9aacb46bfb791503ec4bff0f96308a3e09c17dceeabbbc5",
   "sass-embedded-android-arm@npm:1.93.2": "c1ab390df3b5464a674cb2bd3dfc63fb1b4436284445296cb9f7c3aeaa1a39741eecffb324d0eb32b603bb366a811ed5fae0e5ecf7daa8643c40e0337f1558e3",
diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index 83a1479f3a64..d56068ac1d5b 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -8,18 +8,12 @@
   redisTestHook,
   funkwhale,
   runCommand,
-  typesense,
-  curl,
 
-  nix-update-script,
   nixosTests,
 }:
-let
-  python = python3;
-in
-python.pkgs.buildPythonApplication (finalAttrs: {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "funkwhale";
-  version = "2.0.2";
+  version = "2.0.17";
   pyproject = true;
 
   strictDeps = true;
@@ -30,7 +24,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     owner = "funkwhale";
     repo = "funkwhale";
     tag = finalAttrs.version;
-    hash = "sha256-VTY9t+K3ne44rTDTctHMJALFpakdl+pld3t4/qHJm5Q=";
+    hash = "sha256-OOICdc86TspoAeqhiFKk0tTX7n4dki6YMtZk28x5p4Y=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/api";
@@ -41,9 +35,13 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     ./replace-unicode-slugify.patch
 
     ./fix-root-filesystem-tests.patch
+
+    # Fix compatibility with django-allauth >= 65.18 where filter_users_by_username
+    # was moved from allauth.account.auth_backends to allauth.account.internal.userkit.
+    ./django-allauth-compat.patch
   ];
 
-  build-system = with python.pkgs; [
+  build-system = with python3.pkgs; [
     poetry-core
   ];
 
@@ -55,7 +53,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies =
-    with python.pkgs;
+    with python3.pkgs;
     [
       # Django
       dj-rest-auth
@@ -71,6 +69,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       django-filter
       django-oauth-toolkit
       django-redis
+      django-silk
       django-storages
       django-versatileimagefield
       djangorestframework
@@ -129,7 +128,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     ++ channels.optional-dependencies.daphne
     ++ uvicorn.optional-dependencies.standard;
 
-  nativeCheckInputs = with python.pkgs; [
+  nativeCheckInputs = with python3.pkgs; [
     postgresql
     postgresqlTestHook
     redisTestHook
@@ -157,14 +156,17 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     DATABASE_URL="postgresql:///$PGDATABASE?host=$PGHOST&user=$PGUSER" \
     FUNKWHALE_URL="https://example.com" \
     DJANGO_SETTINGS_MODULE="config.settings.local" \
-    CACHE_URL="redis://$REDIS_SOCKET:6379/0" \
+    CACHE_URL="redis://127.0.0.1:$redisTestPort/0" \
     python -m django migrate --no-input
 
     runHook postCheck
   '';
 
+  # importlib.metadata.PackageNotFoundError: No package metadata was found for funkwhale
+  dontCheckPythonMetadata = true;
+
   passthru = {
-    inherit python;
+    python = python3;
     tests = { inherit (nixosTests) funkwhale; };
 
     static = runCommand "funkwhale-static" { } ''
@@ -176,12 +178,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
     frontend = callPackage ./frontend.nix { };
 
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "frontend"
-      ];
-    };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/fu/funkwhale/replace-unicode-slugify.patch b/pkgs/by-name/fu/funkwhale/replace-unicode-slugify.patch
index 68eeb9ed05b9..9e4366243ebd 100644
--- a/pkgs/by-name/fu/funkwhale/replace-unicode-slugify.patch
+++ b/pkgs/by-name/fu/funkwhale/replace-unicode-slugify.patch
@@ -1,5 +1,5 @@
 diff --git a/funkwhale_api/common/storage.py b/funkwhale_api/common/storage.py
-index ebf70a367..cf82e2d3e 100644
+index ebf70a367..b9bbe72d5 100644
 --- a/funkwhale_api/common/storage.py
 +++ b/funkwhale_api/common/storage.py
 @@ -1,4 +1,5 @@
@@ -8,21 +8,17 @@ index ebf70a367..cf82e2d3e 100644
  import shutil
  
  import slugify
-@@ -10,7 +11,11 @@ def asciionly(name):
+@@ -10,7 +11,7 @@ def asciionly(name):
      """
      Convert unicode characters in name to ASCII characters.
      """
 -    return slugify.slugify(name, ok=slugify.SLUG_OK + ".", only_ascii=True)
-+    return re.sub(
-+        r"[\s]+",
-+        "-",
-+        slugify.slugify(name, regex_pattern=r"[^\s\-_~\.a-zA-Z0-9]+", separator=""),
-+    )
++    return re.sub(r"[\s]+", "-", slugify.slugify(name, regex_pattern=r"[^\s\-_~\.a-zA-Z0-9]+", separator=""))
  
  
  class ASCIIFileSystemStorage(FileSystemStorage):
 diff --git a/funkwhale_api/music/models.py b/funkwhale_api/music/models.py
-index 8abe0d289..bfd354008 100644
+index b87db2145..3e7251e36 100644
 --- a/funkwhale_api/music/models.py
 +++ b/funkwhale_api/music/models.py
 @@ -3,6 +3,7 @@ import itertools
@@ -30,10 +26,10 @@ index 8abe0d289..bfd354008 100644
  import os
  import random
 +import re
+ import shutil
  import tempfile
  import urllib.parse
- import uuid
-@@ -779,7 +780,7 @@ TRACK_FILE_IMPORT_STATUS_CHOICES = (
+@@ -791,7 +792,7 @@ TRACK_FILE_IMPORT_STATUS_CHOICES = (
  
  def get_file_path(instance, filename):
      # Convert unicode characters in name to ASCII characters.
@@ -43,13 +39,13 @@ index 8abe0d289..bfd354008 100644
      if isinstance(instance, UploadVersion):
          return common_utils.ChunkedPath("transcoded")(instance, filename)
 diff --git a/pyproject.toml b/pyproject.toml
-index 37d13aa31..ad2cbda91 100644
+index b5aad994e..b68e92fd2 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -98,7 +98,7 @@ typesense = { version = "==1.3.0", optional = true }
+@@ -99,7 +99,7 @@ typesense = { version = "==2.0.0", optional = true }
  ipython = "==9.10.0"
- pluralizer = "==1.2.0"
- service-identity = "==24.2.0"
+ pluralizer = "==2.0.0"
+ service-identity = "==26.1.0"
 -unicode-slugify = "==0.1.5"
 +python-slugify = "==8.0.4"
  
diff --git a/pkgs/by-name/fu/funkwhale/signup-bug.patch b/pkgs/by-name/fu/funkwhale/signup-bug.patch
index 28a1a44d0baf..50037e90805a 100644
--- a/pkgs/by-name/fu/funkwhale/signup-bug.patch
+++ b/pkgs/by-name/fu/funkwhale/signup-bug.patch
@@ -1,12 +1,14 @@
+diff --git a/src/components/auth/SignupForm.vue b/src/components/auth/SignupForm.vue
+index 9d98df80e..5324c4e73 100644
 --- a/src/components/auth/SignupForm.vue
 +++ b/src/components/auth/SignupForm.vue
-@@ -195,7 +195,7 @@
+@@ -214,7 +214,7 @@ const terms = useMarkdown(() => nodeinfo.value?.metadata?.terms ?? '')
      />
-     <div
-       v-for="(field, idx) in
--      ( formCustomization && (formCustomization.fields.length ?? 0) > 0
-+      ( formCustomization && (formCustomization.fields?.length ?? 0) > 0
-         ? formCustomization.fields
-         : []
-       )"
+
+     <!-- Additional custom fields -->
+-    <template v-if="formCustomization && formCustomization.fields.length>0">
++    <template v-if="formCustomization && formCustomization.fields?.length>0">
+       <div
+         v-for="(field, key) in formCustomization.fields"
+         :key
 
diff --git a/pkgs/by-name/fu/funkwhale/update.sh b/pkgs/by-name/fu/funkwhale/update.sh
new file mode 100755
index 000000000000..0e5b5bce5123
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/update.sh
@@ -0,0 +1,22 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update yarn-berry_4.yarn-berry-fetcher
+
+set -euo pipefail
+
+# Get the latest tag from gitlab
+LATEST_TAG=$(curl -s https://dev.funkwhale.audio/api/v4/projects/funkwhale%2Ffunkwhale/repository/tags | jq -r '.[0].name')
+
+echo "Updating to $LATEST_TAG"
+
+# Update main package version and hash
+nix-update funkwhale --version="$LATEST_TAG"
+
+# We might be running from nixpkgs root or package directory. Find the nixpkgs root.
+NIXPKGS_ROOT=$(git rev-parse --show-toplevel)
+
+# Fetch new yarn hashes
+echo "Fetching yarn hashes..."
+yarn-berry-fetcher missing-hashes $(nix-build "$NIXPKGS_ROOT" -A funkwhale.frontend.src --no-out-link)/front/yarn.lock > "$NIXPKGS_ROOT/pkgs/by-name/fu/funkwhale/missing-hashes.json"
+
+# Update frontend offlineCache hash
+nix-update funkwhale --version="$LATEST_TAG" --subpackage frontend
diff --git a/pkgs/by-name/fu/funkwhale/yarn-4.14-support.patch b/pkgs/by-name/fu/funkwhale/yarn-4.14-support.patch
index 6ef622e1eee4..424ad26260d6 100644
--- a/pkgs/by-name/fu/funkwhale/yarn-4.14-support.patch
+++ b/pkgs/by-name/fu/funkwhale/yarn-4.14-support.patch
@@ -15,7 +15,7 @@ index 915e7ea16..7938d1d8d 100644
 
  __metadata:
 -  version: 8
-+  version: 9
++  version: 10
    cacheKey: 10c0
 
  "@ai-sdk/anthropic@npm:1.1.15":
