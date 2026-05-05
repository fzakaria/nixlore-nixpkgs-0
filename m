From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/93] cider: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:45 +0000
Message-ID: <516961.patch.b1a6d5399de8@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/b1a6d5399de82bf18e7b926cb31898f474362e12
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ci/cider/package.nix b/pkgs/by-name/ci/cider/package.nix
index 227c507862e8..31cc6ceeb65f 100644
--- a/pkgs/by-name/ci/cider/package.nix
+++ b/pkgs/by-name/ci/cider/package.nix
@@ -21,12 +21,12 @@ appimageTools.wrapType2 rec {
       contents = appimageTools.extract { inherit pname version src; };
     in
     ''
-      wrapProgram $out/bin/${pname} \
+      wrapProgram $out/bin/cider \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
-      install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
-      substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace-warn 'Exec=AppRun' 'Exec=${pname}'
+      install -m 444 -D ${contents}/cider.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/cider.desktop \
+        --replace-warn 'Exec=AppRun' 'Exec=cider'
       cp -r ${contents}/usr/share/icons $out/share
     '';
 
