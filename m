From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/30] shogihome: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:51 +0000
Message-ID: <591897.patch.9c71edaf0865@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/9c71edaf0865c4dcff7b30c330802819fdbe592a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sh/shogihome/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index 499e3c484cea..7a7cebfd6634 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -161,10 +161,11 @@ buildNpmPackage (finalAttrs: {
           update-source-version '${finalAttrs.pname}' "$version"
         '';
       }))
-      # Update src.hash and npmDepsHash
+      # Update npmDepsHash
       (nix-update-script {
         extraArgs = [
           "--version=skip"
+          "--no-src"
         ];
       })
     ];
