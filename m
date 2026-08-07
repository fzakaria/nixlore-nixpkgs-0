From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright: 1.61.1 -> 1.62.1
Date: Fri, 07 Aug 2026 05:12:01 +0000
Message-ID: <550089.patch.590d737e9e7c@nixpkgs.nixlore.dev>
In-Reply-To: <550089@nixpkgs.nixlore.dev>
References: <550089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550089/commits/590d737e9e7cfbc6ee5c569a7683eaa67456a761
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/microsoft/playwright/releases/tag/v1.62.1

Remove platform-specific browser revision overrides because nixpkgs packages only the top-level revisions.

Refresh the Darwin browser hashes and represent them with system keys so the updater handles every platform uniformly and fails if a replacement is missed.

Update the browser-download test for Playwright’s bundled registry export.

Assisted-by: Codex (GPT-5)
---
 pkgs/by-name/pl/playwright-mcp/package.nix    |  6 ++--
 .../python-modules/playwright/default.nix     |  4 +--
 .../web/playwright/browser-downloads-test.js  | 12 +++++++-
 pkgs/development/web/playwright/browsers.json | 28 ++++++-------------
 .../playwright/chromium-headless-shell.nix    | 10 +++++--
 pkgs/development/web/playwright/chromium.nix  | 10 +++++--
 pkgs/development/web/playwright/driver.nix    | 19 +++++--------
 pkgs/development/web/playwright/firefox.nix   | 10 +++++--
 pkgs/development/web/playwright/update.sh     |  6 +++-
 pkgs/development/web/playwright/webkit.nix    | 10 +++++--
 10 files changed, 64 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/pl/playwright-mcp/package.nix b/pkgs/by-name/pl/playwright-mcp/package.nix
index c30056f8b5bc..7d2772508e9f 100644
--- a/pkgs/by-name/pl/playwright-mcp/package.nix
+++ b/pkgs/by-name/pl/playwright-mcp/package.nix
@@ -9,16 +9,16 @@
 buildNpmPackage rec {
   pname = "playwright-mcp";
   # nixpkgs-update: no auto update
-  version = "0.0.76";
+  version = "0.0.78";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "playwright-mcp";
     tag = "v${version}";
-    hash = "sha256-0ED8MlH9ugFP+suBaKJ1WubfGq/agcMjys92RXql88s=";
+    hash = "sha256-k5dhHABKZqph3RzFcJjD+/RcMB+lZZ0UiS6eNGyAEtE=";
   };
 
