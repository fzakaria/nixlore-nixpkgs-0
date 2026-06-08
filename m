From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moltengamepad: unstable-2016-05-04 -> 1.2.1
Date: Mon, 08 Jun 2026 14:39:31 +0000
Message-ID: <529555.patch.217c4577228a@nixpkgs.nixlore.dev>
In-Reply-To: <529555@nixpkgs.nixlore.dev>
References: <529555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529555/commits/217c4577228a41fe9b958c337961213e5c5a2ed8
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/mo/moltengamepad/package.nix | 46 ++++++++++++++++-------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mo/moltengamepad/package.nix b/pkgs/by-name/mo/moltengamepad/package.nix
index 591845a5f111..e8cd256e0d52 100644
--- a/pkgs/by-name/mo/moltengamepad/package.nix
+++ b/pkgs/by-name/mo/moltengamepad/package.nix
@@ -3,36 +3,55 @@
   stdenv,
   fetchFromGitHub,
   udev,
+  go-md2man,
+  linuxHeaders,
+  installShellFiles,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "moltengamepad";
-  version = "unstable-2016-05-04";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "jgeumlek";
     repo = "MoltenGamepad";
-    rev = "6656357964c22be97227fc5353b53c6ab1e69929";
-    sha256 = "05cpxfzxgm86kxx0a9f76bshjwpz9w1g8bn30ib1i5a3fv7bmirl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pfUx5wUkXcshHvBoD47ZRHfJPGHPSzz72H3WBIauFw0=";
   };
 
-  hardeningDisable = [ "format" ];
+  postPatch = ''
+    # https://github.com/jgeumlek/MoltenGamepad/pull/99
+    sed -e '16i#include <memory>' -i source/core/uinput.h
+    sed -e '8i#include <string>' -i source/core/udev.h
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
 
+  nativeBuildInputs = [
+    go-md2man
+    installShellFiles
+  ];
   buildInputs = [ udev ];
 
-  buildPhase = ''
-    make
+  preBuild = ''
+    make eventlists INPUT_HEADER=${linuxHeaders}/include/linux/input-event-codes.h
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp moltengamepad $out/bin
-  '';
+    runHook preInstall
 
-  patchPhase = ''
-    sed -i -e '159d;161d;472d;473d;474d;475d' source/eventlists/key_list.cpp
+    installBin moltengamepad
+    installManPage documentation/moltengamepad.1
+
+    runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/jgeumlek/MoltenGamepad";
     description = "Flexible Linux input device translator, geared for gamepads";
@@ -40,5 +59,4 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
   };
-
-}
+})
