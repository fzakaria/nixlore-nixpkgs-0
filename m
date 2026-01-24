From: "acesyde" <acesyde@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.13.1 -> 1.15.1
Date: Sat, 24 Jan 2026 12:36:30 +0000
Message-ID: <483348.patch.fe99d3e347b4@nixpkgs.nixlore.dev>
In-Reply-To: <483348@nixpkgs.nixlore.dev>
References: <483348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483348/commits/fe99d3e347b46e4add03dc36223e5b2f5580153d
X-GitHub-Login: acesyde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index 391a61d1b62c..b14e5ad3bdaf 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -29,16 +29,16 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.13.1";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-rDysze915lmgbl/nz2NaPrFgNHAVOYRY4sVMnoYB3xE=";
+    hash = "sha256-SItYudhY+4JQ8Qrm2FgR5se9blETE5y0i1nnjZNQli4=";
   };
 
-  npmDepsHash = "sha256-mSSzrkGZ0ZPYINRahzrbrO6oLDhmu8HWHfHzZKMroCg=";
+  npmDepsHash = "sha256-4uGIR0KnVl0SvTnD14bavqlv00aX91s2caPPLPdlhO4=";
 
   nativeBuildInputs = [
     esbuild
@@ -49,12 +49,12 @@ buildNpmPackage (finalAttrs: {
   # Based on pkgs.nextjs-ollama-llm-ui.
   postPatch = ''
     substituteInPlace src/app/layout.tsx --replace-fail \
-      "{ Inter } from \"next/font/google\"" \
+      "{ Geist, Inter, Manrope, Open_Sans } from \"next/font/google\"" \
       "localFont from \"next/font/local\""
 
     substituteInPlace src/app/layout.tsx --replace-fail \
-      "Inter({ subsets: [\"latin\"] })" \
-      "localFont({ src: './Inter.ttf' })"
+      "const font = Inter({${"\n"}    subsets: [\"latin\"]${"\n"}});" \
+      "const font = localFont({ src: './Inter.ttf' });"
 
     cp "${inter}/share/fonts/truetype/InterVariable.ttf" src/app/Inter.ttf
   '';
@@ -91,6 +91,8 @@ buildNpmPackage (finalAttrs: {
     cp -r init $out/share/pangolin/dist/init
 
     cp server/db/names.json $out/share/pangolin/dist/names.json
+    cp server/db/ios_models.json $out/share/pangolin/dist/ios_models.json
+    cp server/db/mac_models.json $out/share/pangolin/dist/mac_models.json
 
     runHook postInstall
   '';
