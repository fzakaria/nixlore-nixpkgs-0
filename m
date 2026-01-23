From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtsm: 4.0.2 -> 4.4.1
Date: Fri, 23 Jan 2026 21:54:57 +0000
Message-ID: <483196.patch.aafdb39c9bb7@nixpkgs.nixlore.dev>
In-Reply-To: <483196@nixpkgs.nixlore.dev>
References: <483196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483196/commits/aafdb39c9bb7cb2145465907e6a71443078f64cb
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtsm/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libtsm/package.nix b/pkgs/by-name/li/libtsm/package.nix
index 9e7877e18f15..583d921fe253 100644
--- a/pkgs/by-name/li/libtsm/package.nix
+++ b/pkgs/by-name/li/libtsm/package.nix
@@ -1,27 +1,31 @@
 {
-  lib,
-  stdenv,
+  check,
   fetchFromGitHub,
+  lib,
   libxkbcommon,
+  meson,
+  ninja,
   pkg-config,
-  cmake,
+  stdenv,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libtsm";
-  version = "4.0.2-unstable-2023-12-24";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
-    owner = "Aetf";
+    owner = "kmscon";
     repo = "libtsm";
-    rev = "69922bde02c7af83b4d48a414cc6036af7388626";
-    sha256 = "sha256-Rug3OWSbbiIivItULPNNptClIZ/PrXdQeUypAAxrUY8=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-8db/amwcV1a5Ho0dymQxKtOFsTN6nLUnwSobuAowSwk=";
   };
 
   buildInputs = [ libxkbcommon ];
 
   nativeBuildInputs = [
-    cmake
+    check
+    meson
+    ninja
     pkg-config
   ];
 
@@ -29,7 +33,7 @@ stdenv.mkDerivation {
     description = "Terminal-emulator State Machine";
     homepage = "https://www.freedesktop.org/wiki/Software/kmscon/libtsm/";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ gaelj ];
     platforms = lib.platforms.linux;
   };
-}
+})
