From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skyscraper: 3.17.5 -> 3.18.0
Date: Mon, 15 Dec 2025 22:28:16 +0000
Message-ID: <471168.patch.129b08d7c0d0@nixpkgs.nixlore.dev>
In-Reply-To: <471168@nixpkgs.nixlore.dev>
References: <471168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471168/commits/129b08d7c0d00aea2be425285b50c050c1c64f23
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skyscraper/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sk/skyscraper/package.nix b/pkgs/by-name/sk/skyscraper/package.nix
index 00504c8d0281..ba5b02d99499 100644
--- a/pkgs/by-name/sk/skyscraper/package.nix
+++ b/pkgs/by-name/sk/skyscraper/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  qt5,
+  qt6,
+  mdbtools,
   p7zip,
   python3,
+  sqlite,
   installShellFiles,
 
   # Whether to compile with XDG support
@@ -14,24 +16,29 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "skyscraper";
-  version = "3.17.5";
+  version = "3.18.0";
 
   src = fetchFromGitHub {
     owner = "Gemba";
     repo = "skyscraper";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-JbU3enkzVUNOwJ4NuqIxAscvFShSCssj95W5nmSaO6c=";
+    hash = "sha256-z6Y5JUKvwxYgE7sdXvRNOsbUTON5i/DX1q9y4wRXixE=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
-    qt5.wrapQtAppsHook
-    qt5.qmake
+    qt6.wrapQtAppsHook
+    qt6.qmake
     installShellFiles
   ];
 
-  buildInputs = [ python3 ];
+  buildInputs = [
+    qt6.qtbase
+    mdbtools
+    sqlite
+    python3
+  ];
 
   postPatch = lib.optionalString enableXdg ''
     substituteInPlace skyscraper.pro --replace-fail "#DEFINES+=XDG" "DEFINES+=XDG"
@@ -45,6 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ p7zip ]})
     chmod +x $out/bin/*.py
+    sed -i '2i\\export PATH="${
+      lib.makeBinPath [
+        mdbtools
+        sqlite
+      ]
+    }:$PATH"' \
+      $out/bin/mdb2sqlite.sh
   '';
 
   env.PREFIX = placeholder "out";