-  npmDepsHash = "sha256-cH37gqlEhJQnhtCzlQEqIHweFufbjft22z1rHXLJ/u8=";
+  npmDepsHash = "sha256-Oe0jtvxKyQMQ6uSwBQoGisvv4n0lR6EcyElzh9GHZac=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index 5f1820342e0d..190aa583217b 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -31,14 +31,14 @@ in
 buildPythonPackage (finalAttrs: {
   pname = "playwright";
   # run ./pkgs/development/web/playwright/update.sh to update
-  version = "1.61.0";
+  version = "1.62.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "playwright-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6FIUFDa23q0Ge0G1ZmaYDitVYzZzOHatQtLRvZ18W0Q=";
+    hash = "sha256-E9silyNQtFEPShimuEbWXvg5fgf+vqaiDez+Ri0jDTw=";
   };
 
   patches = [
diff --git a/pkgs/development/web/playwright/browser-downloads-test.js b/pkgs/development/web/playwright/browser-downloads-test.js
index 9db75a07d66b..6b6d17993860 100644
--- a/pkgs/development/web/playwright/browser-downloads-test.js
+++ b/pkgs/development/web/playwright/browser-downloads-test.js
@@ -11,6 +11,9 @@ if (!playwrightCorePath || !expectedConfigPath) {
 
 const browserDownloads = JSON.parse(fs.readFileSync(expectedConfigPath, "utf8"));
 const browserNames = Object.keys(browserDownloads);
+const playwrightBrowsers = JSON.parse(
+  fs.readFileSync(`${playwrightCorePath}/browsers.json`, "utf8"),
+).browsers;
 
 const hostPlatformBySystem = {
   "x86_64-linux": "ubuntu24.04-x64",
@@ -21,7 +24,7 @@ const hostPlatformBySystem = {
 function getRegistryDownloadURLs(hostPlatform) {
   const script = `
     const path = require("path");
-    const { registry } = require(path.join(process.env.PLAYWRIGHT_CORE_PATH, "lib/server/registry/index.js"));
+    const { registry } = require(path.join(process.env.PLAYWRIGHT_CORE_PATH, "lib/coreBundle.js")).registry;
     const browserNames = JSON.parse(process.env.PLAYWRIGHT_BROWSER_NAMES);
     const downloadURLs = Object.fromEntries(
       browserNames.map((name) => [name, registry.findExecutable(name).downloadURLs]),
@@ -43,6 +46,13 @@ function getRegistryDownloadURLs(hostPlatform) {
 }
 
 const failures = [];
+
+for (const browser of playwrightBrowsers) {
+  if (Object.hasOwn(browser, "revisionOverrides")) {
+    failures.push(`${browser.name} has unsupported revisionOverrides`);
+  }
+}
+
 const systems = Object.keys(browserDownloads[browserNames[0]]);
 
 for (const system of systems) {
diff --git a/pkgs/development/web/playwright/browsers.json b/pkgs/development/web/playwright/browsers.json
index d5829cd22b36..6020af73b788 100644
--- a/pkgs/development/web/playwright/browsers.json
+++ b/pkgs/development/web/playwright/browsers.json
@@ -2,39 +2,27 @@
   "comment": "This file is kept up to date via update.sh",
   "browsers": {
     "chromium": {
-      "revision": "1228",
-      "browserVersion": "149.0.7827.55",
+      "revision": "1234",
+      "browserVersion": "151.0.7922.34",
       "title": "Chrome for Testing"
     },
     "chromium-headless-shell": {
-      "revision": "1228",
-      "browserVersion": "149.0.7827.55",
+      "revision": "1234",
+      "browserVersion": "151.0.7922.34",
       "title": "Chrome Headless Shell"
     },
     "firefox": {
-      "revision": "1532",
-      "browserVersion": "151.0",
+      "revision": "1538",
+      "browserVersion": "153.0",
       "title": "Firefox"
     },
     "webkit": {
-      "revision": "2311",
-      "revisionOverrides": {
-        "mac14": "2251",
-        "mac14-arm64": "2251",
-        "debian11-x64": "2105",
-        "debian11-arm64": "2105",
-        "ubuntu20.04-x64": "2092",
-        "ubuntu20.04-arm64": "2092"
-      },
+      "revision": "2336",
       "browserVersion": "26.5",
       "title": "WebKit"
     },
     "ffmpeg": {
-      "revision": "1011",
-      "revisionOverrides": {
-        "mac12": "1010",
-        "mac12-arm64": "1010"
-      }
+      "revision": "1011"
     }
   }
 }
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index e83de5fa56de..ee808412ea22 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -36,8 +36,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-wnN0SL8QqiFGZdevm06WOhR9o6q34+kHL5ay1mRYnxs=";
-          aarch64-linux = "sha256-d9Qr3q4GjtUp2ZVFSq+M2Ap++WKaEscRzEkk4JwXL/E=";
+          x86_64-linux = "sha256-2w0Ul3tpzrVkfGHIbQGwEsCRmVUUy3OAShGhuoH6Rmw=";
+          aarch64-linux = "sha256-DoZf+pKXW0Oj2e8vtGDDSViJ0SX8PkYE1Q0LJs53IWg=";
         }
         .${system} or throwSystem;
     };
@@ -70,7 +70,11 @@ let
 
   darwin = fetchzip {
     inherit (download) url stripRoot;
-    hash = "sha256-qWrMOreqTOFhmFBROlXIPXrM3wqNT7iJJwpelVFke6I=";
+    hash =
+      {
+        aarch64-darwin = "sha256-5VQESywHZKhqc7Fhq/jqNF+yXl90F3+i9nPzBHyJV8k=";
+      }
+      .${system} or throwSystem;
   };
 in
 {
diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
index 1eb744ffd82d..e58ea513f333 100644
--- a/pkgs/development/web/playwright/chromium.nix
+++ b/pkgs/development/web/playwright/chromium.nix
@@ -63,8 +63,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-/0OwT0Asm4A/rUkFruw1JYWbDInFJPuDX0CEdNjeMLo=";
-          aarch64-linux = "sha256-5vNF1/utXGctixYJj/0qvi6X0qklIG9XCcet94feQoA=";
+          x86_64-linux = "sha256-3/o8ZFVeL/YDuO+aax+qcm6xv77AX6Vl6meP+S05cTk=";
+          aarch64-linux = "sha256-53xm/L3QYH22AZ8K/5cKg1gLewKv7s3lTDmXlHw4KDg=";
         }
         .${system} or throwSystem;
     };
@@ -128,7 +128,11 @@ let
   };
   chromium-darwin = fetchzip {
     inherit (download) url stripRoot;
-    hash = "sha256-aJbvZQ1hY0FfDC+ZktfW2yNW3nwc0kh/P30+n/cmLf0=";
+    hash =
+      {
+        aarch64-darwin = "sha256-ugo4gRST53YA1uaLXfwnFhFdouShtUAGFnf2ZKbg5jI=";
+      }
+      .${system} or throwSystem;
   };
 in
 {
diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 5e67800463f0..9bb571405e4f 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -19,13 +19,13 @@ let
   throwSystem = throw "Unsupported system: ${system}";
   browsersJSON = (lib.importJSON ./browsers.json).browsers;
 
-  version = "1.61.1";
+  version = "1.62.1";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "playwright";
     rev = "v${version}";
-    hash = "sha256-FC3Sjh4LCTqftudcwt7KO3g3c2uyWv7PixhWqSZZR4Y=";
+    hash = "sha256-3gLXo9bd2qXCy8MYMbnYU6AXIWrqoitqMBPMF4g07nY=";
   };
 
   playwright = buildNpmPackage {
@@ -33,7 +33,7 @@ let
     inherit version src;
 
     sourceRoot = "${src.name}"; # update.sh depends on sourceRoot presence
-    npmDepsHash = "sha256-DTRhYHRaPlthyRcD2azEIKMPaRwROLuLOdUC27Rk5zM=";
+    npmDepsHash = "sha256-iebe0sP3VMdk1vBFDkwM1L4x2VrHPZF/NbjMeU5diWM=";
 
     nativeBuildInputs = [
       cacert
@@ -58,11 +58,9 @@ let
       mkdir -p "$out/lib/node_modules/playwright"
       cp -r packages/playwright/!(bundles|src|node_modules|.*) "$out/lib/node_modules/playwright"
 
-      # for not supported platforms (such as NixOS) playwright assumes that it runs on ubuntu-20.04
-      # that forces it to use overridden webkit revision
-      # let's remove that override to make it use latest revision provided in Nixpkgs
-      # https://github.com/microsoft/playwright/blob/baeb065e9ea84502f347129a0b896a85d2a8dada/packages/playwright-core/src/server/utils/hostPlatform.ts#L111
-      jq '(.browsers[] | select(.name == "webkit") | .revisionOverrides) |= del(."ubuntu20.04-x64", ."ubuntu20.04-arm64")' \
+      # Nixpkgs packages only the top-level browser revisions. Remove platform-specific
+      # overrides so Playwright selects the revisions available in the browser link farm.
+      jq 'del(.browsers[].revisionOverrides)' \
         packages/playwright-core/browsers.json > browser.json.tmp && mv browser.json.tmp packages/playwright-core/browsers.json
       mkdir -p "$out/lib/node_modules/playwright-core"
       cp -r packages/playwright-core/!(bundles|src|bin|.*) "$out/lib/node_modules/playwright-core"
@@ -190,10 +188,7 @@ let
           let
             value = browsersJSON.${name};
           in
-          lib.nameValuePair
-            # TODO check platform for revisionOverrides
-            "${lib.replaceStrings [ "-" ] [ "_" ] name}-${value.revision}"
-            components.${name}
+          lib.nameValuePair "${lib.replaceStrings [ "-" ] [ "_" ] name}-${value.revision}" components.${name}
         ) browsers
       )
     )
diff --git a/pkgs/development/web/playwright/firefox.nix b/pkgs/development/web/playwright/firefox.nix
index 91c70ebcf75b..cd0345e00928 100644
--- a/pkgs/development/web/playwright/firefox.nix
+++ b/pkgs/development/web/playwright/firefox.nix
@@ -19,8 +19,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-ol9Ai8BpstZdfd6v1NDq66BjLTr/5THya0Fk2z1toJg=";
-          aarch64-linux = "sha256-G0pcHmjRj5GKsDF7iHdQyGsJCiv4gqaFv2PwGa/t8bw=";
+          x86_64-linux = "sha256-GmjRWhlSv7by3PFtrKgo6EBmHigmp55HwG8iA/Ykq88=";
+          aarch64-linux = "sha256-7vxVe82NxebzoSSoSFg9qNxKOqlT7EOwCxQVavkDoMM=";
         }
         .${system} or throwSystem;
     };
@@ -40,7 +40,11 @@ let
   };
   firefox-darwin = fetchzip {
     inherit (download) url stripRoot;
-    hash = "sha256-Opwa5SbuAaXf2A+qrldHc6BkhRaOzzl0dy7R4vodG5w=";
+    hash =
+      {
+        aarch64-darwin = "sha256-E7/Kbvjg1dcWwSe/07hMR+W6NR0JHoAPxp1e+SncQYs=";
+      }
+      .${system} or throwSystem;
   };
 in
 {
diff --git a/pkgs/development/web/playwright/update.sh b/pkgs/development/web/playwright/update.sh
index 8043188eb16e..dbe8b6a60582 100755
--- a/pkgs/development/web/playwright/update.sh
+++ b/pkgs/development/web/playwright/update.sh
@@ -98,6 +98,10 @@ replace_sha() {
     local new_hash="$3"
 
     sed -i "s|$attr_name = \".\{44,52\}\"|$attr_name = \"$new_hash\"|" "$target_file"
+    if ! grep -Fq "$attr_name = \"$new_hash\"" "$target_file"; then
+        echo "replace_sha: failed to update $attr_name hash in $target_file" >&2
+        return 1
+    fi
 }
 
 prefetch_browser() {
@@ -155,7 +159,7 @@ curl -fsSL \
       .comment = "This file is kept up to date via update.sh"
       | .browsers |= (
         [.[]
-          | select(.installByDefault) | del(.installByDefault)]
+          | select(.installByDefault) | del(.installByDefault, .revisionOverrides)]
           | map({(.name): . | del(.name)})
           | add
       )
diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
index e3e191410ab1..2554ebf47329 100644
--- a/pkgs/development/web/playwright/webkit.nix
+++ b/pkgs/development/web/playwright/webkit.nix
@@ -129,8 +129,8 @@ let
       inherit (download) url stripRoot;
       hash =
         {
-          x86_64-linux = "sha256-GASDnneoxfZLUctJLnaUTPW4HDbKdSamJBxFDVpPUC0=";
-          aarch64-linux = "sha256-qtqMCyEZVQu44HGI73t50D1WcnuzxuxLY7MDzf4NDeA=";
+          x86_64-linux = "sha256-w/avBW8CAiGd9WzddVGLymLLG23OzY/Bm7Dhw9JVQOA=";
+          aarch64-linux = "sha256-KUVT67b11IljTNpzCcEy+O5CW5UuqyVi6QFdQ87lVLA=";
         }
         .${system} or throwSystem;
     };
@@ -202,7 +202,11 @@ let
   };
   webkit-darwin = fetchzip {
     inherit (download) url stripRoot;
-    hash = "sha256-glVkYnthOFBPp1gZXTue9WwjP+oCgQpq6j9Mlm/bjmg=";
+    hash =
+      {
+        aarch64-darwin = "sha256-ARcl9y1PD+rzxUipixxGvsII2ah8vsDozAUHI0dSgA8=";
+      }
+      .${system} or throwSystem;
   };
 in
 {
