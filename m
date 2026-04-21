From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wml: 2.32.0 -> 2.32.0-unstable-2025-12-23
Date: Tue, 21 Apr 2026 08:05:57 +0000
Message-ID: <512017.patch.9f80ba35a0b7@nixpkgs.nixlore.dev>
In-Reply-To: <512017@nixpkgs.nixlore.dev>
References: <512017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512017/commits/9f80ba35a0b73fe9844bfa4bfd78627c69a1776f
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wml/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wm/wml/package.nix b/pkgs/by-name/wm/wml/package.nix
index a6d8d773549f..a2f0346c40c2 100644
--- a/pkgs/by-name/wm/wml/package.nix
+++ b/pkgs/by-name/wm/wml/package.nix
@@ -31,23 +31,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wml";
-  version = "2.32.0";
+  version = "2.32.0-unstable-2025-12-23";
 
   src = fetchFromGitHub {
     owner = "thewml";
     repo = "website-meta-language";
-    tag = "releases/wml-${finalAttrs.version}";
-    hash = "sha256-9ZiMGm0W2qS/7nL8NsmGBsuB5sNJvWuJaxE7CTdWo6s=";
+    rev = "de200ecef0b2a64553799b1d83dfa65580d0bc16";
+    hash = "sha256-okeDaCX4Pp5qVFfHmaz+keagX6vgzFTtGoiim/pW6IA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
-  # https://github.com/thewml/website-meta-language/commit/727806494dcb9d334ffb324aedbf6076e4796299
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'CMAKE_MINIMUM_REQUIRED(VERSION 3.0)' 'CMAKE_MINIMUM_REQUIRED(VERSION 3.15)'
-  '';
-
   nativeBuildInputs = [
     cmake
     lynx
@@ -77,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Offline HTML preprocessor";
     homepage = "https://www.shlomifish.org/open-source/projects/website-meta-language/";
     downloadPage = "https://github.com/thewml/website-meta-language/releases";
-    changelog = "https://github.com/thewml/website-meta-language/blob/${finalAttrs.src.tag}/src/ChangeLog";
+    changelog = "https://github.com/thewml/website-meta-language/blob/${finalAttrs.src.rev}/src/ChangeLog";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ prince213 ];
     mainProgram = "wml";
