From: "Eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup!: apply suggestions from review
Date: Fri, 09 Jan 2026 13:31:02 +0000
Message-ID: <478413.patch.9c1e913c7fcb@nixpkgs.nixlore.dev>
In-Reply-To: <478413@nixpkgs.nixlore.dev>
References: <478413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478413/commits/9c1e913c7fcbe9a116dc79364db104a9c9924d90
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Co-authored-by: Hythera <87016780+Hythera@users.noreply.github.com>
---
 pkgs/by-name/de/deckboard/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/deckboard/package.nix b/pkgs/by-name/de/deckboard/package.nix
index 0f4e4d824451..e6c3794babd9 100644
--- a/pkgs/by-name/de/deckboard/package.nix
+++ b/pkgs/by-name/de/deckboard/package.nix
@@ -17,9 +17,9 @@ appimageTools.wrapType2 rec {
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${appimageContents}/deckboard.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/deckboard.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=deckboard'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
@@ -38,7 +38,7 @@ appimageTools.wrapType2 rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "A Stream-deck alternative that turns tablet devices into a stream deck";
+    description = "Stream-deck alternative that turns tablet devices into a stream deck";
     homepage = "https://deckboard.app/";
     changelog = "https://github.com/rivafarabi/deckboard/releases/tag/v${version}";
     license = lib.licenses.unfree;
