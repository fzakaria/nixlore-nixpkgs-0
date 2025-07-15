From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite-gtk-theme: fix wallpaper installation
Date: Tue, 15 Jul 2025 23:14:28 +0000
Message-ID: <425616.patch.7875cddddd88@nixpkgs.nixlore.dev>
In-Reply-To: <425616@nixpkgs.nixlore.dev>
References: <425616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425616/commits/7875cddddd88c696039bf94b7c1e398a471f8d14
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite-gtk-theme/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gr/graphite-gtk-theme/package.nix b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
index f6abb8cb8768..0208957a2e4f 100644
--- a/pkgs/by-name/gr/graphite-gtk-theme/package.nix
+++ b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
@@ -84,11 +84,17 @@ lib.checkListOfEnum "${pname}: theme variants"
       gtk-engine-murrine
     ];
 
+    postPatch = ''
+      patchShebangs install.sh wallpaper/install-wallpapers.sh
+
+      substituteInPlace wallpaper/install-wallpapers.sh \
+       --replace-fail /usr/share $out/share \
+       --replace-fail '[[ "$UID" -eq "$ROOT_UID" ]]' true
+    '';
+
     installPhase = ''
       runHook preInstall
 
-      patchShebangs install.sh
-
       name= ./install.sh \
         ${lib.optionalString (themeVariants != [ ]) "--theme " + builtins.toString themeVariants} \
         ${lib.optionalString (colorVariants != [ ]) "--color " + builtins.toString colorVariants} \
@@ -96,13 +102,7 @@ lib.checkListOfEnum "${pname}: theme variants"
         ${lib.optionalString (tweaks != [ ]) "--tweaks " + builtins.toString tweaks} \
         --dest $out/share/themes
 
-      ${lib.optionalString wallpapers ''
-        mkdir -p $out/share/backgrounds
-        cp -a wallpaper/Graphite/*.png $out/share/backgrounds/
-        ${lib.optionalString (builtins.elem "nord" tweaks) ''
-          cp -a wallpaper/Graphite-nord/*.png $out/share/backgrounds/
-        ''}
-      ''}
+      ${lib.optionalString wallpapers "sh -x wallpaper/install-wallpapers.sh"}
 
       ${lib.optionalString withGrub ''
         (
