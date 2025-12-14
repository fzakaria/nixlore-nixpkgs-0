From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/oauth2-proxy: remove *secretFile requirement
Date: Sun, 14 Dec 2025 16:24:30 +0000
Message-ID: <470783.patch.0f7f3caa32a7@nixpkgs.nixlore.dev>
In-Reply-To: <470783@nixpkgs.nixlore.dev>
References: <470783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470783/commits/0f7f3caa32a780eb25c265904b9d020e834bab08
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/oauth2-proxy.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
index f33c572c484a..a691bd03a77c 100644
--- a/nixos/modules/services/security/oauth2-proxy.nix
+++ b/nixos/modules/services/security/oauth2-proxy.nix
@@ -616,14 +616,6 @@ in
         assertion = cfg.clientID != null || cfg.keyFile != null;
         message = "Either services.oauth2-proxy.clientID or services.oauth2-proxy.keyFile must be specified.";
       }
-      {
-        assertion = cfg.clientSecretFile != null || cfg.keyFile != null;
-        message = "Either services.oauth2-proxy.clientSecretFile or services.oauth2-proxy.keyFile must be specified.";
-      }
-      {
-        assertion = cfg.cookie.secretFile != null || cfg.keyFile != null;
-        message = "Either services.oauth2-proxy.cookie.secretFile or services.oauth2-proxy.keyFile must be specified.";
-      }
     ];
 
     users.users.oauth2-proxy = {
