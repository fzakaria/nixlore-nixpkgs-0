From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/85] openclaw: remove show-request-origin patch
Date: Sun, 24 May 2026 16:41:31 +0000
Message-ID: <523674.patch.feba2c96e76b@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/feba2c96e76b2a378f8f1f8a37a133d89a9fbd7f
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openclaw/0001-show-request-origin.patch   | 25 -------------------
 pkgs/by-name/op/openclaw/package.nix          |  1 -
 2 files changed, 26 deletions(-)
 delete mode 100644 pkgs/by-name/op/openclaw/0001-show-request-origin.patch

diff --git a/pkgs/by-name/op/openclaw/0001-show-request-origin.patch b/pkgs/by-name/op/openclaw/0001-show-request-origin.patch
deleted file mode 100644
index 6c57b06f6705..000000000000
--- a/pkgs/by-name/op/openclaw/0001-show-request-origin.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 2d8401b4529a4e9a4a90f64d0af49ac8445fc96e Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
-Date: Sun, 26 Apr 2026 16:34:46 +0200
-Subject: [PATCH] show request origin
-
----
- src/gateway/server/ws-connection/message-handler.ts | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/gateway/server/ws-connection/message-handler.ts b/src/gateway/server/ws-connection/message-handler.ts
-index f3bf99bc8e..53155520a0 100644
---- a/src/gateway/server/ws-connection/message-handler.ts
-+++ b/src/gateway/server/ws-connection/message-handler.ts
-@@ -498,7 +498,7 @@ export function attachGatewayWsMessageHandler(params: {
-           });
-           if (!originCheck.ok) {
-             const errorMessage =
--              "origin not allowed (open the Control UI from the gateway host or allow it in gateway.controlUi.allowedOrigins)";
-+              "origin not allowed " + requestOrigin + " (open the Control UI from the gateway host or allow it in gateway.controlUi.allowedOrigins)";
-             markHandshakeFailure("origin-mismatch", {
-               origin: requestOrigin ?? "n/a",
-               host: requestHost ?? "n/a",
--- 
-2.53.0
-
diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index cd03eb7c7f17..f5ada9445676 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -112,7 +112,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   patches = [
     ./skills-in-store.patch
-    ./0001-show-request-origin.patch
   ];
 
   meta = {
