From: "boinsoft" <me@b0in.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: make applications a folder (#592785)
Date: Wed, 25 Nov 2026 02:46:38 +0000
Message-ID: <592791.patch.cdd5eb06755e@nixpkgs.nixlore.dev>
In-Reply-To: <592791@nixpkgs.nixlore.dev>
References: <592791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592791/commits/cdd5eb06755ebdd5fe2045a5f6a10893a11f99bd
X-GitHub-Login: b0inbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord/linux.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index c7fa52ab5a85..ac3c1b5929b5 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -255,7 +255,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     ln -s $out/opt/${binaryName}/discord.png $out/share/icons/hicolor/256x256/apps/${pname}.png
 
-    ln -s "$desktopItem/share/applications" $out/share/
+    mkdir -p "$out/share/applications"
+    ln -s "$desktopItem/share/applications/${pname}.desktop" $out/share/applications/
 
     runHook postInstall
   '';
