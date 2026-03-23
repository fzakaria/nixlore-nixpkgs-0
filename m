From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eas-cli: 16.32.0 -> 18.7.0
Date: Mon, 23 Mar 2026 22:11:53 +0000
Message-ID: <502838.patch.079df8a167f6@nixpkgs.nixlore.dev>
In-Reply-To: <502838@nixpkgs.nixlore.dev>
References: <502838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502838/commits/079df8a167f603830dd49b882a17f3d9fb1db731
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 16.32.0, eas-cli has started to use yarn 4. This includes the necessary changes for that.
---
 pkgs/by-name/ea/eas-cli/missing-hashes.json | 34 ++++++++++++++++
 pkgs/by-name/ea/eas-cli/package.nix         | 44 ++++++++++++++-------
 2 files changed, 63 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/ea/eas-cli/missing-hashes.json

diff --git a/pkgs/by-name/ea/eas-cli/missing-hashes.json b/pkgs/by-name/ea/eas-cli/missing-hashes.json
new file mode 100644
index 000000000000..ddc72dbc5b9f
--- /dev/null
+++ b/pkgs/by-name/ea/eas-cli/missing-hashes.json
@@ -0,0 +1,34 @@
+{
+  "@nx/nx-darwin-arm64@npm:22.4.1": "d1faed4c0f1e45398d7819c384f52dc8070990be07f7b337e87af37b891129f5b3d7a0f08287e71ce3a20902c9881bbf53ad763ff58bd3270a6a9bfd137161bd",
+  "@nx/nx-darwin-x64@npm:22.4.1": "ebe3622f46f691fcda61b4a1e4143ff9a745f044eb6c2f8d3ab8e97582e50a80ebf510bdd39770d62e49f493a46f4d41fedd75ea0c76f4e8bb7db75cf2beea0d",
+  "@nx/nx-freebsd-x64@npm:22.4.1": "76f86487736fa29f88543766512d8440ddc63275670a4b1dbc4010866d9b90dee8cf10b724b551132471985b6ae47ef002985126b62213fca79e01a524738354",
+  "@nx/nx-linux-arm-gnueabihf@npm:22.4.1": "6ce5850aa7710ae3a10e4a78c9182f9301b9f0acb4ac76065b8273c6eebee691f94b72bc77bbcb7612b470b942388a6fb8639d75f3fa5404b339fe4cc2c6b19f",
+  "@nx/nx-linux-arm64-gnu@npm:22.4.1": "8ed10b9b0564546eff71ab4a557d576e9dada624034a156aaf936f3d298086cf0ce8e0126640fd971de6c9381c367934375371d1251f2af657ee150ccfa18cd3",
+  "@nx/nx-linux-arm64-musl@npm:22.4.1": "f630b28c3a3d8f22da6589ff80bd340b01558ff77a14aa3d94ff1e70e218db0a35e06fc1ef428578a1a7e314ff682a651e99763eb9b29374e485fc038377e482",
+  "@nx/nx-linux-x64-gnu@npm:22.4.1": "a92e983f3040d4efc98ae673e55f970eab8839e62e0232776bb5eeb03e45842dd9b26791f8f82091a8f576238fd814432cc9c7d541d12fc6627e65ead7473fc9",
+  "@nx/nx-linux-x64-musl@npm:22.4.1": "85e5acadbc8d1d2586e9c6f6894c13810e940dfb6a5fa9c339a8a2f09d68068c267e8a08184482966fa975ef77b017039706d284ebc2524ec5f812f0c309991c",
+  "@nx/nx-win32-arm64-msvc@npm:22.4.1": "12837e85a771cf1df26b897a74e4e9509dd1781eb952c2bf2dfdbb94b321a5d6c22cd200e36f1009c7340e23eabcedd2d8eb01821412b9c7b8fe0fd58b03a4e5",
+  "@nx/nx-win32-x64-msvc@npm:22.4.1": "fd13df9537b5d066264f01f2f6da655c1c529ca2b300ac813c95ec6a6006542052a5f6f30ba9a229f34a6feefaf2b8c030bbd909bcea9ad7b07f88d3f3a16281",
+  "@oxfmt/darwin-arm64@npm:0.28.0": "93794b11b294722a3043a7b9568dbf811819593c7a3ce251fb9ef796db5aebacc0c4cdd430820516cd2d3f55fa7a58fa6a81a3a4cb87b06a552a3d6617321788",
+  "@oxfmt/darwin-x64@npm:0.28.0": "478babc40bb5a00dda21a834b73a9f0df2b9ed337e043a0610abb2a2ebe51ce3854f16d6a48eb31ee3f03cc0f9a9eab349435699d64a00674e8a84555fb98b26",
+  "@oxfmt/linux-arm64-gnu@npm:0.28.0": "0f8964c8ad90fadd30b882ec56f50cd1130b23fff093c99dbfe44b14ac85f6e28c0c555b193d5185e844a6ec83e31c64c4fe4931e17ee7826b06d030cf7499d4",
+  "@oxfmt/linux-arm64-musl@npm:0.28.0": "78c23082b45caa791fad976813562ebf545f29656cfe43c49f1e49774ff7b6155840fe0ae1686f43a403b37f2a9b2e2fbeec3948e82a62d7cc11fd20c103594b",
+  "@oxfmt/linux-x64-gnu@npm:0.28.0": "b4dce10a922fcda5b58ef387d9ac4e8467286f0f1da45965f191f665b2a27b37552ffd51e27b9087eae6968398a0c12ea8729adc0a93ba8a932367bb12d95110",
+  "@oxfmt/linux-x64-musl@npm:0.28.0": "e9836d05cba18016f1bb21c5277613cdd582568ae159e037a700812ca5d5e4e27b1e0684fa4f0e1b0b8afc41e7e9a44ba402321ef4a5e036f5276dc05b9f27f9",
+  "@oxfmt/win32-arm64@npm:0.28.0": "3bc2f46a50017ce9efbd18880c76d55608a7ecd951b3513eb028a94e70fce5ce3bee2352e5ab839114022ab7ce2a3060be6bcce8b7c02f0afb750ae1440d94f3",
+  "@oxfmt/win32-x64@npm:0.28.0": "ed1c5fbfc432e344859cb6d342eec4635e279e3cf0487bc94db38c9e37a9be76a7c438a89e3e83ddb72870ca76e11e26a0839dfa812e1be21829cbd70283aad7",
+  "@oxlint-tsgolint/darwin-arm64@npm:0.11.1": "1fd510da2dd0e8d702b6a0b45cdba95a18b7297d8ad70b7519f34946f13685f6ab8c738efb8a100d049e6140e66475716b6977dc28f7733dab3866cdacd0ba77",
+  "@oxlint-tsgolint/darwin-x64@npm:0.11.1": "827b645c54da4a3f55427503811a09d8a2347ecb09d1117162f44193a4c975490e959ae741056330afc148e4aa04ca906085f9d4e2eeb80e5580c76df5deb1d5",
+  "@oxlint-tsgolint/linux-arm64@npm:0.11.1": "58a587f696658e6e1f135858b55940db41a925bb4136cb2b28c54432229efba75588aaa9b0cd7ffb53b28bb0e63a540762f6e99a3ed4b10b2fcf3a4a8bb99190",
+  "@oxlint-tsgolint/linux-x64@npm:0.11.1": "e26e38d43b2d9bcc9bec06a448816767c6f10c5847d56bb2f24cc94276eccbda925ec77056d5387e293b6fe618f5805fc69ae1a7c98fe5c11aa8153e75283154",
+  "@oxlint-tsgolint/win32-arm64@npm:0.11.1": "1ade0355cd49c487c5e7e1c12d17329e0eb1aaca593e13f57bf078765eaa432e12c3933a125d79b6e1d7aa91796ec9acaec869b6e0f1b180acf49c60b796b399",
+  "@oxlint-tsgolint/win32-x64@npm:0.11.1": "0c80bed7fd3ef6219aa1c58ad7b86f5fec1d7096d1b9c8207b1aa1366fdd63cb67c8a0211801e613e022018757b4107323b800f2e0f208b0aa86a825ed6e9984",
+  "@oxlint/darwin-arm64@npm:1.43.0": "ba6bba5616b9b2564e1b509adc043e166f3da12a94175d8b648a3426066f7211b3813cd90e8b71ee93567a4acf4afbfd32c5bc77035be5dd16d2fa4faf287e8d",
+  "@oxlint/darwin-x64@npm:1.43.0": "2348aa792129eaad59ef794d62fce18c6ce01dde7dc22e0cfc8ea910f198a5edb9d43168b5c3181aedd283a40b93d7b6faf0bd08d5afb366e6801a4517332eba",
+  "@oxlint/linux-arm64-gnu@npm:1.43.0": "a31a114abb5131e4f41318aa26246e739b0526fad31d02fa201f63e7e4bedec7af92ba3d4dd43a64e26aeb4f19fb304b4650f4c3f1d833a2a5baa25036fde17b",
+  "@oxlint/linux-arm64-musl@npm:1.43.0": "fead0e6a967af05e91bb9115d3f6a68623b76cc2fa69dff9e3844119169b30c66bed24fbd70a8624544aafd6a7e2ee23d920ff572411b2914f1d2f4031b244be",
+  "@oxlint/linux-x64-gnu@npm:1.43.0": "9520d3e1b0fea105fbfe243bee2f30a464c0a1af1b7c93a9b2a7f7677de72c5714fa38fd66f79987d6a19f6efeaf611b709c280a90b0eb998e7384b9714a2958",
+  "@oxlint/linux-x64-musl@npm:1.43.0": "9edd0c27b9d1a2b2d19c26a1769232b92226b7f570c6366679fad833f4d15a9a6a1d9511dbd0b9ccb59e2e953a9af272119095f006d66e8129de54dfe498a348",
+  "@oxlint/win32-arm64@npm:1.43.0": "08a7e19ea87e3235890f8105bdcf8c002c219a5fd074d66f86fb90da5e29874a2b5bf9f9f77acc0ef13dce7d993d05a64e3ec9a70e3115e26f0c8f9f58019747",
+  "@oxlint/win32-x64@npm:1.43.0": "195a63253cc3d3f91a2d52bde35672b01d3f07e353b0307f9405c846027bea0c9de607a23b5025fb3806378d8399a217c7eb804d0980058b7e9a7d6c5efc10fb"
+}
diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index 469efd241de5..fcbe647131d1 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -1,36 +1,50 @@
 {
   lib,
-  stdenvNoCC,
+  stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
+  yarn-berry_4,
   nodejs,
   jq,
   makeWrapper,
+  pkg-config,
+  python3,
 }:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "eas-cli";
