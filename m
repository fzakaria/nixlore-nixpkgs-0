From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backgroundremover: 0.3.0 -> 0.3.4
Date: Thu, 16 Oct 2025 13:53:24 +0000
Message-ID: <452603.patch.9257bf16b9aa@nixpkgs.nixlore.dev>
In-Reply-To: <452603@nixpkgs.nixlore.dev>
References: <452603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452603/commits/9257bf16b9aaaf9c5242b618749be813e97f67c6
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ba/backgroundremover/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/backgroundremover/package.nix b/pkgs/by-name/ba/backgroundremover/package.nix
index 37dbc1ff7f45..6b59dea21ab1 100644
--- a/pkgs/by-name/ba/backgroundremover/package.nix
+++ b/pkgs/by-name/ba/backgroundremover/package.nix
@@ -5,13 +5,14 @@
   fetchFromGitHub,
   fetchurl,
   gitUpdater,
+  imagemagick,
 }:
 
 let
   p = python3.pkgs;
   self = p.buildPythonApplication rec {
     pname = "backgroundremover";
-    version = "0.3.0";
+    version = "0.3.4";
     pyproject = true;
 
     build-system = [
@@ -21,8 +22,8 @@ let
     src = fetchFromGitHub {
       owner = "nadermx";
       repo = "backgroundremover";
-      rev = "v${version}";
-      hash = "sha256-fWazMDjc+EoXvO7Iq+zwtJaMEU64ajpO6JtlvU5T0nc=";
+      tag = "v${version}";
+      hash = "sha256-7C31wlokX3M4csZ4ZbOqxowQvh8DMQJJcENKgQWNTa8=";
     };
 
     models = runCommand "background-remover-models" { } ''
@@ -36,9 +37,6 @@ let
       rm -rf *dist
       substituteInPlace backgroundremover/bg.py backgroundremover/u2net/detect.py \
         --replace-fail 'os.path.expanduser(os.path.join("~", ".u2net", model_name + ".pth"))' "os.path.join(\"$models\", model_name + \".pth\")"
-
-      substituteInPlace backgroundremover/bg.py \
-        --replace-fail 'import moviepy.editor' 'import moviepy'
     '';
 
     pythonRelaxDeps = [
@@ -87,11 +85,15 @@ let
           in
           runCommand "backgroundremover-image-test.png"
             {
-              buildInputs = [ self ];
+              buildInputs = [
+                self
+                imagemagick
+              ];
             }
             ''
+              convert ${demoImage} input.png
               export NUMBA_CACHE_DIR=$(mktemp -d)
-              backgroundremover -i ${demoImage} -o $out
+              backgroundremover -i input.png -o $out
             '';
       };
       updateScript = gitUpdater { rev-prefix = "v"; };
