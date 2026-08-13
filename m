From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rimsort: use valveSDK instead of overriding a license
Date: Thu, 13 Aug 2026 15:09:55 +0000
Message-ID: <552323.patch.59c241741439@nixpkgs.nixlore.dev>
In-Reply-To: <552323@nixpkgs.nixlore.dev>
References: <552323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552323/commits/59c241741439d9b6ff127f970963d82c3e1b6537
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimsort/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index 3c2a7d6b4b51..392520ea3a19 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -184,12 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [
       gpl3Only
       # For libsteam_api.so
-      (
-        unfreeRedistributable
-        // {
-          url = "https://partner.steamgames.com/documentation/sdk_access_agreement";
-        }
-      )
+      valveSDK
     ];
     maintainers = with lib.maintainers; [ weirdrock ];
     mainProgram = "rimsort";
