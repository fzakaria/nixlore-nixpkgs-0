From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stremio-linux-shell: use compound license
Date: Thu, 16 Apr 2026 22:13:32 +0000
Message-ID: <510722.patch.46ebee95a84c@nixpkgs.nixlore.dev>
In-Reply-To: <510722@nixpkgs.nixlore.dev>
References: <510722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510722/commits/46ebee95a84c01b2b1e60027ba3f4eee9f21f943
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stremio-linux-shell/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index 4280c61173ad..ab6f9dca182f 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -130,11 +130,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Modern media center that gives you the freedom to watch everything you want";
     homepage = "https://www.stremio.com/";
-    license = with lib.licenses; [
-      gpl3Only
-      # server.js is unfree
-      unfree
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Only
+        unfree # server.js
+      ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       obfuscatedCode # server.js
