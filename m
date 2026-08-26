From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] claude-code: fetch zstd-compressed distribution
Date: Wed, 26 Aug 2026 08:35:37 +0000
Message-ID: <556673.patch.a96171f71f0a@nixpkgs.nixlore.dev>
In-Reply-To: <556673@nixpkgs.nixlore.dev>
References: <556673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556673/commits/a96171f71f0a0fa0af0f1d7f80641d817d7dc7c0
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/cl/claude-code/manifest.json     | 71 -----------------
 pkgs/by-name/cl/claude-code/manifest.zst.json | 79 +++++++++++++++++++
 pkgs/by-name/cl/claude-code/package.nix       | 12 +--
 pkgs/by-name/cl/claude-code/update.sh         |  2 +-
 4 files changed, 87 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/cl/claude-code/manifest.json
 create mode 100644 pkgs/by-name/cl/claude-code/manifest.zst.json

diff --git a/pkgs/by-name/cl/claude-code/manifest.json b/pkgs/by-name/cl/claude-code/manifest.json
deleted file mode 100644
index 1a4dca608de1..000000000000
--- a/pkgs/by-name/cl/claude-code/manifest.json
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  "version": "2.1.245",
-  "commit": "28b7e8c41235a9e2fcb24248e60c4cc2d29c853a",
-  "buildDate": "2026-08-25T04:08:50Z",
-  "platforms": {
-    "darwin-arm64": {
-      "binary": "claude",
-      "checksum": "9f7c2260251765a18d0b35198669dacc1912f6e8129a3b01f6b58d93365ff1f1",
-      "size": 376109392
-    },
-    "darwin-x64": {
-      "binary": "claude",
-      "checksum": "de044bb543e826352f31587a74356e1b2dae94dc1b9c960a362d9f07df96c2a7",
-      "size": 385137136
-    },
-    "linux-arm64": {
-      "binary": "claude",
-      "checksum": "d0da299303d710a7cc5cdece9629958f5128ce1a727e15463c651ed5cf385c7f",
-      "size": 389077224
-    },
-    "linux-x64": {
-      "binary": "claude",
-      "checksum": "16ad2b94deaf7b29abed966d981c9991a47af0420f5be8ed4a3f83bea9f678bc",
-      "size": 391948592
-    },
-    "linux-arm64-musl": {
-      "binary": "claude",
-      "checksum": "8707fbe629fdd9876d9c356baa833a697dac76cd9a7157088f667199b8492851",
-      "size": 382222104
-    },
-    "linux-x64-musl": {
-      "binary": "claude",
-      "checksum": "d25564bc5d84ec988a762cfe25fe51cb706b96eaec614f704ddbf653ab08ba00",
-      "size": 386060256
-    },
-    "win32-x64": {
-      "binary": "claude.exe",
-      "checksum": "d1649bf5261792fee7e1a1b63fdd2197082adec36ce9701aa0c1723bdcd2348a",
-      "size": 384213664
-    },
-    "win32-arm64": {
-      "binary": "claude.exe",
-      "checksum": "9cff8169be24a8b3e59e89e58d9e3d37f3c17ca1b3a149e60666fe53c789d80a",
-      "size": 372111520
-    }
-  },
-  "sdkCompat": {
-    "testedWrapperVersions": [
-      "0.3.208",
-      "0.3.209",
-      "0.3.210",
-      "0.3.211",
-      "0.3.212",
-      "0.3.214",
-      "0.3.215",
-      "0.3.216",
-      "0.3.217",
-      "0.3.218",
-      "0.3.219",
-      "0.3.220",
-      "0.3.221",
-      "0.3.222",
-      "0.3.223",
-      "0.3.224",
-      "0.3.225",
-      "0.3.226",
-      "0.3.227"
-    ],
-    "harnessSchema": 1
-  }
-}
diff --git a/pkgs/by-name/cl/claude-code/manifest.zst.json b/pkgs/by-name/cl/claude-code/manifest.zst.json
new file mode 100644
index 000000000000..a3163ccfadf1
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code/manifest.zst.json
@@ -0,0 +1,79 @@
+{
+  "version": "2.1.245",
+  "commit": "28b7e8c41235a9e2fcb24248e60c4cc2d29c853a",
+  "buildDate": "2026-08-25T04:10:59Z",
+  "platforms": {
+    "darwin-arm64": {
+      "binary": "claude.zst",
+      "checksum": "2fcaad2a263142d718bef1802f096d0a6485678d24af373a2aba990375f330d9",
+      "size": 76482671,
+      "bundle": {
+        "checksum": "bc9a9b736151e143c43067e4b8a52a7d09ebe51da28c0531eb11545dfe816d45",
+        "size": 76483812
+      }
+    },
+    "darwin-x64": {
+      "binary": "claude.zst",
+      "checksum": "0cf787c9abba73569f1b20df7709703b48319c8b816f29cbdef6919670a7d8f0",
+      "size": 80306963,
+      "bundle": {
+        "checksum": "d8ca0b4b84bcdc355c778ed14e353949b3688d8140f4eeae1029b13db4a4a188",
+        "size": 80311603
+      }
+    },
+    "linux-arm64": {
+      "binary": "claude.zst",
+      "checksum": "01f6f7535d0d90322f60305ef748ecef8767eb662c31e5357b87481b8df5599c",
+      "size": 83546630
+    },
+    "linux-x64": {
+      "binary": "claude.zst",
+      "checksum": "11fa8433b06d700f1555ebbac1f1b7b25cb48cd202bac1147be766340dca14dd",
+      "size": 85457200
+    },
+    "linux-arm64-musl": {
+      "binary": "claude.zst",
+      "checksum": "533cc6a65a87f5fe458345fa6c31ff3197a3a5bb960cc4765667306049bab7e3",
+      "size": 83134954
+    },
+    "linux-x64-musl": {
+      "binary": "claude.zst",
+      "checksum": "fe584dde417877d995638ccd181c145dc352ac3d1625b7fda331849d2104179e",
+      "size": 84426135
+    },
+    "win32-x64": {
+      "binary": "claude.exe.zst",
+      "checksum": "752236e50aebdd764d869c8b5632b1aab87cce67a09baa473d663f78a2ffdffe",
+      "size": 87024225
+    },
+    "win32-arm64": {
+      "binary": "claude.exe.zst",
+      "checksum": "e81e7e1219fbef1695e5f1d1cee8fb603df10f6357c6ed1fa5fc22ea3e011405",
+      "size": 83140027
+    }
+  },
+  "sdkCompat": {
+    "testedWrapperVersions": [
+      "0.3.208",
+      "0.3.209",
+      "0.3.210",
+      "0.3.211",
+      "0.3.212",
+      "0.3.214",
+      "0.3.215",
+      "0.3.216",
+      "0.3.217",
+      "0.3.218",
+      "0.3.219",
+      "0.3.220",
+      "0.3.221",
+      "0.3.222",
+      "0.3.223",
+      "0.3.224",
+      "0.3.225",
+      "0.3.226",
+      "0.3.227"
+    ],
+    "harnessSchema": 1
+  }
+}
diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 29f758124ead..8b7534558b70 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -6,7 +6,6 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  installShellFiles,
   makeBinaryWrapper,
   autoPatchelfHook,
   alsa-lib,
