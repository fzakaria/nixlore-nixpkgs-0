From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotiflac: fix desktop icon
Date: Fri, 29 May 2026 20:25:17 +0000
Message-ID: <525697.patch.489041ceea08@nixpkgs.nixlore.dev>
In-Reply-To: <525697@nixpkgs.nixlore.dev>
References: <525697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525697/commits/489041ceea08b2bf2981fccd641597a7c7302c68
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a33e477fba769b94c410dea6390eeeb69728084d)
---
 pkgs/by-name/sp/spotiflac/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
index ccaca6e06fcc..01c5c871325b 100644
--- a/pkgs/by-name/sp/spotiflac/package.nix
+++ b/pkgs/by-name/sp/spotiflac/package.nix
@@ -83,6 +83,8 @@ buildGoModule (finalAttrs: {
       --set XDG_DATA_DIRS ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name} \
       --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
 
+    install -D frontend/src/assets/icons/spotiflac.svg $out/share/icons/hicolor/scalable/apps/SpotiFLAC.svg
+
     runHook postInstall;
   '';
 
