From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trezor-suite: fix desktop entry substitution
Date: Mon, 30 Nov 2026 22:46:04 +0000
Message-ID: <595830.patch.d3a9ec640e5e@nixpkgs.nixlore.dev>
In-Reply-To: <595830@nixpkgs.nixlore.dev>
References: <595830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595830/commits/d3a9ec640e5e063fcfcb8f92d2ed8f03a88461f7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode:deepseek-v4.1-flash
(cherry picked from commit cf87d9f06a6aea26221c1f5b5511d5b416a542b6)
---
 pkgs/by-name/tr/trezor-suite/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trezor-suite/package.nix b/pkgs/by-name/tr/trezor-suite/package.nix
index ed19af823fe2..c47730caf26a 100644
--- a/pkgs/by-name/tr/trezor-suite/package.nix
+++ b/pkgs/by-name/tr/trezor-suite/package.nix
@@ -45,7 +45,7 @@ appimageTools.wrapType2 (finalAttrs: {
     install -m 444 -D ${finalAttrs.contents}/trezor-suite.desktop $out/share/applications/trezor-suite.desktop
     install -m 444 -D ${finalAttrs.contents}/resources/images/desktop/512x512.png $out/share/icons/hicolor/512x512/apps/trezor-suite.png
     substituteInPlace $out/share/applications/trezor-suite.desktop \
-      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=trezor-suite'
+      --replace-fail 'Exec=AppRun %U' 'Exec=trezor-suite %U'
 
     # symlink system binaries instead bundled ones
     mkdir -p $out/share/trezor-suite/resources/bin/{bridge,tor}
