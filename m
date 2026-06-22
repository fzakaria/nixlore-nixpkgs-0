From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libre-bodoni: switch to googlefonts version, use installFonts
Date: Mon, 22 Jun 2026 22:29:12 +0000
Message-ID: <534408.patch.6b8e516b8eac@nixpkgs.nixlore.dev>
In-Reply-To: <534408@nixpkgs.nixlore.dev>
References: <534408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534408/commits/6b8e516b8eac37300f71bbd93e4e1a797cdcc913
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-bodoni/package.nix | 30 +++++++++++++++---------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libre-bodoni/package.nix b/pkgs/by-name/li/libre-bodoni/package.nix
index dfe7cc5c3491..686b24e4a24a 100644
--- a/pkgs/by-name/li/libre-bodoni/package.nix
+++ b/pkgs/by-name/li/libre-bodoni/package.nix
@@ -2,26 +2,34 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "libre-bodoni";
-  version = "2.000";
+  version = "2.005-unstable-2023-02-08";
+
+  outputs = [
+    "out"
+    "webfont"
+    "doc"
+  ];
 
   src = fetchFromGitHub {
-    owner = "impallari";
+    owner = "googlefonts";
     repo = "Libre-Bodoni";
-    rev = "995a40e8d6b95411d660cbc5bb3f726ffd080c7d";
-    hash = "sha256-yfqVeT/JiAT+fsqkXUxqlz4sEEFwEJUdvFTAzuqejtk=";
+    rev = "37d048938a8a32e6ba3992072cb3857659a7828f";
+    hash = "sha256-wqdeJ0prag8BbT3hhXmSUk4X170ytSwPaJHBHMQH7bo=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -m444 -Dt $out/share/fonts/opentype */v2000\ -\ initial\ glyphs\ migration/OTF/*.otf
-    install -m444 -Dt $out/share/doc/${pname}-${version} README.md FONTLOG.txt
+  preInstall = ''
+    rm -r old
+  '';
 
-    runHook postInstall
+  postInstall = ''
+    install -Dm444 README.md FONTLOG.txt -t $doc/share/doc/${finalAttrs.pname}-${finalAttrs.version}
   '';
 
   meta = {
@@ -42,4 +50,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
