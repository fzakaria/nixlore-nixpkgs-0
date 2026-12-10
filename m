From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ppsspp: use --replace-fail
Date: Thu, 10 Dec 2026 00:00:35 +0000
Message-ID: <600103.patch.9e640571e732@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103/commits/9e640571e7324effd1ad5dbcccd9970140b998eb
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index b7966a713afa..ec8d76cf6228 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -38,8 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace git-version.cmake --replace unknown ${finalAttrs.src.tag}
-    substituteInPlace UI/NativeApp.cpp --replace /usr/share $out/share
+    substituteInPlace git-version.cmake --replace-fail unknown ${finalAttrs.src.tag}
+    substituteInPlace UI/NativeApp.cpp --replace-fail /usr/share $out/share
   '';
 
   nativeBuildInputs = [
