From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/42] tesseract: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:39 +0000
Message-ID: <522846.patch.6a79f3fbe666@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/6a79f3fbe666aa16feea7f73936ec6a31648891a
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tesseract/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/tesseract/wrapper.nix b/pkgs/applications/graphics/tesseract/wrapper.nix
index bcf38d2ab29c..71a950c4171a 100644
--- a/pkgs/applications/graphics/tesseract/wrapper.nix
+++ b/pkgs/applications/graphics/tesseract/wrapper.nix
@@ -69,7 +69,7 @@ let
       ''
         text="hello nix"
 
-        convert -size 400x40 xc:white -font 'DejaVu-Sans' -pointsize 20 \
+        magick -size 400x40 xc:white -font 'DejaVu-Sans' -pointsize 20 \
           -fill black -annotate +5+20 "$text" /tmp/test-img.png 2>/dev/null
         ocrResult=$(tesseract /tmp/test-img.png - | tr -d "\f")
 
