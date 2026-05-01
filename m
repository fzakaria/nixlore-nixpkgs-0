From: "albertonoys" <albertonoys@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticktick: fix desktop icon path
Date: Fri, 01 May 2026 14:23:16 +0000
Message-ID: <515492.patch.81694e29b628@nixpkgs.nixlore.dev>
In-Reply-To: <515492@nixpkgs.nixlore.dev>
References: <515492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515492/commits/81694e29b62881ffee061150692513a7ec17eecb
X-GitHub-Login: albertonoys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticktick/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
index d35f12d58fcc..19f07e3e35e7 100644
--- a/pkgs/by-name/ti/ticktick/package.nix
+++ b/pkgs/by-name/ti/ticktick/package.nix
@@ -72,7 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -sf "$out/opt/ticktick/ticktick" "$out/bin/ticktick"
 
     substituteInPlace "$out/share/applications/ticktick.desktop" \
-      --replace "Exec=/opt/TickTick/ticktick" "Exec=$out/bin/ticktick"
+      --replace-fail "Exec=/opt/TickTick/ticktick" "Exec=$out/bin/ticktick" \
+      --replace-fail "Icon=ticktick" "Icon=$out/share/icons/hicolor/256x256/apps/ticktick.png"
 
     runHook postInstall
   '';
