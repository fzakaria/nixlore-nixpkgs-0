From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taisei: fix gamemode support
Date: Tue, 26 Aug 2025 15:17:08 +0000
Message-ID: <437146.patch.c07dda5631fc@nixpkgs.nixlore.dev>
In-Reply-To: <437146@nixpkgs.nixlore.dev>
References: <437146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437146/commits/c07dda5631fc056395a441d5b71900540b4d84e1
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taisei/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
index 10abb09c8c0f..cf60561951d0 100644
--- a/pkgs/by-name/ta/taisei/package.nix
+++ b/pkgs/by-name/ta/taisei/package.nix
@@ -12,6 +12,7 @@
   openssl,
   gamemode,
   shaderc,
+  makeWrapper,
   # Runtime depends
   glfw,
   sdl3,
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.python
     python3Packages.zstandard
     shaderc
+    makeWrapper
   ];
 
   buildInputs = [
@@ -81,6 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs .
   '';
 
+  postInstall = lib.optionalString gamemodeSupport ''
+    wrapProgram $out/bin/taisei \
+      --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ gamemode ]}
+  '';
+
   strictDeps = true;
 
   meta = {
