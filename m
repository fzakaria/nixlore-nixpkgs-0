From: "xiongchenyu" <xiongchenyu6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rustdesk-api: init at 2.7
Date: Wed, 07 Oct 2026 04:44:53 +0000
Message-ID: <571177.patch.f897d52e891c@nixpkgs.nixlore.dev>
In-Reply-To: <571177@nixpkgs.nixlore.dev>
References: <571177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571177/commits/f897d52e891c36822c808ffd00d7ddd56ab272a9
X-GitHub-Login: xiongchenyu6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ru/rustdesk-api/frontend.nix     | 30 ++++++++++
 .../ru/rustdesk-api/normalize-locale.patch    | 38 +++++++++++++
 pkgs/by-name/ru/rustdesk-api/package.nix      | 56 +++++++++++++++++++
 3 files changed, 124 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustdesk-api/frontend.nix
 create mode 100644 pkgs/by-name/ru/rustdesk-api/normalize-locale.patch
 create mode 100644 pkgs/by-name/ru/rustdesk-api/package.nix

diff --git a/pkgs/by-name/ru/rustdesk-api/frontend.nix b/pkgs/by-name/ru/rustdesk-api/frontend.nix
new file mode 100644
index 000000000000..6aeb95014995
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-api/frontend.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage {
+  pname = "rustdesk-api-web";
+  version = "0-unstable-2025-08-31";
+  src = fetchFromGitHub {
+    owner = "lejianwen";
+    repo = "rustdesk-api-web";
+    rev = "3998c2a9213fcd047252776d0f0db33e6717026c";
+    hash = "sha256-qmt+u0elgZo04NhTUJeoEopEad0soPiQeosxZseHgos=";
+  };
+  npmDepsHash = "sha256-W9p8nf4ppBUsNFweh/aGC6ZU9Kwrwwmf2HYBe4PfgBU=";
+  patches = [ ./normalize-locale.patch ];
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp -r dist/. "$out/"
+    runHook postInstall
+  '';
+  meta = {
+    description = "Administration frontend for RustDesk API";
+    homepage = "https://github.com/lejianwen/rustdesk-api-web";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.xiongchenyu6 ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ru/rustdesk-api/normalize-locale.patch b/pkgs/by-name/ru/rustdesk-api/normalize-locale.patch
new file mode 100644
index 000000000000..fdccc36da6e5
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-api/normalize-locale.patch
@@ -0,0 +1,38 @@
+diff --git a/src/main.js b/src/main.js
+index 52764b2..47cb9c7 100644
+--- a/src/main.js
++++ b/src/main.js
+@@ -2,7 +2,7 @@ import { createApp } from 'vue'
+ import 'element-plus/dist/index.css'
+ import App from './App.vue'
+ import ElementPlus from 'element-plus'
+-import zhCn from 'element-plus/es/locale/lang/zh-cn'
++import en from 'element-plus/es/locale/lang/en'
+ import { router } from '@/router'
+ import 'normalize.css/normalize.css'
+ import { pinia } from '@/store'
+@@ -12,7 +12,7 @@ import '@/styles/style.scss'
+ import * as ElementIcons from '@element-plus/icons'
+ 
+ const app = createApp(App)
+-app.use(ElementPlus, { locale: zhCn })
++app.use(ElementPlus, { locale: en })
+ app.use(pinia)
+ app.use(router)
+ for (let icon in ElementIcons){
+diff --git a/src/store/app.js b/src/store/app.js
+index 46caaf3..ed284f0 100644
+--- a/src/store/app.js
++++ b/src/store/app.js
+@@ -18,7 +18,10 @@ const langs = {
+   'es': { name: 'Español', value: es, sideBarWidth: '280px' },
+   'zh-TW': { name: '中文繁体', value: zhTw, sideBarWidth: '210px' },
+ }
+-const defaultLang = localStorage.getItem('lang') || navigator.language || 'zh-CN'
++// Use a supported locale: region tags such as en-US otherwise show keys.
++const preferredLang = (localStorage.getItem('lang') || 'en').replace('_', '-')
++const baseLang = preferredLang.split('-')[0]
++const defaultLang = langs[preferredLang] ? preferredLang : (langs[baseLang] ? baseLang : 'en')
+ export const useAppStore = defineStore({
+   id: 'App',
+   state: () => ({
diff --git a/pkgs/by-name/ru/rustdesk-api/package.nix b/pkgs/by-name/ru/rustdesk-api/package.nix
new file mode 100644
index 000000000000..b71b880fa592
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-api/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  callPackage,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "rustdesk-api";
+  version = "2.7";
+
+  src = fetchFromGitHub {
+    owner = "lejianwen";
+    repo = "rustdesk-api";
+    tag = "v${version}";
+    hash = "sha256-DZRdwoSuDBGKFmCOSaZroSvbk9WxKz3KlplU7GUcDYc=";
+  };
+
+  frontend = callPackage ./frontend.nix { };
+
+  vendorHash = "sha256-/mPZSt54c+97DIQ/lPZ9YKknWd/iqovm3HxTxMfNokE=";
+  # Upstream does not check in go.sum. Resolve only the pinned go.mod versions
+  # inside the fixed-output dependency derivation before producing vendor/.
+  modBuildPhase = ''
+    runHook preBuild
+    go mod tidy
+    go mod vendor
+    runHook postBuild
+  '';
+  subPackages = [ "cmd" ];
+  checkPhase = ''
+    runHook preCheck
+    go test ./utils
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    mv "$out/bin/cmd" "$out/bin/rustdesk-api"
+    mkdir -p "$out/share/rustdesk-api/resources"
+    cp -r conf "$out/share/rustdesk-api/"
+    cp -r resources/{i18n,templates,public} "$out/share/rustdesk-api/resources/"
+    # Match upstream release builds, which replace the development version file.
+    echo '${version}' > "$out/share/rustdesk-api/resources/version"
+    # The optional prebuilt Flutter web clients are deliberately not installed.
+    cp -r "$frontend" "$out/share/rustdesk-api/resources/admin"
+  '';
+
+  meta = {
+    description = "RustDesk API server with address books, management UI and OIDC authentication";
+    homepage = "https://github.com/lejianwen/rustdesk-api";
+    changelog = "https://github.com/lejianwen/rustdesk-api/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "rustdesk-api";
+    maintainers = [ lib.maintainers.xiongchenyu6 ];
+    platforms = lib.platforms.linux;
+  };
+}
