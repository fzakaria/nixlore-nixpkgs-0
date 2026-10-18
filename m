From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacious: fix plugin translations
Date: Sun, 18 Oct 2026 07:33:40 +0000
Message-ID: <575513.patch.3b623d5b8ff0@nixpkgs.nixlore.dev>
In-Reply-To: <575513@nixpkgs.nixlore.dev>
References: <575513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575513/commits/3b623d5b8ff01bae931ef96bbaff22fbabc43340
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacious-bare/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
index 5d7a2a6d7d77..d4ba675ae09a 100644
--- a/pkgs/by-name/au/audacious-bare/package.nix
+++ b/pkgs/by-name/au/audacious-bare/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   postInstall = lib.optionalString withPlugins ''
     ln -s ${audacious-plugins}/lib/audacious $out/lib
-    ln -s ${audacious-plugins}/share/audacious/Skins $out/share/audacious/
+    lndir -silent ${audacious-plugins}/share $out/share
   '';
 
   meta = {
