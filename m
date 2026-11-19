From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: set meta.mainProgram on Linux
Date: Thu, 19 Nov 2026 14:59:59 +0000
Message-ID: <590488.patch.f18f81d5ca2e@nixpkgs.nixlore.dev>
In-Reply-To: <590488@nixpkgs.nixlore.dev>
References: <590488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590488/commits/f18f81d5ca2e819821cf97ce63adc0fde4603d10
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex, GPT-6
---
 pkgs/by-name/qq/qq/package.nix | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index 014b5c33b299..525bb18ce1f0 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -68,19 +68,24 @@ let
     updateScript = ./update.sh;
   };
 
-  meta = finalAttrs: {
-    homepage = "https://im.qq.com/index/";
-    description = "Messaging app";
-    platforms = lib.attrNames finalAttrs.passthru.sources;
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [
-      bot-wxt1221
-      fee1-dead
-      prince213
-      ryan4yin
-    ];
-  };
+  meta =
+    finalAttrs:
+    {
+      homepage = "https://im.qq.com/index/";
+      description = "Messaging app";
+      platforms = lib.attrNames finalAttrs.passthru.sources;
+      license = lib.licenses.unfree;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      maintainers = with lib.maintainers; [
+        bot-wxt1221
+        fee1-dead
+        prince213
+        ryan4yin
+      ];
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      mainProgram = "qq";
+    };
 
   args' = args // {
     pname = "qq";
