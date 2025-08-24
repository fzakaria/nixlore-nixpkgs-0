From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmind: 25.04.03523-202505300040 -> 25.07.03033-202507241842
Date: Sun, 24 Aug 2025 09:12:58 +0000
Message-ID: <436411.patch.3bac06a772c2@nixpkgs.nixlore.dev>
In-Reply-To: <436411@nixpkgs.nixlore.dev>
References: <436411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436411/commits/3bac06a772c23491d517c4a589280da7a817e703
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmind/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xm/xmind/package.nix b/pkgs/by-name/xm/xmind/package.nix
index b8b566917a60..fa05346abf4e 100644
--- a/pkgs/by-name/xm/xmind/package.nix
+++ b/pkgs/by-name/xm/xmind/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmind";
-  version = "25.04.03523-202505300040";
+  version = "25.07.03033-202507241842";
 
   src = fetchurl {
     url = "https://dl3.xmind.app/Xmind-for-Linux-amd64bit-${finalAttrs.version}.deb";
-    hash = "sha256-0Z6ygpIhu32pyXH2q0QE1oBu+SD7U8T0rFBk2icnoeM=";
+    hash = "sha256-ZD5sFILeMgyO+jV+oArGqqDogW33JE8y49KkclEUHzE=";
   };
 
   nativeBuildInputs = [
@@ -70,9 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    substituteInPlace usr/share/applications/xmind.desktop \
+      --replace-fail "/opt/Xmind/xmind" "xmind"
     cp -r usr $out
-    substituteInPlace $out/share/applications/xmind.desktop \
-      --replace-fail "/opt/Xmind/xmind" "/opt/Xmind/"
     mkdir -p $out/opt $out/bin
     cp -r opt/Xmind $out/opt/xmind
     ln -s $out/opt/xmind/xmind $out/bin/xmind
