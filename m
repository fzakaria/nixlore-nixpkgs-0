From: "atinba" <atin4@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tutanota-desktop: copy icons to `share/icons` dir
Date: Mon, 26 Jan 2026 08:57:59 +0000
Message-ID: <483911.patch.1d8fdb830026@nixpkgs.nixlore.dev>
In-Reply-To: <483911@nixpkgs.nixlore.dev>
References: <483911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483911/commits/1d8fdb8300261ebbd01fe8608c23837d302a5225
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index 3cf3af9a0052..91d470a706da 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -26,6 +26,7 @@ appimageTools.wrapType2 rec {
     ''
       install -Dm 444 ${appimageContents}/tutanota-desktop.desktop -t $out/share/applications
       install -Dm 444 ${appimageContents}/tutanota-desktop.png -t $out/share/pixmaps
+      cp -r ${appimageContents}/usr/share/icons/. $out/share/icons
 
       substituteInPlace $out/share/applications/tutanota-desktop.desktop \
         --replace 'Exec=AppRun' 'Exec=${pname}'
