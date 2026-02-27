From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xclicker: move icon to spec-compliant location, modernize
Date: Fri, 27 Feb 2026 22:59:36 +0000
Message-ID: <495019.patch.54ba71e31ab8@nixpkgs.nixlore.dev>
In-Reply-To: <495019@nixpkgs.nixlore.dev>
References: <495019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495019/commits/54ba71e31ab8c5e3e3c93f8d84bad451a22271a6
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xclicker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xc/xclicker/package.nix b/pkgs/by-name/xc/xclicker/package.nix
index 85281bd0d8c9..6b27a7c5bb9d 100644
--- a/pkgs/by-name/xc/xclicker/package.nix
+++ b/pkgs/by-name/xc/xclicker/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "robiot";
     repo = "xclicker";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zVbOfqh21+/41N3FcAFajcZCrQ8iNqedZjgNQO0Zj04=";
   };
 
@@ -39,12 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     install -Dm755 ./src/xclicker $out/bin/xclicker
     install -Dm644 $src/assets/xclicker.desktop $out/share/applications/xclicker.desktop
-    install -Dm644 $src/assets/icon.png $out/share/pixmaps/xclicker.png
+    install -Dm644 $src/assets/icon.png $out/share/icons/hicolor/256x256/apps/xclicker.png
     runHook postInstall
   '';
 
   meta = {
-    changelog = "https://github.com/robiot/xclicker/releases/tag/${finalAttrs.src.rev}";
+    changelog = "https://github.com/robiot/xclicker/releases/tag/${finalAttrs.src.tag}";
     description = "Fast gui autoclicker for x11 linux desktops";
     homepage = "https://xclicker.xyz/";
     license = lib.licenses.gpl3Only;
