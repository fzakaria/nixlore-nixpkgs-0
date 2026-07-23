From: "pimkoter" <pim@koter>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/immich: fix custom mediaLocation setup and runtime secret permissions
Date: Thu, 23 Jul 2026 20:04:39 +0000
Message-ID: <545003.patch.a2030ec731ab@nixpkgs.nixlore.dev>
In-Reply-To: <545003@nixpkgs.nixlore.dev>
References: <545003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545003/commits/a2030ec731ab8e2581ff76489c795424b1f44a10
X-GitHub-Login: pimkoter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index ac510651d5a5..2eb941f64f6c 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -42,7 +42,7 @@ let
     RestrictNamespaces = true;
     RestrictRealtime = true;
     RestrictSUIDSGID = true;
-    UMask = "0027"; # Relaxed slightly from 0077 to allow group read access
+    UMask = "0027";
   };
 
   inherit (lib)
