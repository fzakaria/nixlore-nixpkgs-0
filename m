From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipscan: move icon to spec-compliant location, fixup desktopitem
Date: Mon, 02 Mar 2026 21:05:10 +0000
Message-ID: <495962.patch.fe3db01c7f57@nixpkgs.nixlore.dev>
In-Reply-To: <495962@nixpkgs.nixlore.dev>
References: <495962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495962/commits/fe3db01c7f579465706b8bac9c37473a10f5701d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipscan/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ip/ipscan/package.nix b/pkgs/by-name/ip/ipscan/package.nix
index 61704697e931..80e653ab3e63 100644
--- a/pkgs/by-name/ip/ipscan/package.nix
+++ b/pkgs/by-name/ip/ipscan/package.nix
@@ -43,12 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
       }" \
       --add-flags "-Xmx256m -cp $out/share/${finalAttrs.pname}-${finalAttrs.version}.jar:${swt}/jars/swt.jar net.azib.ipscan.Main"
 
-    mkdir -p $out/share/applications
-    cp usr/share/applications/ipscan.desktop $out/share/applications/ipscan.desktop
-    substituteInPlace $out/share/applications/ipscan.desktop --replace "/usr/bin" "$out/bin"
-
-    mkdir -p $out/share/pixmaps
-    cp usr/share/pixmaps/ipscan.png $out/share/pixmaps/ipscan.png
+    install -D usr/share/applications/ipscan.desktop -t $out/share/applications/
+    substituteInPlace $out/share/applications/ipscan.desktop --replace-fail "Exec=sh /usr/bin/ipscan" "Exec=ipscan"
+    install -D usr/share/pixmaps/ipscan.png -t $out/share/icons/hicolor/128x128/apps
   '';
 
   meta = {
