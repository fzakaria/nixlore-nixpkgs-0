From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jitsi-meet: add lua dependencies for token authentication
Date: Fri, 30 Oct 2026 20:55:05 +0000
Message-ID: <581133.patch.0bfa2477afc5@nixpkgs.nixlore.dev>
In-Reply-To: <581133@nixpkgs.nixlore.dev>
References: <581133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581133/commits/0bfa2477afc5b73a9a99f6d5e8b1b938a93b9286
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mod_auth_token requires basexx and inspect (token/util) and luaossl
(luajwtjitsi: openssl.digest/hmac/pkey), which Prosody lacked, so it
failed to load the module and offered no SASL mechanisms.

Only added when secureDomain.authentication is "token".

Assisted-by: Claude:claude-sonnet-5-5
---
 nixos/modules/services/web-apps/jitsi-meet.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index a576c34bca26..0fbc11465ab1 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -236,7 +236,16 @@ in
       # required for muc_breakout_rooms
       package = lib.mkDefault (
         pkgs.prosody.override {
-          withExtraLuaPackages = p: with p; [ cjson ];
+          withExtraLuaPackages =
+            p:
+            with p;
+            [ cjson ]
+            # required by mod_auth_token (token/util, luajwtjitsi)
+            ++ optionals (cfg.secureDomain.authentication == "token") [
+              basexx
+              inspect
+              luaossl
+            ];
         }
       );
 
