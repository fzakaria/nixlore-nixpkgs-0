From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] deadlock-mod-manager: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:34 +0000
Message-ID: <591897.patch.7f4251aa0032@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/7f4251aa003282b6ecabccd97ba58a9a15bc9d9a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/de/deadlock-mod-manager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index 1411d8e1682f..c2f7ad425f6f 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -319,7 +319,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           --subpackage cargo-tauri-cef \
           "$attr"
 
-        nix-update --version=skip "$attr-cef"
+        nix-update --version=skip --no-src "$attr-cef"
       '';
     });
   };
