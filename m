From: "Yolo-TM" <yolo.tm@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] googleearth-pro: use substituteInPlace for desktop entry
Date: Tue, 10 Nov 2026 14:31:22 +0000
Message-ID: <586151.patch.466497c9955f@nixpkgs.nixlore.dev>
In-Reply-To: <586151@nixpkgs.nixlore.dev>
References: <586151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586151/commits/466497c9955f27b51d6c864481717012c0a06eb3
X-GitHub-Login: Yolo-TM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/googleearth-pro/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/googleearth-pro/package.nix b/pkgs/by-name/go/googleearth-pro/package.nix
index c5bae8c9bc32..b18925c2922f 100644
--- a/pkgs/by-name/go/googleearth-pro/package.nix
+++ b/pkgs/by-name/go/googleearth-pro/package.nix
@@ -109,8 +109,9 @@ stdenv.mkDerivation rec {
     # Add desktop config file and icons
     mkdir -p $out/share/{applications,icons/hicolor/{16x16,22x22,24x24,32x32,48x48,64x64,128x128,256x256}/apps,pixmaps}
     ln -s $out/opt/google/earth/pro/google-earth-pro.desktop $out/share/applications/google-earth-pro.desktop
-    sed -i -e "s|Exec=.*|Exec=$out/bin/googleearth-pro|g" -e "/^MultipleArgs=/d" $out/opt/google/earth/pro/google-earth-pro.desktop
     substituteInPlace $out/opt/google/earth/pro/google-earth-pro.desktop \
+      --replace-fail "Exec=/opt/google/earth/pro/google-earth-pro %f" "Exec=$out/bin/googleearth-pro" \
+      --replace-fail "MultipleArgs=false"$'\n' "" \
       --replace-fail "Name=Google Earth" "Name=Google Earth Pro" \
       --replace-fail "Categories=Application;Network" "Categories=Education;Geography;" \
       --replace-fail "Comment=Explore, search and discover the planet" \
