From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] inconsolata-lgc: make font formats overridable
Date: Fri, 22 May 2026 18:15:23 +0000
Message-ID: <523106.patch.71616ee9c303@nixpkgs.nixlore.dev>
In-Reply-To: <523106@nixpkgs.nixlore.dev>
References: <523106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523106/commits/71616ee9c30389bacdaa85d9dd0226ad862058aa
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inconsolata-lgc/package.nix | 138 +++++++++++---------
 1 file changed, 79 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
index 3c3e32ae26f4..3e6c72aac133 100644
--- a/pkgs/by-name/in/inconsolata-lgc/package.nix
+++ b/pkgs/by-name/in/inconsolata-lgc/package.nix
@@ -7,78 +7,98 @@
   ruby,
   ttfautohint-nox,
   nix-update-script,
+  fontFormats ? [ ],
 }:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "inconsolata-lgc";
-  version = "2.220";
+let
+  elemOrEmpty = item: list: builtins.elem item list || list == [ ];
+in
+lib.checkListOfEnum "fontFormats"
+  [
+    "ttf"
+    "hintedttf"
+    "otf"
+    "ttc"
+    "woff"
+    "woff2"
+    "variable"
+  ]
+  fontFormats
+  stdenv.mkDerivation
+  (finalAttrs: {
+    pname = "inconsolata-lgc";
+    version = "2.220";
 
-  __structuredAttrs = true;
+    __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "MihailJP";
-    repo = "Inconsolata-LGC";
-    tag = "LGC-${finalAttrs.version}";
-    hash = "sha256-NNYcLWxWAykcxkRTUS1aE32fFuDJwmycpa9loytSGtw=";
-  };
+    src = fetchFromGitHub {
+      owner = "MihailJP";
+      repo = "Inconsolata-LGC";
+      tag = "LGC-${finalAttrs.version}";
+      hash = "sha256-NNYcLWxWAykcxkRTUS1aE32fFuDJwmycpa9loytSGtw=";
+    };
 
-  nativeBuildInputs = [
-    (python3.withPackages (p: [
-      p.fontforge
-      p.fontforge-ref-sel-util
-      p.fontmake
-      p.fonttools
-    ]))
-    installFonts
-    ruby
-    ttfautohint-nox
-  ];
+    nativeBuildInputs = [
+      (python3.withPackages (
+        p:
+        [
+          p.fontforge
+          p.fontforge-ref-sel-util
+        ]
+        ++ lib.optionals (elemOrEmpty "variable" fontFormats) [ p.fontmake ]
+        ++ lib.optionals (elemOrEmpty "ttc" fontFormats) [ p.fonttools ]
+      ))
+      installFonts
+      ruby
+      ttfautohint-nox
+    ];
 
-  postPatch = ''
-    patchShebangs --build *.py *.rb
-  '';
+    postPatch = ''
+      patchShebangs --build *.py *.rb
+    '';
 
-  enableParallelBuilding = true;
+    enableParallelBuilding = true;
+    buildFlags = fontFormats;
 
-  dontInstallWebfonts = true;
-  installPhase = ''
-    runHook preInstall
-    installFont woff $out/share/fonts/woff
-    installFont woff2 $out/share/fonts/woff2
-    install -m444 -Dt $out/share/doc/${finalAttrs.pname}-${finalAttrs.version} OFL.txt README.md
-    runHook postInstall
-  '';
+    dontInstallWebfonts = true;
+    installPhase = ''
+      runHook preInstall
+      installFont woff $out/share/fonts/woff
+      installFont woff2 $out/share/fonts/woff2
+      install -m444 -Dt $out/share/doc/${finalAttrs.pname}-${finalAttrs.version} OFL.txt README.md
+      runHook postInstall
+    '';
 
-  passthru.updateScript = nix-update-script { };
+    passthru.updateScript = nix-update-script { };
 
-  meta = {
-    description = "Fork of Inconsolata font, with proper support of Cyrillic and Greek";
-    longDescription = ''
-      Inconsolata is one of the most suitable font for programmers created by Raph
-      Levien. Since the original Inconsolata does not contain Cyrillic alphabet,
-      it was slightly inconvenient for not a few programmers from Russia.
+    meta = {
+      description = "Fork of Inconsolata font, with proper support of Cyrillic and Greek";
+      longDescription = ''
+        Inconsolata is one of the most suitable font for programmers created by Raph
+        Levien. Since the original Inconsolata does not contain Cyrillic alphabet,
+        it was slightly inconvenient for not a few programmers from Russia.
 
-      Inconsolata LGC is a modified version of Inconsolata with added the Cyrillic
-      alphabet which directly descends from Inconsolata Hellenic supporting modern
-      Greek.
+        Inconsolata LGC is a modified version of Inconsolata with added the Cyrillic
+        alphabet which directly descends from Inconsolata Hellenic supporting modern
+        Greek.
 
-      Inconsolata LGC is licensed under SIL OFL.
+        Inconsolata LGC is licensed under SIL OFL.
 
 
-      Inconsolata LGC changes:
-      * Cyrillic glyphs added.
-      * Italic and Bold font added.
+        Inconsolata LGC changes:
+        * Cyrillic glyphs added.
+        * Italic and Bold font added.
 
-      Changes inherited from Inconsolata Hellenic:
-      * Greek glyphs.
+        Changes inherited from Inconsolata Hellenic:
+        * Greek glyphs.
 
-      Changes inherited from Inconsolata-dz:
-      * Straight quotation marks.
-    '';
+        Changes inherited from Inconsolata-dz:
+        * Straight quotation marks.
+      '';
 
-    license = lib.licenses.ofl;
-    homepage = "https://github.com/MihailJP/Inconsolata-LGC";
-    maintainers = with lib.maintainers; [
-      avnik
-    ];
-  };
-})
+      license = lib.licenses.ofl;
+      homepage = "https://github.com/MihailJP/Inconsolata-LGC";
+      maintainers = with lib.maintainers; [
+        avnik
+      ];
+    };
+  })
