From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apl387: init at 0-unstable-2025-12-13
Date: Tue, 30 Dec 2025 19:49:32 +0000
Message-ID: <475296.c3700317171@nixpkgs.nixlore.dev>
In-Reply-To: <475296@nixpkgs.nixlore.dev>
References: <475296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475296#issuecomment-3700317171
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a version which build from the script, and expose all variants of APL386.
The patch also:
- add me as a co-maintainer
- improve the description

```patch
diff --git a/pkgs/by-name/ap/apl387/package.nix b/pkgs/by-name/ap/apl387/package.nix
index 59d6ce898c57..8280bcc93d81 100644
--- a/pkgs/by-name/ap/apl387/package.nix
+++ b/pkgs/by-name/ap/apl387/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  python3,
+  fontforge,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "apl387";
   version = "0-unstable-2025-12-13";
 
@@ -15,22 +17,39 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-VyO+7PUYcmmhbFVAW37yvWQLUpt0K/ihA/JGmbt+4Uk=";
   };
 
-  # TODO(@sternenseemann): (re-)build using script.py?
-  dontBuild = true;
+  nativeBuildInputs = [
+    python3
+    fontforge
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    python ./script.py . ${finalAttrs.src.rev}
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    install -Dm444 -t $out/share/fonts/truetype *.ttf
+    install -Dm444 -t $out/share/fonts/truetype output/APL387-*.ttf
+    install -Dm444 -t $out/share/fonts/opentype output/APL387-*.otf
+    install -Dm444 -t $out/share/fonts/WOFF2 output/APL387-*.woff2
+    install -Dm444 -t $out/share/fonts/WOFF output/APL387-*.woff
+    install -Dm444 -t $out/share/fonts/svg output/APL387-*.svg
 
     runHook postInstall
   '';
 
   meta = {
-    homepage = "https://dyalog.github.io/APL387/";
-    description = "A New APL386 Unicode";
+    homepage = "https://dyalog.github.io/APL387";
+    description = "Redrawn and extended version of Adrian Smith's classic APL385 font with clean rounded look";
     license = lib.licenses.unlicense;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sigmanificient
+    ];
     platforms = lib.platforms.all;
   };
-}
+})
```
