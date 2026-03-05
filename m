From: "Francois-Rene Rideau" <fare@tunes.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: 0.17.4 -> 0.17.6
Date: Thu, 05 Mar 2026 10:24:04 +0000
Message-ID: <496844.patch.938c70f0c02f@nixpkgs.nixlore.dev>
In-Reply-To: <496844@nixpkgs.nixlore.dev>
References: <496844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496844/commits/938c70f0c02f61fd58401ee4b73797511efbc9ae
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 0802371ae660..2479f87033bd 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -23,6 +23,9 @@
   vulkan-loader,
   shaderc,
   ccache,
+  tree-sitter,
+  tree-sitter-grammars,
+  nodejs,
 
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -137,13 +140,13 @@ let
 in
 goBuild (finalAttrs: {
   pname = "ollama";
-  version = "0.17.4";
+  version = "0.17.6";
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9yJ8Jbgrgiz/Pr6Se398DLkk1U2Lf5DDUi+tpEIjAaI=";
+    hash = "sha256-Hd2U6FoYwtDPOt+AZhsYloWSF2/QE+fsXRcC6OKKJXA=";
   };
 
   vendorHash = "sha256-Lc1Ktdqtv2VhJQssk8K1UOimeEjVNvDWePE9WkamCos=";
@@ -163,6 +166,7 @@ goBuild (finalAttrs: {
   nativeBuildInputs = [
     cmake
     gitMinimal
+    tree-sitter
   ]
   ++ lib.optionals enableRocm [
     rocmPackages.llvm.bintools