-  version = "16.32.0";
-
+let
+  version = "18.7.0";
   src = fetchFromGitHub {
     owner = "expo";
     repo = "eas-cli";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-FP3vZKiJeQmIh2zEMWJcgsJJfUI+YhB9IyQlfnbl7ys=";
+    rev = "v${version}";
+    hash = "sha256-Z+PtS88Rv9Vv6FA15KxSBWCmOtwmTqO1etgCV7WaTXo=";
   };
+  missingHashes = ./missing-hashes.json;
+in
+# cc is necessary because of building an npm package without a prebuilt binary
+#  for ARM. See comment in nativeBuildInputs below.
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eas-cli";
+  inherit src version missingHashes;
 
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock"; # Point to the root lockfile
-    hash = "sha256-IG13BEOH7BUi1HTcXebMQjXZJgIaWJ7hgX3GcmRB8hA=";
+  yarnOfflineCache = yarn-berry_4.fetchYarnBerryDeps {
+    inherit src missingHashes;
+    hash = "sha256-ZlbCHWEwVaYCfzowrm1qrM1MpLo5vNmEG5bWzWT/cTU=";
   };
 
   nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
+    yarn-berry_4
+    yarn-berry_4.yarnBerryConfigHook
     nodejs
     jq
     makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # The version of utf-8-validate -> node-gyp -> bufferutil that this package
+    #  uses not have pre-built binary for ARM. It appears that this should be
+    #  fixed by the version of utf-8-validate that this depends on, so there
+    #  may be some underlying transitive dependency causing this.
+    #  https://github.com/websockets/utf-8-validate/issues/106
+    pkg-config
+    python3
   ];
 
   postPatch = ''
