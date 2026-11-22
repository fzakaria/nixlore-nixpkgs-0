From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] podman-desktop: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:45 +0000
Message-ID: <591897.patch.6ca9b2058e6a@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/6ca9b2058e6a9f0efa5f12f9012bdc34e7bcb40e
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/po/podman-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 5a98ec408c26..3d93b10d66d9 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -60,7 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     }))
     (nix-update-script {
       # Changing the pnpm version requires updating `pnpmDeps.hash`.
-      extraArgs = [ "--version=skip" ];
+      extraArgs = [
+        "--version=skip"
+        "--no-src"
+      ];
     })
   ];
 
