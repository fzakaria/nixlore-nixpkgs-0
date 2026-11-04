From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/step-ca: set home via environment option
Date: Wed, 04 Nov 2026 16:37:37 +0000
Message-ID: <583229.patch.51ac654b98b6@nixpkgs.nixlore.dev>
In-Reply-To: <583229@nixpkgs.nixlore.dev>
References: <583229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583229/commits/51ac654b98b685877d8b4170ea7a3bba6066867f
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes overriding HOME possible in a system configuration without affecting any other environment variables.
---
 nixos/modules/services/security/step-ca.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index 1fb880d067cd..90e75218ec52 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -102,12 +102,12 @@ in
         unitConfig = {
           ConditionFileNotEmpty = ""; # override upstream
         };
+        environment.HOME = "%S/step-ca";
         serviceConfig = {
           Type = "notify";
           User = "step-ca";
           Group = "step-ca";
           UMask = "0077";
-          Environment = "HOME=%S/step-ca";
           WorkingDirectory = ""; # override upstream
           ReadWritePaths = ""; # override upstream
 
