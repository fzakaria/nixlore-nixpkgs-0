From: "Vollate" <uint44t@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gui-for-singbox: 1.26.1 -> 1.27.0
Date: Tue, 15 Sep 2026 15:07:01 +0000
Message-ID: <563605.patch.4b7c1a65c358@nixpkgs.nixlore.dev>
In-Reply-To: <563605@nixpkgs.nixlore.dev>
References: <563605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563605/commits/4b7c1a65c3588bb8247801a35b3740c1e428125a
X-GitHub-Login: vollate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../frontend-runtime-path.patch               | 27 +++++++------------
 pkgs/by-name/gu/gui-for-singbox/package.nix   | 12 ++++-----
 .../xdg-path-and-restart-patch.patch          |  9 +++----
 3 files changed, 18 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/gu/gui-for-singbox/frontend-runtime-path.patch b/pkgs/by-name/gu/gui-for-singbox/frontend-runtime-path.patch
index 04416a5f482a..1b6c8b4ba85e 100644
--- a/pkgs/by-name/gu/gui-for-singbox/frontend-runtime-path.patch
+++ b/pkgs/by-name/gu/gui-for-singbox/frontend-runtime-path.patch
@@ -1,7 +1,6 @@
-diff -ruN a/src/constant/kernel.ts b/src/constant/kernel.ts
 --- a/src/constant/kernel.ts
 +++ b/src/constant/kernel.ts
-@@ -300,9 +300,9 @@
+@@ -324,9 +324,9 @@
        'run',
        '--disable-color',
        '-c',
@@ -13,21 +12,20 @@ diff -ruN a/src/constant/kernel.ts b/src/constant/kernel.ts
      ],
    }
  }
-diff -ruN a/src/stores/env.ts b/src/stores/env.ts
 --- a/src/stores/env.ts
 +++ b/src/stores/env.ts
-@@ -15,6 +15,7 @@
+@@ -14,6 +14,7 @@
      appName: '',
      appVersion: '',
      basePath: '',
 +    configPath: '',
      appPath: '',
-     os: '' as OS,
+     os: '' as App.OS,
      arch: '',
-diff -ruN a/src/stores/kernelApi.ts b/src/stores/kernelApi.ts
 --- a/src/stores/kernelApi.ts
 +++ b/src/stores/kernelApi.ts
-@@ -271,19 +271,24 @@
+@@ -273,8 +273,12 @@
+ 
    const runCoreProcess = async (isAlpha: boolean) => {
      let stopped = false
 +    const coreWorkingDirectory =
@@ -40,10 +38,7 @@ diff -ruN a/src/stores/kernelApi.ts b/src/stores/kernelApi.ts
        getKernelRuntimeArgs(isAlpha),
        undefined,
        async (end) => {
-         stopped = true
-         const logs = await ReadFile(CoreLogFilePath, { Range: '-4096' }).catch((err) => String(err))
-         logs.split('\n').forEach((line) => line && logsStore.recordKernelLog(line))
-         end && logsStore.recordKernelLog(end)
+@@ -285,8 +289,9 @@
          onCoreStopped()
        },
        {
@@ -54,7 +49,6 @@ diff -ruN a/src/stores/kernelApi.ts b/src/stores/kernelApi.ts
          Env: getKernelRuntimeEnv(isAlpha),
        },
      )
-diff -ruN a/src/types/app.d.ts b/src/types/app.d.ts
 --- a/src/types/app.d.ts
 +++ b/src/types/app.d.ts
 @@ -17,6 +17,7 @@
@@ -65,10 +59,9 @@ diff -ruN a/src/types/app.d.ts b/src/types/app.d.ts
      appPath: string
      os: OS
      arch: string
-diff -ruN a/src/views/PluginsView/index.vue b/src/views/PluginsView/index.vue
 --- a/src/views/PluginsView/index.vue
 +++ b/src/views/PluginsView/index.vue
-@@ -37,7 +37,7 @@
+@@ -34,7 +34,7 @@
      label: 'common.openFile',
      handler: async (id: string) => {
        const plugin = pluginsStore.getPluginById(id)
@@ -77,10 +70,9 @@ diff -ruN a/src/views/PluginsView/index.vue b/src/views/PluginsView/index.vue
      },
    },
  ]
-diff -ruN a/src/views/RulesetsView/index.vue b/src/views/RulesetsView/index.vue
 --- a/src/views/RulesetsView/index.vue
 +++ b/src/views/RulesetsView/index.vue
