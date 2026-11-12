From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/changedetection-io: use ghcr.io/browserless/chromium (v2)
Date: Thu, 12 Nov 2026 05:20:37 +0000
Message-ID: <587027.patch.3a1a9532be74@nixpkgs.nixlore.dev>
In-Reply-To: <587027@nixpkgs.nixlore.dev>
References: <587027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587027/commits/3a1a9532be74fdc8dfae9f5addcaeea9036003b0
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

playwrightSupport ran docker.io/browserless/chrome, the browserless 1
image, which has not been rebuilt since 2024-02-16, so the Chrome it
runs is about 2.75 years old. Browserless 2 is published as
ghcr.io/browserless/chromium.

Browserless 2 is a drop-in for the playwright fetcher. changedetection
connects with connect_over_cdp(PLAYWRIGHT_DRIVER_URL), and browserless 2
serves its Chromium CDP route at both `/` and `/chromium`, so the URL
keeps its root path. Its legacy shim (src/shim.ts) still maps v1 query
parameters onto the `launch` option: `stealth=1` becomes
`launch={"stealth":true}` and a `--flag=value` parameter becomes a
Chrome argument.

Drop `--disable-web-security` from the URL as a hardening choice: it
switches off the same-origin policy for every page the fetcher opens.
The flag still works in browserless 2 (the shim passes it to Chrome),
but changedetection does not need it, since its scripts run in the page
and it sets bypass_csp itself, and upstream's sample
PLAYWRIGHT_DRIVER_URL does not use it. Add `blockAds=true` to the URL,
because browserless 2 ignores DEFAULT_BLOCK_ADS and takes ad blocking
only per connection.

Update the container environment from the warnings browserless 2 logs at
startup: rename CONNECTION_TIMEOUT to TIMEOUT and
MAX_CONCURRENT_SESSIONS to CONCURRENT with the same values, and drop
PREBOOT_CHROME, CHROME_REFRESH_TIME, DEFAULT_BLOCK_ADS and
DEFAULT_STEALTH, which it ignores (stealth stays on through the URL).
Also drop SCREEN_WIDTH, SCREEN_HEIGHT and SCREEN_DEPTH: browserless 2
never reads them, starts its Xvfb at a fixed 1024x768x16 and gives
headless Chrome --screen-info={1920x1080}, and changedetection sets no
viewport of its own.

Based on #528320, which first proposed the image change.

Co-authored-by: vacy <vacy@users.noreply.github.com>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  8 ++++++++
 .../services/web-apps/changedetection-io.nix      | 15 ++++-----------
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d0d80e9e2ce3..786979732288 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -276,6 +276,14 @@
 - [`services.litellm`](#opt-services.litellm.enable) fails to start without a master key since `litellm` 1.104.0, which refuses to serve unauthenticated requests.
   Set `LITELLM_MASTER_KEY` through [](#opt-services.litellm.environmentFile).
 
+- [`services.changedetection-io.playwrightSupport`](#opt-services.changedetection-io.playwrightSupport) runs browserless 2 from `ghcr.io/browserless/chromium`.
+  It replaces the browserless 1 image `docker.io/browserless/chrome`, last updated in February 2024.
+  Browserless 2 doesn't pre-boot Chrome, so each fetch launches its own browser.
+  The container's `environment` sets `TIMEOUT` and `CONCURRENT` in place of `CONNECTION_TIMEOUT` and `MAX_CONCURRENT_SESSIONS`.
+  It drops `PREBOOT_CHROME`, `CHROME_REFRESH_TIME`, `DEFAULT_BLOCK_ADS`, `DEFAULT_STEALTH` and the `SCREEN_*` variables, since browserless 2 ignores them.
+  `PLAYWRIGHT_DRIVER_URL` requests stealth and ad blocking, and no longer passes `--disable-web-security`.
+  If you override `virtualisation.oci-containers.containers.changedetection-io-playwright.image` or its `environment`, check your overrides against the [browserless 2 migration guide](https://github.com/browserless/browserless/blob/main/MIGRATION-2.0.md#docker).
+
 - Artalk has been updated to 2.10.0. Its default configuration and data
   directory discovery changed; see the [upstream migration
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
index 6b6699935971..c556f71ce84d 100644
--- a/nixos/modules/services/web-apps/changedetection-io.nix
+++ b/nixos/modules/services/web-apps/changedetection-io.nix
@@ -150,7 +150,7 @@ in
             ++ lib.optional (cfg.baseURL != null) "BASE_URL=${cfg.baseURL}"
             ++ lib.optional cfg.behindProxy "USE_X_SETTINGS=1"
             ++ lib.optional cfg.webDriverSupport "WEBDRIVER_URL=http://127.0.0.1:${toString cfg.chromePort}/wd/hub"
-            ++ lib.optional cfg.playwrightSupport "PLAYWRIGHT_DRIVER_URL=ws://127.0.0.1:${toString cfg.chromePort}/?stealth=1&--disable-web-security=true";
+            ++ lib.optional cfg.playwrightSupport "PLAYWRIGHT_DRIVER_URL=ws://127.0.0.1:${toString cfg.chromePort}/?stealth=1&blockAds=true";
             EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
             ExecStart = ''
               ${cfg.package}/bin/changedetection.py \
@@ -202,18 +202,11 @@ in
 
         (mkIf cfg.playwrightSupport {
           changedetection-io-playwright = {
-            image = "docker.io/browserless/chrome";
+            image = "ghcr.io/browserless/chromium";
             environment = {
-              SCREEN_WIDTH = "1920";
-              SCREEN_HEIGHT = "1024";
-              SCREEN_DEPTH = "16";
               ENABLE_DEBUGGER = "false";
-              PREBOOT_CHROME = "true";
-              CONNECTION_TIMEOUT = "300000";
-              MAX_CONCURRENT_SESSIONS = "10";
-              CHROME_REFRESH_TIME = "600000";
-              DEFAULT_BLOCK_ADS = "true";
-              DEFAULT_STEALTH = "true";
+              TIMEOUT = "300000";
+              CONCURRENT = "10";
             };
             ports = [
               "127.0.0.1:${toString cfg.chromePort}:3000"
