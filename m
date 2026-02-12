From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applyPatches: fix operator precedence
Date: Thu, 12 Feb 2026 16:34:33 +0000
Message-ID: <489842.patch.d15b429f61b7@nixpkgs.nixlore.dev>
In-Reply-To: <489842@nixpkgs.nixlore.dev>
References: <489842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489842/commits/d15b429f61b7772130838729cc59b186337736ab
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 0bd379b5de31..c1cb2ece8f4c 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -1080,7 +1080,7 @@ rec {
 
         # Carry (and merge) information from the underlying `src` if present.
         # If there is not src.meta, this meta block will be blank regardless.
-        meta = lib.optionalAttrs (finalAttrs.src ? meta) removeAttrs finalAttrs.src.meta [ "position" ];
+        meta = lib.optionalAttrs (finalAttrs.src ? meta) (removeAttrs finalAttrs.src.meta [ "position" ]);
       };
   };
 
