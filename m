From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pymol: msgpack -> msgpack-cxx
Date: Sun, 14 Sep 2025 21:48:57 +0000
Message-ID: <443007.patch.3572dd55e7ec@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007/commits/3572dd55e7ecf1404e57b2cb350e756894e81a86
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pymol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pymol/package.nix b/pkgs/by-name/py/pymol/package.nix
index fe5527d589ac..596482a0ea8e 100644
--- a/pkgs/by-name/py/pymol/package.nix
+++ b/pkgs/by-name/py/pymol/package.nix
@@ -13,7 +13,7 @@
   libxml2,
   freetype,
   mmtf-cpp,
-  msgpack,
+  msgpack-cxx,
   qt5,
 }:
 let
@@ -85,7 +85,7 @@ python3Packages.buildPythonApplication rec {
       --replace-fail '"cmake>=3.13.3",' ""
   '';
 
-  env.PREFIX_PATH = lib.optionalString (!stdenv.hostPlatform.isDarwin) "${msgpack}";
+  env.PREFIX_PATH = lib.optionalString (!stdenv.hostPlatform.isDarwin) "${msgpack-cxx}";
   build-system = [ python3Packages.setuptools ];
   dontUseCmakeConfigure = true;
 
@@ -105,7 +105,7 @@ python3Packages.buildPythonApplication rec {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     mmtf-cpp
-    msgpack
+    msgpack-cxx
   ];
 
   dependencies = with python3Packages; [
