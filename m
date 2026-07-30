From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] martian-mono: use installFonts, build from source
Date: Thu, 30 Jul 2026 07:34:26 +0000
Message-ID: <547332.patch.f3ece457ace3@nixpkgs.nixlore.dev>
In-Reply-To: <547332@nixpkgs.nixlore.dev>
References: <547332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547332/commits/f3ece457ace3a6e199343abdfec90a50350ba11c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/martian-mono/package.nix | 49 +++++++++++++++---------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ma/martian-mono/package.nix b/pkgs/by-name/ma/martian-mono/package.nix
index 8b24e598a0a8..b94c0eae041a 100644
--- a/pkgs/by-name/ma/martian-mono/package.nix
+++ b/pkgs/by-name/ma/martian-mono/package.nix
@@ -1,39 +1,52 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitHub,
+  installFonts,
+  python3Packages,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "martian-mono";
   version = "1.1.0";
 
-  src = fetchzip {
-    url = "https://github.com/evilmartians/mono/releases/download/v${version}/martian-mono-${version}-otf.zip";
-    sha256 = "sha256-W6ewNtFDS1O1fwoAe27tIgNZn7AAKo965dWkZYzsg+o=";
-    stripRoot = false;
-  };
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-  doCheck = false;
-  dontFixup = true;
+  src = fetchFromGitHub {
+    owner = "evilmartians";
+    repo = "mono";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qm1Ljz344BTesQXIjKwuE4XwXwskZQlNkCgaVyst54o=";
+  };
 
-  installPhase = ''
-    runHook preInstall
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
 
-    install -Dm644 -t $out/share/fonts/opentype/ *.otf
+  nativeBuildInputs = [
+    python3Packages.gftools
+    python3Packages.fontmake
+    installFonts
+  ];
 
-    runHook postInstall
+  buildPhase = ''
+    runHook preBuild
+    # clean out the prebuilt files
+    rm -r fonts
+    gftools builder sources/config.yaml
+    runHook postBuild
   '';
 
+  dontUseNinjaBuild = true;
+  dontUseNinjaInstall = true;
+
   meta = {
     description = "Free and open-source monospaced font from Evil Martians";
     homepage = "https://github.com/evilmartians/mono";
-    changelog = "https://github.com/evilmartians/mono/raw/v${version}/Changelog.md";
+    changelog = "https://github.com/evilmartians/mono/raw/${finalAttrs.src.tag}/Changelog.md";
     license = lib.licenses.ofl;
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
