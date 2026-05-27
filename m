From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotiflac: fix desktop icon
Date: Wed, 27 May 2026 19:35:36 +0000
Message-ID: <524976.patch.a33e477fba76@nixpkgs.nixlore.dev>
In-Reply-To: <524976@nixpkgs.nixlore.dev>
References: <524976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524976/commits/a33e477fba769b94c410dea6390eeeb69728084d
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
