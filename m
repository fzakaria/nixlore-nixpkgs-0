From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/77] playwright: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:42 +0000
Message-ID: <541166.patch.8669954c0891@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/8669954c0891dbff2d21ca588baec335d9840826
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/playwright/browser-downloads-test.js   | 1 -
 pkgs/development/web/playwright/chromium-headless-shell.nix | 6 +-----
 pkgs/development/web/playwright/chromium.nix                | 6 +-----
 pkgs/development/web/playwright/firefox.nix                 | 6 +-----
 pkgs/development/web/playwright/update.sh                   | 2 +-
 pkgs/development/web/playwright/webkit.nix                  | 6 +-----
 6 files changed, 5 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/web/playwright/browser-downloads-test.js b/pkgs/development/web/playwright/browser-downloads-test.js
index 5f4ec96259c0..9db75a07d66b 100644
--- a/pkgs/development/web/playwright/browser-downloads-test.js
+++ b/pkgs/development/web/playwright/browser-downloads-test.js
@@ -15,7 +15,6 @@ const browserNames = Object.keys(browserDownloads);
 const hostPlatformBySystem = {
   "x86_64-linux": "ubuntu24.04-x64",
   "aarch64-linux": "ubuntu24.04-arm64",
-  "x86_64-darwin": "mac15",
   "aarch64-darwin": "mac15-arm64",
 };
 
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 645d15fd5559..e83de5fa56de 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -70,11 +70,7 @@ let
 
   darwin = fetchzip {
     inherit (download) url stripRoot;
-    hash =
-      {
-        aarch64-darwin = "sha256-qWrMOreqTOFhmFBROlXIPXrM3wqNT7iJJwpelVFke6I=";
-      }
-      .${system} or throwSystem;
+    hash = "sha256-qWrMOreqTOFhmFBROlXIPXrM3wqNT7iJJwpelVFke6I=";
   };
 in
 {
diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
index 4d92563b30a1..1eb744ffd82d 100644
--- a/pkgs/development/web/playwright/chromium.nix
+++ b/pkgs/development/web/playwright/chromium.nix
@@ -128,11 +128,7 @@ let
   };
   chromium-darwin = fetchzip {
     inherit (download) url stripRoot;
-    hash =
-      {
-        aarch64-darwin = "sha256-aJbvZQ1hY0FfDC+ZktfW2yNW3nwc0kh/P30+n/cmLf0=";
-      }
-      .${system} or throwSystem;
+    hash = "sha256-aJbvZQ1hY0FfDC+ZktfW2yNW3nwc0kh/P30+n/cmLf0=";
   };
 in
 {
diff --git a/pkgs/development/web/playwright/firefox.nix b/pkgs/development/web/playwright/firefox.nix
index e757f9af593d..91c70ebcf75b 100644
--- a/pkgs/development/web/playwright/firefox.nix
+++ b/pkgs/development/web/playwright/firefox.nix
@@ -40,11 +40,7 @@ let
   };
   firefox-darwin = fetchzip {
     inherit (download) url stripRoot;
-    hash =
-      {
-        aarch64-darwin = "sha256-Opwa5SbuAaXf2A+qrldHc6BkhRaOzzl0dy7R4vodG5w=";
-      }
-      .${system} or throwSystem;
+    hash = "sha256-Opwa5SbuAaXf2A+qrldHc6BkhRaOzzl0dy7R4vodG5w=";
   };
 in
 {
diff --git a/pkgs/development/web/playwright/update.sh b/pkgs/development/web/playwright/update.sh
index 21d8b85cbc85..8043188eb16e 100755
--- a/pkgs/development/web/playwright/update.sh
+++ b/pkgs/development/web/playwright/update.sh
@@ -17,7 +17,7 @@ playwright_driver_file="$root/driver.nix"
 playwright_raw_repo_url="https://raw.githubusercontent.com/microsoft/playwright"
 playwright_mcp_package_file="$root/../../../by-name/pl/playwright-mcp/package.nix"
 browser_names=(chromium chromium-headless-shell firefox webkit ffmpeg)
-browser_systems=(x86_64-linux aarch64-linux x86_64-darwin aarch64-darwin)
+browser_systems=(x86_64-linux aarch64-linux aarch64-darwin)
 
 github_api_get() {
     curl "${github_api_curl_args[@]}" -fsSL "$1"
diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
index da2028c325b1..e3e191410ab1 100644
--- a/pkgs/development/web/playwright/webkit.nix
+++ b/pkgs/development/web/playwright/webkit.nix
@@ -202,11 +202,7 @@ let
   };
   webkit-darwin = fetchzip {
     inherit (download) url stripRoot;
-    hash =
-      {
-        aarch64-darwin = "sha256-glVkYnthOFBPp1gZXTue9WwjP+oCgQpq6j9Mlm/bjmg=";
-      }
-      .${system} or throwSystem;
+    hash = "sha256-glVkYnthOFBPp1gZXTue9WwjP+oCgQpq6j9Mlm/bjmg=";
   };
 in
 {
