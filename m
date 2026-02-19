From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upscayl: move icon to spec-compliant location
Date: Thu, 19 Feb 2026 02:41:35 +0000
Message-ID: <491955.patch.ebde4402e942@nixpkgs.nixlore.dev>
In-Reply-To: <491955@nixpkgs.nixlore.dev>
References: <491955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491955/commits/ebde4402e942974248eab7c2732ae0314a0478c9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upscayl/linux.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/up/upscayl/linux.nix b/pkgs/by-name/up/upscayl/linux.nix
index 0eba61244f05..1833aa9b7f9b 100644
--- a/pkgs/by-name/up/upscayl/linux.nix
+++ b/pkgs/by-name/up/upscayl/linux.nix
@@ -31,10 +31,8 @@ appimageTools.wrapType2 {
   ];
 
   extraInstallCommands = ''
-    mkdir -p $out/share/{applications,pixmaps}
-
-    cp ${appimageContents}/upscayl.desktop $out/share/applications/upscayl.desktop
-    cp ${appimageContents}/upscayl.png $out/share/pixmaps/upscayl.png
+    install -D ${appimageContents}/upscayl.desktop -t $out/share/applications
+    install -D ${appimageContents}/upscayl.png -t $out/share/icons/hicolor/512x512/apps
 
     substituteInPlace $out/share/applications/upscayl.desktop \
       --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=upscayl'
