From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] blender: expand pythonPath bash array for structuredAttrs
Date: Tue, 27 Jan 2026 11:09:09 +0000
Message-ID: <484355.patch.0763400de94c@nixpkgs.nixlore.dev>
In-Reply-To: <484355@nixpkgs.nixlore.dev>
References: <484355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484355/commits/0763400de94c57d51dbac3effc14096a45636531
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 2 +-
 pkgs/by-name/bl/blender/wrapper.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 33630f2a2b26..4c53c3a5afd0 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -345,7 +345,7 @@ stdenv'.mkDerivation (finalAttrs: {
       mv $out/Blender.app $out/Applications
     ''
     + ''
-      buildPythonPath "$pythonPath"
+      buildPythonPath "''${pythonPath[*]}"
       wrapProgram $blenderExecutable \
         --prefix PATH : $program_PATH \
         --prefix PYTHONPATH : "$program_PYTHONPATH" \
diff --git a/pkgs/by-name/bl/blender/wrapper.nix b/pkgs/by-name/bl/blender/wrapper.nix
index 5606de21aeb8..5a7ede86a46e 100644
--- a/pkgs/by-name/bl/blender/wrapper.nix
+++ b/pkgs/by-name/bl/blender/wrapper.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r $src/share/doc $out/share
     cp -r $src/share/icons $out/share
 
-    buildPythonPath "$pythonPath"
+    buildPythonPath "''${pythonPath[*]}"
 
     makeWrapper ${blender}/bin/blender $out/bin/${finalAttrs.finalPackage.pname} \
       --prefix PATH : $program_PATH \
