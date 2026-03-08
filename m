From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails: do not overwrite user provided tools
Date: Sun, 08 Mar 2026 18:05:47 +0000
Message-ID: <497974.patch.8932d2d9bff2@nixpkgs.nixlore.dev>
In-Reply-To: <497974@nixpkgs.nixlore.dev>
References: <497974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497974/commits/8932d2d9bff2af155a3c9ed5c91fae6013ec87be
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example when building a project with golang 1.26 we want to use the
user provoided compiler and not have to run wailts like:
  GOTOOLCHAIN=go1.26.0 wails build -compiler '${go_1_26}/bin/go'
---
 pkgs/by-name/wa/wails/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wails/package.nix b/pkgs/by-name/wa/wails/package.nix
index f8bf0042f5d9..e5a5be49d192 100644
--- a/pkgs/by-name/wa/wails/package.nix
+++ b/pkgs/by-name/wa/wails/package.nix
@@ -64,7 +64,7 @@ buildGoModule (finalAttrs: {
   # As Wails calls a compiler, certain apps and libraries need to be made available.
   postFixup = ''
     wrapProgram $out/bin/wails \
-      --prefix PATH : ${
+      --suffix PATH : ${
         lib.makeBinPath [
           pkg-config
           go
@@ -72,7 +72,7 @@ buildGoModule (finalAttrs: {
           nodejs
         ]
       } \
-      --prefix LD_LIBRARY_PATH : "${
+      --suffix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath (
           lib.optionals stdenv.hostPlatform.isLinux [
             gtk3
