From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] me3: use effective install permissions
Date: Mon, 09 Mar 2026 04:07:23 +0000
Message-ID: <498117.patch.a5019cfe3318@nixpkgs.nixlore.dev>
In-Reply-To: <498117@nixpkgs.nixlore.dev>
References: <498117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498117/commits/a5019cfe33187bfab2ab8ea281fb4c3ab650cdec
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/me3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/me3/package.nix b/pkgs/by-name/me/me3/package.nix
index 33a49c668ff4..5cb05222d9bc 100644
--- a/pkgs/by-name/me/me3/package.nix
+++ b/pkgs/by-name/me/me3/package.nix
@@ -46,11 +46,11 @@ let
     cargoTestFlags = final.cargoBuildFlags;
 
     postInstall = ''
-      install -Dm644 distribution/linux/me3-launch.desktop \
+      install -Dm444 distribution/linux/me3-launch.desktop \
         $out/share/applications/me3-launch.desktop
-      install -Dm644 distribution/linux/me3.xml \
+      install -Dm444 distribution/linux/me3.xml \
         $out/share/mime/packages/me3.xml
-      install -Dm644 distribution/assets/me3.png \
+      install -Dm444 distribution/assets/me3.png \
         $out/share/icons/hicolor/128x128/apps/me3.png
     '';
   });
