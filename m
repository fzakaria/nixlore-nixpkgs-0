From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmd-server: set meta.platforms = lib.platforms.linux;
Date: Sat, 16 May 2026 06:49:36 +0000
Message-ID: <520732.patch.6fda6980d92c@nixpkgs.nixlore.dev>
In-Reply-To: <520732@nixpkgs.nixlore.dev>
References: <520732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520732/commits/6fda6980d92c9ed3854ebd559584c498ecc765c4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is server software that probably will never be run on MacOS. The
build currently fails on Darwin, so just prevents hydra from building
it.

Link: https://hydra.nixos.org/build/327046852
Link: https://github.com/NixOS/nixpkgs/issues/516381

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fm/fmd-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
index e5fad6c9ac32..41d685cb5f10 100644
--- a/pkgs/by-name/fm/fmd-server/package.nix
+++ b/pkgs/by-name/fm/fmd-server/package.nix
@@ -89,6 +89,7 @@ buildGoModule (
       ];
       teams = [ lib.teams.ngi ];
       mainProgram = "fmd-server";
+      platforms = lib.platforms.linux;
     };
   }
 )
