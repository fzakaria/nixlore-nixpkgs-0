From: "dom1torii" <contact@domitori.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-launcher-unwrapped: fix icon transparency
Date: Thu, 15 Oct 2026 19:42:28 +0000
Message-ID: <574577.patch.7ff2ded37692@nixpkgs.nixlore.dev>
In-Reply-To: <574577@nixpkgs.nixlore.dev>
References: <574577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574577/commits/7ff2ded37692e2f1288fa0c2b1e2abebaafc5a2d
X-GitHub-Login: dom1torii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index 136359095f88..69e1d1171354 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -95,7 +95,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     for size in 16 24 32 48 64 128 256; do
       geometry="$size"x"$size"
       mkdir -p "$out/share/icons/hicolor/$geometry/apps"
-      magick package/windows.svg -resize "$geometry" \
+      magick -background none package/windows.svg -resize "$geometry" \
         "$out/share/icons/hicolor/$geometry/apps/pandora_launcher.png"
     done
   '';
