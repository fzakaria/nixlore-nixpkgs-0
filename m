From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babelstone-pseudographica: init at 16.0.0
Date: Sun, 24 Aug 2025 16:26:10 +0000
Message-ID: <436517.patch.d8d957cfd451@nixpkgs.nixlore.dev>
In-Reply-To: <436517@nixpkgs.nixlore.dev>
References: <436517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436517/commits/d8d957cfd451b8d67d73b853633a25b72a620537
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../babelstone-pseudographica/default.nix     | 94 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/data/fonts/babelstone-pseudographica/default.nix

diff --git a/pkgs/data/fonts/babelstone-pseudographica/default.nix b/pkgs/data/fonts/babelstone-pseudographica/default.nix
new file mode 100644
index 000000000000..c191280b0853
--- /dev/null
+++ b/pkgs/data/fonts/babelstone-pseudographica/default.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+let
+  sources = {
+    babelstone-pseudographica = {
+      fontName = "BabelStone Pseudographica";
+      formats = {
+        truetype = {
+          url = "https://babelstone.co.uk/Fonts/Download/BabelStonePseudographica.ttf";
+          hash = "sha256-9rQvhXps7Yv0H95Tpj8os5v4Ttrxu0C4xg/G7FkUMI4=";
+        };
+        woff = {
+          url = "https://babelstone.co.uk/Fonts/WOFF/BabelStonePseudographica.woff";
+          hash = "sha256-SUglR97dgPXtkV065IIw9He007Hu1fGJcxxUtuEP0iU=";
+        };
+        woff2 = {
+          url = "https://babelstone.co.uk/Fonts/WOFF/BabelStonePseudographica.woff2";
+          hash = "sha256-w2H7tuGZ7+r/WHe9rUAgugtxh1UdJ0IK1Xp+eEYrH2Q=";
+        };
+      };
+    };
+
+    babelstone-pseudographica-colour = {
+      fontName = "BabelStone Pseudographica Colour";
+      formats = {
+        truetype = {
+          url = "https://babelstone.co.uk/Fonts/Download/BabelStonePseudographicaColour.ttf";
+          hash = "sha256-sqy9AzrFqaxvuAz4eLmufbOJLo60zunUJHdP9YUl8vM=";
+        };
+        woff = {
+          url = "https://babelstone.co.uk/Fonts/WOFF/BabelStonePseudographicaColour.woff";
+          hash = "sha256-cJ0eSWMxAI8qLOmjwT5TnruXqCvsbhsP7VAwA5o3aag=";
+        };
+        woff2 = {
+          url = "https://babelstone.co.uk/Fonts/WOFF/BabelStonePseudographicaColour.woff2";
+          hash = "sha256-cQmcA1n6YeeGll9f/R6zZRrRIgxQIEXpF3v4Zd1kde0=";
+        };
+      };
+    };
+  };
+
+  mkBabelstonePseudographica =
+    {
+      pname,
+      fontName ? pname,
+      url,
+      hash,
+      format,
+    }:
+    stdenvNoCC.mkDerivation (finalAttrs: {
+      pname = "${pname}-${format}";
+      version = "16.0.0";
+
+      phases = [
+        "installPhase"
+      ];
+
+      src = fetchurl {
+        inherit url hash;
+      };
+
+      installPhase = ''
+        runHook preInstall
+
+        install -Dm644 ${finalAttrs.src} -t $out/share/fonts/${format}
+
+        runHook postInstall
+      '';
+
+      meta = {
+        description = "${fontName} is a font covering various geometric shapes (${format})";
+        homepage = "https://babelstone.co.uk/Fonts/Pseudographica.html";
+        license = lib.licenses.ofl;
+        platforms = lib.platforms.all;
+        maintainers = with lib.maintainers; [ theobori ];
+      };
+    });
+in
+lib.mapAttrs (
+  pname: fontAttr:
+  lib.mapAttrs (
+    format: src:
+    mkBabelstonePseudographica (
+      {
+        inherit pname format;
+        inherit (fontAttr) fontName;
+      }
+      // src
+    )
+  ) fontAttr.formats
+) sources
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41949a23733e..b0e865789cc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1360,6 +1360,11 @@ with pkgs;
 
   apprise = with python3Packages; toPythonApplication apprise;
 
+  inherit (callPackage ../data/fonts/babelstone-pseudographica { })
+    babelstone-pseudographica
+    babelstone-pseudographica-colour
+    ;
+
   bat-extras = recurseIntoAttrs (lib.makeScope newScope (import ../tools/misc/bat-extras));
 
   beautysh = with python3.pkgs; toPythonApplication beautysh;
