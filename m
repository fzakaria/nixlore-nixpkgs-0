From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutecosmic: 0.2.0-unstable-2026-08-15 -> 0.2.0-unstable-2026-11-08
Date: Sun, 08 Nov 2026 22:55:36 +0000
Message-ID: <585166.patch.0cf468f364a6@nixpkgs.nixlore.dev>
In-Reply-To: <585166@nixpkgs.nixlore.dev>
References: <585166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585166/commits/0cf468f364a612e69ca17c6408295178db75a6b9
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/IgKh/cutecosmic/compare/5fa7c228ce04c5310c61dd975e940397711e3cef...707244c52a578d4766205ab4cdb03561cb5b306f
---
 pkgs/by-name/cu/cutecosmic/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
index 968cb227f87c..408ae96936d6 100644
--- a/pkgs/by-name/cu/cutecosmic/package.nix
+++ b/pkgs/by-name/cu/cutecosmic/package.nix
@@ -15,19 +15,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cutecosmic";
-  version = "0.2.0-unstable-2026-08-15";
+  version = "0.2.0-unstable-2026-11-08";
 
   src = fetchFromGitHub {
     owner = "IgKh";
     repo = "cutecosmic";
-    rev = "5fa7c228ce04c5310c61dd975e940397711e3cef";
-    hash = "sha256-OjoJ7z8HZmyrd7UTZJ3n1jqGRTSuN0PviOwHl5WwJZw=";
+    rev = "707244c52a578d4766205ab4cdb03561cb5b306f";
+    hash = "sha256-3/ILsK8PBKjRynZEiGWj6TfvPdXS2UUmnCWo+ZEJdIg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     sourceRoot = "${finalAttrs.src.name}/bindings";
-    hash = "sha256-WInS4yY43OlRzGLXYdXUlelzpm+sjBHiyfQNQ+IAM8M=";
+    hash = "sha256-vFShpb87LYOdPR0APgUL0M28nXWN9Gvmf2q45VKwSYA=";
   };
 
   cargoRoot = "bindings";
@@ -53,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace platformtheme/CMakeLists.txt \
       --replace-fail "\''${QT_INSTALL_PLUGINS}/platformthemes" \
       "${qt6.qtbase.qtPluginPrefix}/platformthemes"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "\''${QT_INSTALL_LIBS}/cutecosmic" \
+      "${builtins.placeholder "out"}/lib"
   '';
 
   passthru = {
