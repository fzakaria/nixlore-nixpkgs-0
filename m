From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lato: cleanup
Date: Tue, 30 Dec 2025 06:42:47 +0000
Message-ID: <475240.patch.55ccbd974818@nixpkgs.nixlore.dev>
In-Reply-To: <475240@nixpkgs.nixlore.dev>
References: <475240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475240/commits/55ccbd9748185c1d3eeead15c2c9ae9b00defada
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lato/package.nix | 36 +++++++++++++++-----------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/la/lato/package.nix b/pkgs/by-name/la/lato/package.nix
index 9b48987a8ec1..aa96b74ec288 100644
--- a/pkgs/by-name/la/lato/package.nix
+++ b/pkgs/by-name/la/lato/package.nix
@@ -10,38 +10,36 @@ stdenvNoCC.mkDerivation {
 
   src = fetchzip {
     url = "https://www.latofonts.com/files/Lato2OFL.zip";
-    stripRoot = false;
     hash = "sha256-n1TsqigCQIGqyGLGTjLtjHuBf/iCwRlnqh21IHfAuXI=";
+    stripRoot = false;
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 Lato2OFL/*.ttf -t $out/share/fonts/lato
+    install -Dm644 Lato2OFL/*.ttf \
+      --target-directory=$out/share/fonts/lato
 
     runHook postInstall
   '';
 
   meta = {
-    homepage = "https://www.latofonts.com/";
-
-    description = ''
-      Sans-serif typeface family designed in Summer 2010 by Łukasz Dziedzic
-    '';
-
+    homepage = "https://www.latofonts.com";
+    description = "Sans-serif typeface family designed in Summer 2010 by Łukasz Dziedzic";
     longDescription = ''
-      Lato is a sans-serif typeface family designed in the Summer 2010 by
-      Warsaw-based designer Łukasz Dziedzic ("Lato" means "Summer" in Polish).
-      In December 2010 the Lato family was published under the open-source Open
-      Font License by his foundry tyPoland, with support from Google.
-
-      In 2013-2014, the family was greatly extended to cover 3000+ glyphs per
-      style. The Lato 2.010 family now supports 100+ Latin-based languages, 50+
-      Cyrillic-based languages as well as Greek and IPA phonetics. In the
-      process, the metrics and kerning of the family have been revised and four
-      additional weights were created.
+      Lato is a sans-serif typeface family designed in the Summer 2010
+      by Warsaw-based designer Łukasz Dziedzic ("Lato" means "Summer"
+      in Polish).  In December 2010 the Lato family was published
+      under the open-source Open Font License by his foundry tyPoland,
+      with support from Google.
+
+      In 2013-2014, the family was greatly extended to cover 3000+
+      glyphs per style. The Lato 2.010 family now supports 100+
+      Latin-based languages, 50+ Cyrillic-based languages as well as
+      Greek and IPA phonetics. In the process, the metrics and kerning
+      of the family have been revised and four additional weights were
+      created.
     '';
-
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ chris-martin ];
