From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/30] tiny-rdm: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:54 +0000
Message-ID: <591897.patch.17b4dcf68842@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/17b4dcf688429ff0f102570b7bc0f7c13467c94f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ti/tiny-rdm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tiny-rdm/package.nix b/pkgs/by-name/ti/tiny-rdm/package.nix
index acfac3947220..e0e40079bf18 100644
--- a/pkgs/by-name/ti/tiny-rdm/package.nix
+++ b/pkgs/by-name/ti/tiny-rdm/package.nix
@@ -100,7 +100,7 @@ buildGoModule (finalAttrs: {
         exit 0
       fi
       update-source-version tiny-rdm "$latestVersion" --source-key=npmDeps --ignore-same-version
-      nix-update tiny-rdm --version skip
+      nix-update tiny-rdm --version skip --no-src
     '';
   };
 
