From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbdd: unstable-2021-04-26 -> 0.7.1; adopted
Date: Wed, 17 Dec 2025 04:19:10 +0000
Message-ID: <471552.patch.27c680bf1ff4@nixpkgs.nixlore.dev>
In-Reply-To: <471552@nixpkgs.nixlore.dev>
References: <471552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471552/commits/27c680bf1ff4b94a78a6f26742d8a318854a8956
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbdd/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/kb/kbdd/package.nix b/pkgs/by-name/kb/kbdd/package.nix
index 55278a459455..a16f2df963b7 100644
--- a/pkgs/by-name/kb/kbdd/package.nix
+++ b/pkgs/by-name/kb/kbdd/package.nix
@@ -5,18 +5,19 @@
   pkg-config,
   dbus-glib,
   autoreconfHook,
-  xorg,
+  libX11,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kbdd";
-  version = "unstable-2021-04-26";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "qnikst";
     repo = "kbdd";
-    rev = "3145099e1fbbe65b27678be72465aaa5b5872874";
-    sha256 = "1gzcjnflgdqnjgphiqpzwbcx60hm0h2cprncm7i8xca3ln5q6ba1";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hl8zrF5aegVUQtLjf0FTacp4t3pcb2pJn5y0lV85eGI=";
   };
 
   nativeBuildInputs = [
@@ -24,16 +25,18 @@ stdenv.mkDerivation {
     pkg-config
   ];
   buildInputs = [
-    xorg.libX11
+    libX11
     dbus-glib
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Simple daemon and library to make per window layout using XKB";
     homepage = "https://github.com/qnikst/kbdd";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ chillcicada ];
     mainProgram = "kbdd";
   };
-}
+})
