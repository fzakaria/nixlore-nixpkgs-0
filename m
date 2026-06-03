From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: Update Playwright driver URL and image source
Date: Wed, 03 Jun 2026 22:19:34 +0000
Message-ID: <527758.patch.20d69f23aa0d@nixpkgs.nixlore.dev>
In-Reply-To: <527758@nixpkgs.nixlore.dev>
References: <527758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527758/commits/20d69f23aa0d71f9412721c59652e41365c2a0ed
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1st change - Docker Image:
The old image states its deprecated and to be replaced in favor of chromium
source: https://hub.docker.com/r/browserless/chrome
NOTE: This is the old v1 of Browserless. We would recommend using version 2 instead.

2nd change - playwright URL:
To me it looks like --disable-web-security is not a valid option anymore. Well at least I get better results removing that option.
---
 nixos/modules/services/web-apps/changedetection-io.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
index bb0c554e99a4..574594e24bd3 100644
--- a/nixos/modules/services/web-apps/changedetection-io.nix
+++ b/nixos/modules/services/web-apps/changedetection-io.nix
@@ -150,7 +150,7 @@ in
             ++ lib.optional (cfg.baseURL != null) "BASE_URL=${cfg.baseURL}"
             ++ lib.optional cfg.behindProxy "USE_X_SETTINGS=1"
             ++ lib.optional cfg.webDriverSupport "WEBDRIVER_URL=http://127.0.0.1:${toString cfg.chromePort}/wd/hub"
-            ++ lib.optional cfg.playwrightSupport "PLAYWRIGHT_DRIVER_URL=ws://127.0.0.1:${toString cfg.chromePort}/?stealth=1&--disable-web-security=true";
+            ++ lib.optional cfg.playwrightSupport "PLAYWRIGHT_DRIVER_URL=ws://127.0.0.1:${toString cfg.chromePort}/?stealth=1";
             EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
             ExecStart = ''
               ${cfg.package}/bin/changedetection.py \
@@ -202,7 +202,7 @@ in
 
         (mkIf cfg.playwrightSupport {
           changedetection-io-playwright = {
-            image = "browserless/chrome";
+            image = "ghcr.io/browserless/chromium";
             environment = {
               SCREEN_WIDTH = "1920";
               SCREEN_HEIGHT = "1024";