-@@ -27,7 +27,7 @@
+@@ -33,7 +33,7 @@
      label: 'common.openFile',
      handler: async (id: string) => {
        const ruleset = rulesetsStore.getRulesetById(id)
@@ -89,10 +81,9 @@ diff -ruN a/src/views/RulesetsView/index.vue b/src/views/RulesetsView/index.vue
      },
    },
    {
-diff -ruN a/src/utils/helper.ts b/src/utils/helper.ts
 --- a/src/utils/helper.ts
 +++ b/src/utils/helper.ts
-@@ -822,9 +822,21 @@
+@@ -416,9 +416,21 @@
  export const processMagicVariables = (str: string) => {
    const { env } = useEnvStore()
    let result = str
diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
index b51696b81345..44f19629b094 100644
--- a/pkgs/by-name/gu/gui-for-singbox/package.nix
+++ b/pkgs/by-name/gu/gui-for-singbox/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGo126Module,
+  buildGo127Module,
   fetchFromGitHub,
   autoPatchelfHook,
   copyDesktopItems,
@@ -20,13 +20,13 @@
 
 let
   pname = "gui-for-singbox";
-  version = "1.26.1";
+  version = "1.27.0";
 
   src = fetchFromGitHub {
     owner = "GUI-for-Cores";
     repo = "GUI.for.SingBox";
     tag = "v${version}";
-    hash = "sha256-MXcn9s+FAuOnPpiDBO8fnqzE74wg6noZRxQtpIXr1Sw=";
+    hash = "sha256-yxswEVjNjU5U9EJXSq5HYc+1DbPv73C+RsoYaMhJkvg=";
   };
 
   metaCommon = {
@@ -58,7 +58,7 @@ let
         ;
       pnpm = pnpm_10;
       fetcherVersion = 3;
-      hash = "sha256-NB5Tn9cTCUctRiEMnjphs30P04v6V0eo52k2MUsvd1U=";
+      hash = "sha256-Hkv5Ia5SxEhZYE66+9DbcxibCfON5rxi0bdMcy7Gqik=";
     };
 
     buildPhase = ''
@@ -84,12 +84,12 @@ let
   });
 in
 
-buildGo126Module {
+buildGo127Module {
   inherit pname version src;
 
   patches = [ ./xdg-path-and-restart-patch.patch ];
 
-  vendorHash = "sha256-cApwC//nM+5yJwrTDbjb/0+hcs9Bd10MM7L/lPxq8Og=";
+  vendorHash = "sha256-Znzr31mKfeY5S3XMyy0OHSMXJA64K0onizWKG7P4FrY=";
 
   nativeBuildInputs = [
     autoPatchelfHook
diff --git a/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch b/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
index dc1bfe5bfa32..c5d5ecc682cf 100644
--- a/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
+++ b/pkgs/by-name/gu/gui-for-singbox/xdg-path-and-restart-patch.patch
@@ -1,7 +1,6 @@
-diff -ruN a/bridge/bridge.go b/bridge/bridge.go
 --- a/bridge/bridge.go
 +++ b/bridge/bridge.go
-@@ -51,6 +51,7 @@
+@@ -50,6 +50,7 @@
  
  	Env.BasePath = filepath.ToSlash(filepath.Dir(exePath))
  	Env.AppName = filepath.Base(exePath)
@@ -29,7 +28,6 @@ diff -ruN a/bridge/bridge.go b/bridge/bridge.go
  		OS:           Env.OS,
  		ARCH:         Env.ARCH,
  		IsPrivileged: Env.IsPrivileged,
-diff -ruN a/bridge/types.go b/bridge/types.go
 --- a/bridge/types.go
 +++ b/bridge/types.go
 @@ -21,6 +21,7 @@
@@ -40,10 +38,10 @@ diff -ruN a/bridge/types.go b/bridge/types.go
  	OS           string `json:"os"`
  	ARCH         string `json:"arch"`
  	IsPrivileged bool   `json:"isPrivileged"`
-diff -ruN a/bridge/utils.go b/bridge/utils.go
 --- a/bridge/utils.go
 +++ b/bridge/utils.go
-@@ -23,7 +23,29 @@
+@@ -21,7 +21,29 @@
+ 
  var requestTransportCache sync.Map
  
 +func GetConfigPath() string {
@@ -72,4 +70,3 @@ diff -ruN a/bridge/utils.go b/bridge/utils.go
  	if !filepath.IsAbs(path) {
  		path = filepath.Join(Env.BasePath, path)
  	}
- 	return filepath.ToSlash(filepath.Clean(path))
