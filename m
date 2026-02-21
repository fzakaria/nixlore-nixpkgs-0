From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clamtk: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 11:31:33 +0000
Message-ID: <492727.patch.f651a0ada597@nixpkgs.nixlore.dev>
In-Reply-To: <492727@nixpkgs.nixlore.dev>
References: <492727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492727/commits/f651a0ada597630de0d1efc59adfb5bc8329bf2f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clamtk/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clamtk/package.nix b/pkgs/by-name/cl/clamtk/package.nix
index 83045f62dec6..128c726ad40c 100644
--- a/pkgs/by-name/cl/clamtk/package.nix
+++ b/pkgs/by-name/cl/clamtk/package.nix
@@ -47,12 +47,13 @@ perlPackages.buildPerlPackage rec {
 
   postPatch = ''
     # Set correct nix paths in perl scripts
+    # Point to share/icons/hicolor/128x128/apps as only clamtk.png will be used
     substituteInPlace lib/App.pm \
       --replace /usr/bin/freshclam ${lib.getBin clamav}/bin/freshclam \
       --replace /usr/bin/sigtool ${lib.getBin clamav}/bin/sigtool \
       --replace /usr/bin/clamscan ${lib.getBin clamav}/bin/clamscan \
       --replace /usr/bin/clamdscan ${lib.getBin clamav}/bin/clamdscan \
-      --replace /usr/share/pixmaps $out/share/pixmaps
+      --replace /usr/share/pixmaps $out/share/icons/hicolor/128x128/apps
 
     # We want to catch the crontab wrapper on NixOS and the
     # System crontab on non-NixOS so we don't give a full path.
@@ -67,7 +68,9 @@ perlPackages.buildPerlPackage rec {
     install -Dm755 clamtk -t $out/bin
     install -Dm444 lib/*.pm -t $out/lib/perl5/site_perl/ClamTk
     install -Dm444 clamtk.desktop -t $out/share/applications
-    install -Dm444 images/* -t $out/share/pixmaps
+    install -Dm444 images/clamtk.png -t $out/share/icons/hicolor/128x128/apps
+    install -Dm444 images/clamtk.xpm -t $out/share/icons/hicolor/32x32/apps
+    install -Dm444 images/clamtk_300x300.png $out/share/icons/hicolor/300x300/apps/clamtk.png
     install -Dm444 clamtk.1.gz -t $out/share/man/man1
     install -Dm444 {CHANGES,LICENSE,*.md} -t $out/share/doc/clamtk
 
