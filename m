From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gimp-with-plugins: list plugins in description
Date: Wed, 17 Sep 2025 15:17:32 +0000
Message-ID: <443772.patch.7c0bf924603e@nixpkgs.nixlore.dev>
In-Reply-To: <443772@nixpkgs.nixlore.dev>
References: <443772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443772/commits/7c0bf924603eca4f7245a50aab2f177784b0073a
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gimp2-with-plugins.meta.description:

> GNU Image Manipulation Program with plugins

gimp2-with-plugins.meta.longDescription:

> Plugins:
>
> - bimp
> - farbfeld
> - fourier
> - gimplensfun
> - gmic-qt-gimp
> - Lightning
> - lqr-plugin
> - texturize
> - wavelet-sharpen

gimp3-with-plugins.meta.description:

> GNU Image Manipulation Program with plugins

gimp3-with-plugins.meta.longDescription:

> Plugins:
>
> - gmic-qt-gimp
> - Lightning
> - resynthesizer

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/applications/graphics/gimp/wrapper.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
index 99e7f9be3d7e..5df58a40ca8b 100644
--- a/pkgs/applications/graphics/gimp/wrapper.nix
+++ b/pkgs/applications/graphics/gimp/wrapper.nix
@@ -51,5 +51,12 @@ symlinkJoin {
     ln -s ${gimp.man} $man
   '';
 
-  inherit (gimp) meta;
+  meta = gimp.meta // {
+    description = "${gimp.meta.description} with plugins";
+    longDescription = ''
+      Plugins:
+
+      ${lib.concatMapStringsSep "\n" (p: "- ${p.pname}") selectedPlugins}
+    '';
+  };
 }
