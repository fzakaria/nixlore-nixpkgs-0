From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/30] typescript_7: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:55 +0000
Message-ID: <591897.patch.c486d9c3c7ea@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/c486d9c3c7eadda92eb6bb33adb262e6e170e0f5
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ty/typescript_7/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typescript_7/package.nix b/pkgs/by-name/ty/typescript_7/package.nix
index 00bdbc982e6d..4b4f71a28f2c 100644
--- a/pkgs/by-name/ty/typescript_7/package.nix
+++ b/pkgs/by-name/ty/typescript_7/package.nix
@@ -91,7 +91,10 @@ buildGoModule (finalAttrs: {
 
       # Update vendorHash
       (nix-update-script {
-        extraArgs = [ "--version=skip" ];
+        extraArgs = [
+          "--version=skip"
+          "--no-src"
+        ];
       })
     ];
   };
