From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.16.2 -> 1.17.0
Date: Sun, 05 Apr 2026 15:15:42 +0000
Message-ID: <506975.patch.c25e46f7ff00@nixpkgs.nixlore.dev>
In-Reply-To: <506975@nixpkgs.nixlore.dev>
References: <506975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506975/commits/c25e46f7ff003dc4a50ed55ed1573a520dbaee0e
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index 7a83fd859dea..1e76907960a3 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -29,22 +29,25 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.16.2";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-pWD2VinfkCiSSP6/einXgduKQ8lzWdHlrj2eqUU/x6Y=";
+    hash = "sha256-E0GfYznHj4CKsRWQm6zHTAJ8hJw9ieFoKIOT9tcumYQ=";
   };
 
-  npmDepsHash = "sha256-CwS26eRAIuxJ2fekRRapDWYAOHXPV0mIX/by4uW2ZOM=";
+  npmDepsHash = "sha256-DyPfylne9Ku7sEUNN0LLlN0EOnCjcklsh+F6YP+rXv4=";
 
   nativeBuildInputs = [
     esbuild
     makeWrapper
   ];
 
+  # dependency resolution is borked
+  npmFlags = [ "--legacy-peer-deps" ];
+
   # Replace the googleapis.com Inter font with a local copy from Nixpkgs.
   # Based on pkgs.nextjs-ollama-llm-ui.
   postPatch = ''
@@ -57,7 +60,7 @@ buildNpmPackage (finalAttrs: {
       "const inter = localFont({ src: './Inter.ttf' });"
 
     substituteInPlace server/lib/consts.ts --replace-fail \
-      'export const APP_VERSION = "1.16.0";' \
+      'export const APP_VERSION = "1.17.0";' \
       'export const APP_VERSION = "${finalAttrs.version}";'
 
     cp "${inter}/share/fonts/truetype/InterVariable.ttf" src/app/Inter.ttf
