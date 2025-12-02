From: "Simon Westlin Green" <simonwestlingreen@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] monaspace: refactor
Date: Tue, 02 Dec 2025 21:51:09 +0000
Message-ID: <467283.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
In-Reply-To: <467283@nixpkgs.nixlore.dev>
References: <467283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467283/commits/8c5e02a568ecf1a23d04ed5479c0d504847cbb9a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: magicquark <magicquark@users.noreply.github.com>
---
 pkgs/by-name/mo/monaspace/fonts.toml  |  38 ++++++++++
 pkgs/by-name/mo/monaspace/package.nix | 103 ++++++++++++++++++--------
 2 files changed, 109 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/mo/monaspace/fonts.toml

diff --git a/pkgs/by-name/mo/monaspace/fonts.toml b/pkgs/by-name/mo/monaspace/fonts.toml
new file mode 100644
index 000000000000..a75179c1f3cd
--- /dev/null
+++ b/pkgs/by-name/mo/monaspace/fonts.toml
@@ -0,0 +1,38 @@
+version = "1.301"
+baseUrl = "https://github.com/githubnext/monaspace/releases/download"
+fontFamily = "monaspace"
+
+[[fonts]]
+hash = "sha256-/A5/zipWaaSpTGUBVZOE0EihJY9tu0JAH+6+gyHbDxo="
+variant = "static"
+destination = "opentype"
+
+[[fonts]]
+hash = "sha256-7O0qRA12ELPNs4919aW5rUdLs/XaLTJNthL+4Gjlx90="
+variant = "frozen"
+destination = "truetype"
+
+[[fonts]]
+hash = "sha256-cPAQBgrxIFXRjBRK9kvt3uYwewi5Lw/ryiwjUeVJWD4="
+variant = "variable"
+destination = "truetype"
+
+[[fonts]]
+hash = "sha256-3/JOe+aSSA2vxnKHjSwkxukqNYMajsIuQ68IJvY07XI="
+variant = "nerdfonts"
+destination = "opentype"
+
+[[fonts]]
+hash = "sha256-1VtGSqDSRaVfyCWP+ZQtiji/076JdZmRSI0nlzqcuHo="
+variant = "webfont-nerdfonts"
+destination = "woff"
+
+[[fonts]]
+hash = "sha256-mlK1kCun8/rUsDpNh3+dD+mDqvNdCMdIe8u9Y8ORhJ0="
+variant = "webfont-static"
+destination = "woff"
+
+[[fonts]]
+hash = "sha256-aHLPmQzPiA8HQFsz9u6UH0b8kINx/fQ74GcPDs+a1ys="
+variant = "webfont-variable"
+destination = "woff"
diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
index da3fe65ddf0f..c14cb94d37ac 100644
--- a/pkgs/by-name/mo/monaspace/package.nix
+++ b/pkgs/by-name/mo/monaspace/package.nix
@@ -1,38 +1,11 @@
 {
   lib,
+  fetchzip,
   stdenvNoCC,
-  fetchFromGitHub,
+  symlinkJoin,
 }:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "monaspace";
-  version = "1.301";
-
-  src = fetchFromGitHub {
-    owner = "githubnext";
-    repo = "monaspace";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8tPwm92ZtaXL9qeDL+ay9PdXLUBBsspdk7/0U8VO0Tg=";
-  };
-
-  outputs = [
-    "out"
-    "woff"
-  ];
-
-  installPhase = ''
-    # Install TrueType fonts
-    install -Dm644 -t $out/share/fonts/truetype fonts/Frozen\ Fonts/*/*.ttf
-    install -Dm644 -t $out/share/fonts/truetype fonts/Variable\ Fonts/*/*.ttf
-
-    # Install OpenType fonts
-    install -Dm644 -t $out/share/fonts/opentype fonts/Static\ Fonts/*/*.otf
-    install -Dm644 -t $out/share/fonts/opentype fonts/NerdFonts/*/*.otf
-
-    # Install Web fonts
-    install -Dm644 -t $woff/share/fonts/woff fonts/Web\ Fonts/*/*/*.woff
-    install -Dm644 -t $woff/share/fonts/woff fonts/Web\ Fonts/*/*/*.woff2
-  '';
+let
+  fonts = lib.importTOML ./fonts.toml;
 
   meta = {
     description = "Innovative superfamily of fonts for code";
@@ -60,4 +33,70 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-})
+
+  makeFont =
+    {
+      pname,
+      fontFamily,
+      variant,
+      version,
+      baseUrl,
+      hash,
+      destination,
+      meta,
+    }:
+    stdenvNoCC.mkDerivation {
+      inherit pname version;
+
+      src = fetchzip {
+        url = "${baseUrl}/v${version}/${fontFamily}-${variant}-v${version}.zip";
+        inherit hash;
+      };
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p "$out/share/fonts/${destination}"
+        find . -type f \( -name "*.otf" -o -name "*.ttf" -o -name "*.woff" \) -exec install -Dm644 {} $out/share/fonts/${destination} \;
+
+        runHook postInstall
+      '';
+      inherit meta;
+    };
+
+  makePackages =
+    filteredFonts:
+    lib.listToAttrs (
+      map (
+        font:
+        let
+          fontAttrs = rec {
+            inherit (fonts) baseUrl fontFamily version;
+            inherit (font) variant hash destination;
+            inherit meta;
+            pname = fontFamily + "-" + variant;
+          };
+        in
+        {
+          name = fontAttrs.variant;
+          value = makeFont fontAttrs;
+        }
+      ) filteredFonts
+    );
+  allFonts = makePackages fonts.fonts;
+  woffFonts = makePackages (builtins.filter (f: f.destination == "woff") fonts.fonts);
+  defaultFonts = lib.removeAttrs allFonts (builtins.attrNames woffFonts);
+in
+symlinkJoin {
+  pname = "monaspace";
+  inherit (fonts) version;
+  paths = builtins.attrValues defaultFonts;
+  passthru = allFonts // {
+    woff = symlinkJoin {
+      pname = "monaspace-webfonts";
+      inherit (fonts) version;
+      paths = builtins.attrValues woffFonts;
+    };
+  };
+  inherit meta;
+}
