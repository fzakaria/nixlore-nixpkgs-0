From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/85] openclaw: TEMP PATCH FOR ORIGIN FIX
Date: Sun, 24 May 2026 16:41:20 +0000
Message-ID: <523674.patch.eca0ac88d611@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/eca0ac88d61142de98e55da1265c933a6bc6dbeb
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openclaw/0001-show-request-origin.patch   | 25 +++++++++++++++++++
 pkgs/by-name/op/openclaw/package.nix          |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/op/openclaw/0001-show-request-origin.patch

diff --git a/pkgs/by-name/op/openclaw/0001-show-request-origin.patch b/pkgs/by-name/op/openclaw/0001-show-request-origin.patch
new file mode 100644
index 000000000000..6c57b06f6705
--- /dev/null
+++ b/pkgs/by-name/op/openclaw/0001-show-request-origin.patch
@@ -0,0 +1,25 @@
+From 2d8401b4529a4e9a4a90f64d0af49ac8445fc96e Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Sun, 26 Apr 2026 16:34:46 +0200
+Subject: [PATCH] show request origin
+
+---
+ src/gateway/server/ws-connection/message-handler.ts | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/gateway/server/ws-connection/message-handler.ts b/src/gateway/server/ws-connection/message-handler.ts
+index f3bf99bc8e..53155520a0 100644
+--- a/src/gateway/server/ws-connection/message-handler.ts
++++ b/src/gateway/server/ws-connection/message-handler.ts
+@@ -498,7 +498,7 @@ export function attachGatewayWsMessageHandler(params: {
+           });
+           if (!originCheck.ok) {
+             const errorMessage =
+-              "origin not allowed (open the Control UI from the gateway host or allow it in gateway.controlUi.allowedOrigins)";
++              "origin not allowed " + requestOrigin + " (open the Control UI from the gateway host or allow it in gateway.controlUi.allowedOrigins)";
+             markHandshakeFailure("origin-mismatch", {
+               origin: requestOrigin ?? "n/a",
+               host: requestHost ?? "n/a",
+-- 
+2.53.0
+
diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 7c174c584141..1099ce08eaa1 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -111,6 +111,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   patches = [
     ./skills-in-store.patch
+    ./0001-show-request-origin.patch
   ];
 
   meta = {
