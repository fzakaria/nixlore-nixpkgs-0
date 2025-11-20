From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 12.2.1 -> 12.3.0
Date: Thu, 20 Nov 2025 10:25:51 +0000
Message-ID: <463434.patch.9a38ed328028@nixpkgs.nixlore.dev>
In-Reply-To: <463434@nixpkgs.nixlore.dev>
References: <463434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463434/commits/9a38ed32802855e362700b3e158ae8a6cee882e4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v12.3.0
---
 pkgs/servers/monitoring/grafana/default.nix         |  8 ++++----
 pkgs/servers/monitoring/grafana/missing-hashes.json | 10 ++++++++++
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index eac1cb5e7ec6..3d6754de85f3 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -19,7 +19,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana";
-  version = "12.2.1";
+  version = "12.3.0";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fOlf+NTV1DIotC0JyG+PCMe8uPr+mfe/CLQP7dmRtkg=";
+    hash = "sha256-5DfPxsP8Lo8y8S44S/OkxOxWFL0JfAxPF7ZmT8FRPbw=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -46,12 +46,12 @@ buildGoModule (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-aXWi2hriPHm1Gsmd6Zg8eTR//KuI6SrvJAYhTeRZTug=";
+    hash = "sha256-CAEhdKsFMUuIs8DsJ9xSr2FRdBp4fPUWyvjC6FuiyG8=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-TvKG/fUBure2wiZDVFD7dHGVDBl8gqWRkv2YBYNcIDQ=";
+  vendorHash = "sha256-qoku03G6lQlwTzm/UpnrEpPqIxJmPZAy8VJ/KfYXhHM=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
diff --git a/pkgs/servers/monitoring/grafana/missing-hashes.json b/pkgs/servers/monitoring/grafana/missing-hashes.json
index 94fc50d2806b..ceb8d4def8c4 100644
--- a/pkgs/servers/monitoring/grafana/missing-hashes.json
+++ b/pkgs/servers/monitoring/grafana/missing-hashes.json
@@ -77,14 +77,24 @@
   "@rollup/rollup-win32-arm64-msvc@npm:4.46.1": "eb0203af6adb0b38bb6ffa9cbe64dc95acf92908498df0254df15d8d1f16857da44a584729a8f7a9f2e608d6ec8e2716132186bc27349752b1c049fcfb95ee63",
   "@rollup/rollup-win32-ia32-msvc@npm:4.46.1": "37956d2acf2044b1ce45826407571155bdd3cd1f81f8dccf0e476021e4ec05aa0f940b2e81267a76d0d538a766d022958f67eaa12ec807b26bed0591130778f2",
   "@rollup/rollup-win32-x64-msvc@npm:4.46.1": "2560ef23f34fd4cb86fbe61366e339509b3c94b1e823484cb601e5913d81667de3cd10b6dafa84bc56b1376861f84b5b518a9158beaff13df72bf67291519f88",
+  "@swc/core-darwin-arm64@npm:1.13.19": "ba054dfa0f13fecff958c9e59320fa8bc111096ae3c5be20bf41e4ef196429e2a9dd504dff4a6945f812972c7f75ecb04b8b20f4dde40c302f2ce580b6cacc93",
   "@swc/core-darwin-arm64@npm:1.13.3": "02e4c06e113dbf57a560c04bdfb0d9abc9eefbf6277a19f8f78fb42be710defd41bfd784f427a94dd23b371ce5c604a8cfae92509fef213c9de427ab3e64b25d",
+  "@swc/core-darwin-x64@npm:1.13.19": "bd2b180dac41aa829eba5caf0d00b77ac3508fcd809b393b52791a692354f943ab94edcb0a1fd6f5fd4348d3dd23791b00ea230c6b3deb1ddf7ca556d58c46bd",
   "@swc/core-darwin-x64@npm:1.13.3": "39ed8633b500b8a32fd507c0a57ecbaed1d4840d75a1dcee9d8cafe36b378029299d9f5552404230800c186b7b972dd476401d7c216cb16f2d87c5f95ff8c58e",
+  "@swc/core-linux-arm-gnueabihf@npm:1.13.19": "19f814bfd3f976d846a59d9ee95f7fe3ee609a97cd9256f2627839f51b0347cd0b2862f1a83e85988f6686945d494bcdc162d54c3d06ca3528070b4132dc6119",
   "@swc/core-linux-arm-gnueabihf@npm:1.13.3": "d3889724b5b787db220a65424b5e5e4b2a587f658582905d5a296e8931f30bd42202c356d05d650cfb649984884b05e1513412edaf4ce97c7a055547e3d26fd0",
