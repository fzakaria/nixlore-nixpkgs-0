From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] okular: build mobile version
Date: Sat, 17 Oct 2026 15:25:34 +0000
Message-ID: <575303.patch.8404e15a2ed5@nixpkgs.nixlore.dev>
In-Reply-To: <575303@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303/commits/8404e15a2ed522462489da6e338f5f22aefd9814
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/okular/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
index 03844585e207..948d205f3f27 100644
--- a/pkgs/kde/gear/okular/default.nix
+++ b/pkgs/kde/gear/okular/default.nix
@@ -12,10 +12,15 @@
   ebook_tools,
   fetchpatch,
   discount,
+  kirigami-addons,
 }:
 mkKdeDerivation {
   pname = "okular";
 
+  extraOutputs = [ "mobile" ];
+
+  extraCmakeFlags = [ "-DOKULAR_UI=both" ];
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtspeech
@@ -30,7 +35,21 @@ mkKdeDerivation {
     djvulibre
     ebook_tools
     discount
+
+    # Needed at runtime by the mobile UI
+    kirigami-addons
   ];
 
+  postInstall = ''
+    moveToOutput bin/okularkirigami $mobile
+    moveToOutput share/applications/org.kde.okular.kirigami.desktop $mobile
+    moveToOutput 'share/applications/org.kde.mobile.okular_*.desktop' $mobile
+    moveToOutput share/metainfo/org.kde.okular.kirigami.appdata.xml $mobile
+
+    # The desktop files of the mobile UI use the same icon, so make it
+    # available when only the mobile output is installed.
+    ln -s $out/share/icons $mobile/share/icons
+  '';
+
   meta.mainProgram = "okular";
 }
