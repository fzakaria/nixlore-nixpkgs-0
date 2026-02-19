From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.auto-entities: 1.16.1 -> 2.0.0, switch to fork
Date: Thu, 19 Feb 2026 20:26:49 +0000
Message-ID: <492234.patch.6f08f570d32f@nixpkgs.nixlore.dev>
In-Reply-To: <492234@nixpkgs.nixlore.dev>
References: <492234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492234/commits/6f08f570d32f89fea2e7a1dfb2b107e7ab26a133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../auto-entities/package.nix                 | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
index 6c79dffa15f6..6a818050dec1 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
@@ -6,30 +6,33 @@
 
 buildNpmPackage rec {
   pname = "auto-entities";
-  version = "1.16.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
-    owner = "thomasloven";
+    owner = "Lint-Free-Technology";
     repo = "lovelace-auto-entities";
     tag = "v${version}";
-    hash = "sha256-yMqf4LA/fBTIrrYwacUTb2fL758ZB1k471vdsHAiOj8=";
+    hash = "sha256-W6D9z4D00wIVmrUo9KFlttK2k013kHbWXKwbyh9bsLY=";
   };
 
-  npmDepsHash = "sha256-XLhTLK08zW1BFj/PI8/61FWzoyvWi5X5sEkGlF1IuZU=";
+  npmDepsHash = "sha256-H9Mt5lBZAZwkGfPSRlbgPaqHETWxI7Wge7zEPLcdvgE=";
 
   installPhase = ''
     runHook preInstall
 
-    install -D auto-entities.js $out/auto-entities.js
+    install -D dist/auto-entities.js $out/auto-entities.js
 
     runHook postInstall
   '';
 
   meta = {
     description = "Automatically populate the entities-list of lovelace cards";
-    homepage = "https://github.com/thomasloven/lovelace-auto-entities";
-    changelog = "https://github.com/thomasloven/lovelace-auto-entities/releases/tag/v${version}";
+    homepage = "https://github.com/Lint-Free-Technology/lovelace-auto-entities";
+    changelog = "https://github.com/Lint-Free-Technology/lovelace-auto-entities/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kranzes ];
+    maintainers = with lib.maintainers; [
+      kranzes
+      SuperSandro2000
+    ];
   };
 }
