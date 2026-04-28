From: "Tomoaki Kawada" <kawada@kmckk.co.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] glib: disable sysprof on Windows
Date: Tue, 28 Apr 2026 06:56:32 +0000
Message-ID: <514333.patch.5a3c78f3014c@nixpkgs.nixlore.dev>
In-Reply-To: <514333@nixpkgs.nixlore.dev>
References: <514333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514333/commits/5a3c78f3014cfed39a81097bf42f3adf87051dbf
X-GitHub-Login: kawadakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libsysprof-capture does not build on Windows hosts in nixpkgs.
---
 pkgs/by-name/gl/glib/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index bda47189cd2f..0bb1b8f3adbe 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     finalAttrs.setupHook
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isFreeBSD) [
+  ++ lib.optionals (!stdenv.hostPlatform.isFreeBSD && !stdenv.hostPlatform.isWindows) [
     libsysprof-capture
   ]
   ++ [
@@ -237,6 +237,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
     "-Dxattr=false"
     "-Dsysprof=disabled" # sysprof-capture does not build on FreeBSD
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isWindows [
+    "-Dsysprof=disabled" # sysprof-capture does not build on Windows
   ];
 
   env = {
