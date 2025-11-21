From: "Vince Liem" <vincepaul.liem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] progress-tracker: 1.6 -> 1.7.2
Date: Fri, 21 Nov 2025 10:57:17 +0000
Message-ID: <463715.patch.34eb02840ff7@nixpkgs.nixlore.dev>
In-Reply-To: <463715@nixpkgs.nixlore.dev>
References: <463715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463715/commits/34eb02840ff795726f85bac0ed5250a88e3e338f
X-GitHub-Login: veighnsche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/progress-tracker/package.nix | 25 ++++++++++----------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/progress-tracker/package.nix b/pkgs/by-name/pr/progress-tracker/package.nix
index f67d334d5440..45b7be217179 100644
--- a/pkgs/by-name/pr/progress-tracker/package.nix
+++ b/pkgs/by-name/pr/progress-tracker/package.nix
@@ -10,22 +10,27 @@
   stdenv,
   tinyxml-2,
   wrapGAppsHook4,
+  gettext,
+  libuuid,
+  spdlog,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "progress-tracker";
-  version = "1.6";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "smolBlackCat";
     repo = "progress-tracker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uUw3+BJWRoCT1VH27SZBEBRsEbbpaP4IahKonfSOyeM=";
+    fetchSubmodules = true;
+    hash = "sha256-RIguUto0ADAT9OJ+gBf/JBpAiDn1DX9NBuGmDJYJn+Q=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
     wrapGAppsHook4
+    gettext
   ];
 
   buildInputs = [
@@ -34,18 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     pcre2
     tinyxml-2
+    spdlog
+    libuuid
   ];
 
-  postPatch = ''
-    substituteInPlace src/CMakeLists.txt \
-      --replace-fail "/usr/bin/" "${placeholder "out"}/bin/"
-
-    substituteInPlace po/CMakeLists.txt \
-      --replace-fail "/usr/share/" "${placeholder "out"}/share/"
-
-    substituteInPlace data/CMakeLists.txt \
-      --replace-fail "/usr/share/" "${placeholder "out"}/share/"
-  '';
+  cmakeFlags = [
+    "-DDEVELOPMENT=OFF"
+    "-DBUILD_APP=ON"
+  ];
 
   meta = {
     description = "Simple kanban-style task organiser";
