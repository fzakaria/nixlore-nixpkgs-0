From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] signwriting: use mkFont
Date: Sat, 24 Jan 2026 23:09:29 +0000
Message-ID: <483493.patch.7ac95157c00a@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493/commits/7ac95157c00a6b80e517f789d3fdce2219395f2c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signwriting/package.nix | 44 +++++++++++--------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/si/signwriting/package.nix b/pkgs/by-name/si/signwriting/package.nix
index 8be44d199ce1..add44a489955 100644
--- a/pkgs/by-name/si/signwriting/package.nix
+++ b/pkgs/by-name/si/signwriting/package.nix
@@ -1,37 +1,33 @@
 {
   lib,
-  runCommand,
+  mkFont,
   fetchurl,
 }:
 
-runCommand "signwriting-1.1.4"
-  {
-    src1 = fetchurl {
+mkFont {
+  pname = "signwriting";
+  version = "1.1.4";
+
+  srcs = [
+    (fetchurl {
       url = "https://github.com/Slevinski/signwriting_2010_fonts/raw/61c8e7123a1168657b5d34d85266a637f67b9d2b/fonts/SignWriting%202010.ttf";
       name = "SignWriting_2010.ttf";
       sha256 = "1abjzykbjx2hal8mrxp51rvblv3q84akyn9qhjfaj20rwphkf5zj";
-    };
-
-    src2 = fetchurl {
+    })
+    (fetchurl {
       url = "https://github.com/Slevinski/signwriting_2010_fonts/raw/61c8e7123a1168657b5d34d85266a637f67b9d2b/fonts/SignWriting%202010%20Filling.ttf";
       name = "SignWriting_2010_Filling.ttf";
       sha256 = "0am5wbf7jdy9szxkbsc5f3959cxvbj7mr0hy1ziqmkz02c6xjw2m";
-    };
+    })
+  ];
 
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash = "0cn37s3lc7gbr8036l7ia2869qmxglkmgllh3r9q5j54g3sfjc7q";
+  noUnpackFonts = true;
 
-    meta = {
-      homepage = "https://github.com/Slevinski/signwriting_2010_fonts";
-      description = "Typeface for written sign languages";
-      maintainers = with lib.maintainers; [ mathnerd314 ];
-      license = lib.licenses.ofl;
-      platforms = lib.platforms.all;
-    };
-  }
-  ''
-    mkdir -p $out/share/fonts/truetype
-    cp $src1 $out/share/fonts/truetype/SignWriting_2010.ttf
-    cp $src2 $out/share/fonts/truetype/SignWriting_2010_Filling.ttf
-  ''
+  meta = {
+    homepage = "https://github.com/Slevinski/signwriting_2010_fonts";
+    description = "Typeface for written sign languages";
+    maintainers = with lib.maintainers; [ mathnerd314 ];
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+  };
+}