+  "@swc/core-linux-arm64-gnu@npm:1.13.19": "a20a4d7be23aacad36f084d8a0767aa0701c7602f1b35783239b09fd7ef5b213c3bd6a13a274e9f9b9bc8cf5912775084d5fd7c4b5988cebfab9f3a765ded145",
   "@swc/core-linux-arm64-gnu@npm:1.13.3": "9ab7ed4e31d4dba8df4b25109248c0225c33573a0046ef7380449fe348a9404dcf4115320e649ba5b5476a38a12dbc52dfe534f7dd7ad92dc5995e9aa9513dba",
+  "@swc/core-linux-arm64-musl@npm:1.13.19": "58f422659f11499fea51ad3409419b33ca6c0656f54340f3a5abece5bc2bb2d538a171520b8ed69c1a4c22d1be2fb8eb708482db930986664e8aa9cdb20b5366",
   "@swc/core-linux-arm64-musl@npm:1.13.3": "39ce1201862d2368ed7a89a9f1960bcbf56da875c353da720894bccc75110d71ab2cb7f99a252518f96e678c5dd42ed2e1a588bf343e175f41a532785c03ffaf",
+  "@swc/core-linux-x64-gnu@npm:1.13.19": "deb5bceb9a047e10902b67d2fc2308ff19c7f4d617b1853f83ffec13922ba2664b5a7a6e03e36290049767fb0aafa83ea923ccc3e092d93ccf44679177a5650f",
   "@swc/core-linux-x64-gnu@npm:1.13.3": "9e7edee322efd9b35a62d8507300adacbbcd53630a26e935cee8ede5ecf8710fac1ae60ce490cd2d6297d27196d8202a9281b6193da223689804ef9afab451c0",
+  "@swc/core-linux-x64-musl@npm:1.13.19": "b7f33ad8852a0539d9e11763d5fe2923edd8b5e20c59df57d20451b3677f421d69f5ca72690858aa5e77d8ab16fff0b289824d7964b0c11f48782f9c28c57951",
   "@swc/core-linux-x64-musl@npm:1.13.3": "89f256a8a7da0317cf0b504846cf6d077695b7f86f3cb85e727deedcc82f00fbd42c36e5ec6ff9ead3a2ab1fda748b4d3fd59d93420b6abd3629e902f5a34828",
+  "@swc/core-win32-arm64-msvc@npm:1.13.19": "1c864413659c6a75cf36273568173b2beb8e1e7f6536d7b1e67391b39e9f656b1d1b4f6b53e46cb7e12d1b4db9e51bd6c8ee35c5ff51ac931919d3fc425c6e67",
   "@swc/core-win32-arm64-msvc@npm:1.13.3": "18929504fef4c53a191512a9bdb5384fe2ef701f4cf43927aaaadd8fab199cf5c970f8ca48b9533e8190c4a88fc514147beb17768cf5232055b6ba075457ae09",
+  "@swc/core-win32-ia32-msvc@npm:1.13.19": "6d0d6ae6bd04a41aa03b660cfb400c6b0205bc570a5282694768f1036c90d79b8b69f9569ceb4d5e5a196ad36d5a925f9811dc8e34db7ded6f4261952296f3e8",
   "@swc/core-win32-ia32-msvc@npm:1.13.3": "0b7d5fc610de99bd24e0bd5430569e5b71dc0e2660a6e17aaffc7671ed0474a5a18096ea23acb83aadaa287fef5ff4c245a544c5ba38cb498ac4d843f7ca2256",
+  "@swc/core-win32-x64-msvc@npm:1.13.19": "c75303c9b9e4bc8bd6f9bb93fd9cf911a1072be1b20fd59919e0e6732716d7455af9fb4a3620ac1b88fbd88ec3ba0d1c5ce6be00739984a17abf6699e4420170",
   "@swc/core-win32-x64-msvc@npm:1.13.3": "632eac6a4997f4299e710f8be1a1d6df862a852beaa3b30dc1dce9ba5acd128d6e93af6ce64f8b39e4c37318b254f4f10d27ad5df1cf5bb493de39d7f205d1b7"
 }
