From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ppsspp: use --replace-fail
Date: Thu, 10 Dec 2026 00:00:35 +0000
Message-ID: <600103.patch.2442068d3ffa@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103/commits/2442068d3ffac92de49ffcfc67abe3b45ea533cb
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index da6a407edcd2..4378c6d0b233 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -43,8 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace git-version.cmake --replace unknown ${finalAttrs.src.rev}
-    substituteInPlace UI/NativeApp.cpp --replace /usr/share $out/share
+    substituteInPlace git-version.cmake --replace-fail unknown ${finalAttrs.src.rev}
+    substituteInPlace UI/NativeApp.cpp --replace-fail /usr/share $out/share
   '';
 
   nativeBuildInputs = [
