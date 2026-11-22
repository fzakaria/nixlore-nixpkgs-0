From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/30] moonfire-nvr: use --subpackage in updateScript
Date: Sun, 22 Nov 2026 23:05:41 +0000
Message-ID: <591897.patch.1561052d6063@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/1561052d606353e50dbb395ee800ede8e01788d4
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mo/moonfire-nvr/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonfire-nvr/package.nix b/pkgs/by-name/mo/moonfire-nvr/package.nix
index 5e1b7dd921d6..3f21cf178ddc 100644
--- a/pkgs/by-name/mo/moonfire-nvr/package.nix
+++ b/pkgs/by-name/mo/moonfire-nvr/package.nix
@@ -62,8 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       text = ''
         set -euo pipefail
 
-        nix-update moonfire-nvr
-        nix-update moonfire-nvr.ui --version=skip
+        nix-update moonfire-nvr --subpackage ui
       '';
     });
   };
