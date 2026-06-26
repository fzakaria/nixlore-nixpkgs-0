From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ostinato: use finalAttrs and enable strictDeps
Date: Fri, 26 Jun 2026 17:21:26 +0000
Message-ID: <535747.patch.514cce26ef67@nixpkgs.nixlore.dev>
In-Reply-To: <535747@nixpkgs.nixlore.dev>
References: <535747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535747/commits/514cce26ef677decc6dafb2ff6b70274b2c7e0d7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch fetchers to hash/tag, and add qtscript and protobuf to
nativeBuildInputs so qmake and protoc remain available under
strictDeps.

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/os/ostinato/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/os/ostinato/package.nix b/pkgs/by-name/os/ostinato/package.nix
index a2940e3f4a41..c7bae24b536b 100644
--- a/pkgs/by-name/os/ostinato/package.nix
+++ b/pkgs/by-name/os/ostinato/package.nix
@@ -19,18 +19,21 @@ let
 
   ostinatoIcon = fetchurl {
     url = "https://ostinato.org/images/site-logo.png";
-    sha256 = "f5c067823f2934e4d358d76f65a343efd69ad783a7aeabd7ab4ce3cd03490d70";
+    hash = "sha256-9cBngj8pNOTTWNdvZaND79aa14OnrqvXq0zjzQNJDXA=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ostinato";
   version = "1.3.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "pstavirs";
     repo = "ostinato";
-    rev = "v${version}";
-    sha256 = "sha256-/fPUxGeh5Cc3rb+1mR0chkiFPw5m+O6KtWDvzLn0iYo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/fPUxGeh5Cc3rb+1mR0chkiFPw5m+O6KtWDvzLn0iYo=";
   };
 
   buildInputs = [
@@ -45,6 +48,8 @@ stdenv.mkDerivation rec {
     copyDesktopItems
     qt5.qmake
     qt5.wrapQtAppsHook
+    qt5.qtscript
+    protobuf
   ];
 
   patches = [ ./drone_ini.patch ];
@@ -91,4 +96,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ rick68 ];
     platforms = with lib.platforms; linux ++ darwin ++ cygwin;
   };
-}
+})
