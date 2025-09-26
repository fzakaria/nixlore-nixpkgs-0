From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] love: fix X11 dependencies to use xorg namespace
Date: Fri, 26 Sep 2025 09:32:55 +0000
Message-ID: <446288.patch.3af4b33154c0@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/3af4b33154c058dfed0cca49db2a26c971ade309
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 71ea9517ebaf..6ee33d2693e6 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -20,11 +20,7 @@
   lua5_1,
   libGL,
   libGLU,
-  libX11,
-  libXext,
-  libXrandr,
-  libXi,
-  libXcursor,
+  xorg,
 }:
 
 stdenv.mkDerivation rec {
@@ -63,11 +59,11 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.isLinux [
     libGL
     libGLU
-    libX11
-    libXext
-    libXrandr
-    libXi
-    libXcursor
+    xorg.libX11
+    xorg.libXext
+    xorg.libXrandr
+    xorg.libXi
+    xorg.libXcursor
   ];
 
   cmakeFlags = [
