From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscar: fix icon, clean up installPhase
Date: Sat, 20 Jun 2026 19:24:44 +0000
Message-ID: <533692.patch.d16f265fb80d@nixpkgs.nixlore.dev>
In-Reply-To: <533692@nixpkgs.nixlore.dev>
References: <533692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533692/commits/d16f265fb80dbddbedfcdd4584fab4a0b0f8d493
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
index ef326483e927..1df3c3fb8f06 100644
--- a/pkgs/by-name/os/oscar/package.nix
+++ b/pkgs/by-name/os/oscar/package.nix
@@ -35,19 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -d $out/bin
-    install -d $out/share/OSCAR/Help
-    install -d $out/share/OSCAR/Html
-    install -d $out/share/OSCAR/Translations
-    install -d $out/share/icons/OSCAR
-    install -d $out/share/applications
-    install -T oscar/OSCAR $out/bin/OSCAR
+    install -D oscar/OSCAR -t $out/bin
     # help browser was removed 'temporarily' in https://gitlab.com/pholy/OSCAR-code/-/commit/57c3e4c33ccdd2d0eddedbc24c0e4f2969da3841
-    # install oscar/Help/* $out/share/OSCAR/Help
-    install oscar/Html/* $out/share/OSCAR/Html
-    install oscar/Translations/* $out/share/OSCAR/Translations
-    install -T Building/Linux/OSCAR.png $out/share/icons/OSCAR/OSCAR.png
-    install -T Building/Linux/OSCAR.desktop $out/share/applications/OSCAR.desktop
+    # install -D oscar/Help/* -t $out/share/OSCAR/Help
+    install -D oscar/Html/* -t $out/share/OSCAR/Html
+    install -D oscar/Translations/* -t $out/share/OSCAR/Translations
+    install -D Building/Linux/OSCAR.png -t $out/share/icons/hicolor/48x48/apps
+    install -D Building/Linux/OSCAR.svg -t $out/share/icons/hicolor/scalable/apps
+    install -D Building/Linux/OSCAR.desktop -t $out/share/applications
     runHook postInstall
   '';
 
