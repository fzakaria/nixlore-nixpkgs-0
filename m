From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memento: 1.7.0 -> 2.0.0
Date: Sun, 14 Jun 2026 18:49:42 +0000
Message-ID: <531748.patch.567aa1a2c419@nixpkgs.nixlore.dev>
In-Reply-To: <531748@nixpkgs.nixlore.dev>
References: <531748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531748/commits/567aa1a2c41962f0d1117740b426e33687d95f85
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

       > -- Could NOT find Qt6LinguistTools (missing: Qt6LinguistTools_DIR)
       > CMake Error at CMakeLists.txt:169 (find_package):
       >   Found package configuration file:
---
 pkgs/by-name/me/memento/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/memento/package.nix b/pkgs/by-name/me/memento/package.nix
index d36c21ac3bca..04f409ab7555 100644
--- a/pkgs/by-name/me/memento/package.nix
+++ b/pkgs/by-name/me/memento/package.nix
@@ -42,31 +42,38 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "memento";
-  version = "1.7.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "ripose-jp";
     repo = "Memento";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6ipzorykt9GoGTHTTLCyDf7vXx9mT5AITKA9pyQ3GwI=";
+    hash = "sha256-Mg6Gxy8FwqNjE9m4uOQnEY95PZJSQllDBU2KnS8UOHE=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail $'\tQml\n' $'\tQml\n\tQmlPrivate\n'
+  '';
+
   cmakeFlags = [
-    (lib.cmakeBool "SYSTEM_QCORO" true)
-    (lib.cmakeBool "SYSTEM_MOCR" true)
+    (lib.cmakeBool "MEMENTO_SYSTEM_QCORO" true)
+    (lib.cmakeBool "MEMENTO_SYSTEM_MOCR" true)
   ]
   ++ lib.optionals withOcr [
-    (lib.cmakeBool "OCR_SUPPORT" true)
+    (lib.cmakeBool "MEMENTO_OCR_SUPPORT" true)
   ];
 
   nativeBuildInputs = [
     cmake
     makeWrapper
+    qt6Packages.qttools
     qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
     qt6Packages.qtbase
+    qt6Packages.qtdeclarative
     qt6Packages.qtsvg
     qt6Packages.qtwayland
     sqlite
