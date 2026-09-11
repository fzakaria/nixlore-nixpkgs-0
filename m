From: "Alp" <67732998+alpblkba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-clipboard: mark Darwin unsupported
Date: Fri, 11 Sep 2026 21:54:14 +0000
Message-ID: <562403.patch.9b97a45e79c8@nixpkgs.nixlore.dev>
In-Reply-To: <562403@nixpkgs.nixlore.dev>
References: <562403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562403/commits/9b97a45e79c8ad11ec79322a9b6a34cb06c6b982
X-GitHub-Login: alpblkba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayland is unsupported on Darwin, so wl-clipboard currently fails during evaluation through its Wayland dependency. Mark Darwin unsupported at the package level.

Assisted-by: ChatGPT (GPT-5.6 Sol)
---
 pkgs/by-name/wl/wl-clipboard/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wl-clipboard/package.nix b/pkgs/by-name/wl/wl-clipboard/package.nix
index e74a3dec4505..0b94aa45ce42 100644
--- a/pkgs/by-name/wl/wl-clipboard/package.nix
+++ b/pkgs/by-name/wl/wl-clipboard/package.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       dywedir
       kashw2
     ];
-    platforms = lib.platforms.unix;
+    platforms = wayland.meta.platforms;
+    badPlatforms = wayland.meta.badPlatforms;
   };
 })
