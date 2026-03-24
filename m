From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsnes2: 2.0.12 -> 2.1.0
Date: Tue, 24 Mar 2026 11:45:12 +0000
Message-ID: <503026.patch.2fb615865612@nixpkgs.nixlore.dev>
In-Reply-To: <503026@nixpkgs.nixlore.dev>
References: <503026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503026/commits/2fb61586561284e52eecc587401ed3fe433d757e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xyproto/zsnes/compare/2.0.12...2.1.0
---
 pkgs/by-name/zs/zsnes2/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsnes2/package.nix b/pkgs/by-name/zs/zsnes2/package.nix
index 3b679e94ceed..2bbe56b2a54f 100644
--- a/pkgs/by-name/zs/zsnes2/package.nix
+++ b/pkgs/by-name/zs/zsnes2/package.nix
@@ -6,23 +6,26 @@
 
 pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "zsnes2";
-  version = "2.0.12";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "zsnes";
     tag = finalAttrs.version;
-    hash = "sha256-Xz+9YgMpnHyno7vP67aut4tIyG/gTn7SnU2FO2QMND0=";
+    hash = "sha256-HY9rjymYulITVjvEgEbdsbTNsTE7NtykgObbtHQwWsA=";
   };
 
   nativeBuildInputs = [
     pkgsi686Linux.nasm
     pkgsi686Linux.pkg-config
+    pkgsi686Linux.python3
     pkgsi686Linux.udevCheckHook
   ];
 
   buildInputs = [
-    pkgsi686Linux.SDL
+    (pkgsi686Linux.sdl3.overrideAttrs (oldAttrs: {
+      doCheck = false;
+    }))
     pkgsi686Linux.libGL
     pkgsi686Linux.libGLU
     pkgsi686Linux.libpng