@@ -14,9 +13,10 @@
   ripgrep,
   bubblewrap,
   socat,
+  zstd,
   versionCheckHook,
   writableTmpDirAsHomeHook,
-  manifest ? lib.importJSON ./manifest.json,
+  manifest ? lib.importJSON ./manifest.zst.json,
 }:
 let
   stdenv = stdenvNoCC;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   inherit (manifest) version;
 
   src = fetchurl {
-    url = "${baseUrl}/${finalAttrs.version}/${platformKey}/claude";
+    url = "${baseUrl}/${finalAttrs.version}/${platformKey}/${platformManifestEntry.binary}";
     sha256 = platformManifestEntry.checksum;
   };
 
@@ -40,8 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
   dontStrip = true;
 
   nativeBuildInputs = [
-    installShellFiles
     makeBinaryWrapper
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isElf [ autoPatchelfHook ];
 
@@ -50,7 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    installBin $src
+    mkdir -p $out/bin
+    unzstd -q $src -o $out/bin/claude
+    chmod 755 $out/bin/claude
 
     wrapProgram $out/bin/claude \
       --set DISABLE_AUTOUPDATER 1 \
diff --git a/pkgs/by-name/cl/claude-code/update.sh b/pkgs/by-name/cl/claude-code/update.sh
index fd0e340365a5..c1db1af89aff 100755
--- a/pkgs/by-name/cl/claude-code/update.sh
+++ b/pkgs/by-name/cl/claude-code/update.sh
@@ -9,4 +9,4 @@ BASE_URL="https://downloads.claude.ai/claude-code-releases"
 
 VERSION="${1:-$(curl -fsSL "$BASE_URL/latest")}"
 
-curl -fsSL "$BASE_URL/$VERSION/manifest.json" --output manifest.json
+curl -fsSL "$BASE_URL/$VERSION/manifest.zst.json" --output manifest.zst.json
