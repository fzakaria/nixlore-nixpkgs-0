From: "Bakhtiyar Neyman" <bakhtiyarneyman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ntopng: 6.2 -> 6.6
Date: Sat, 14 Feb 2026 09:45:32 +0000
Message-ID: <490337.patch.65d934c5c145@nixpkgs.nixlore.dev>
In-Reply-To: <490337@nixpkgs.nixlore.dev>
References: <490337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490337/commits/65d934c5c1454ef3705d0d808242b0d347556253
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cmake to nativeBuildInputs, needed by the clickhouse-cpp submodule.

https://github.com/ntop/ntopng/blob/6.6/CHANGELOG.md
---
 pkgs/by-name/nt/ntopng/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntopng/package.nix b/pkgs/by-name/nt/ntopng/package.nix
index 7505e7ab4782..fad390040f40 100644
--- a/pkgs/by-name/nt/ntopng/package.nix
+++ b/pkgs/by-name/nt/ntopng/package.nix
@@ -23,17 +23,18 @@
   sqlite,
   which,
   zeromq,
+  cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntopng";
-  version = "6.2";
+  version = "6.6";
 
   src = fetchFromGitHub {
     owner = "ntop";
     repo = "ntopng";
     tag = finalAttrs.version;
-    hash = "sha256-8PG18mOV/6EcBpKt9kLyI40OLDnpnc2b4IUu9JbK/Co=";
+    hash = "sha256-BYJtsEuxmo6jzqCoC/A5vDAiFSGqy8XFyqooGDTZE40=";
     fetchSubmodules = true;
   };
 
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     git
     pkg-config
     which
+    cmake
   ];
 
   buildInputs = [
@@ -91,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r doc/README.geolocation.md "$out/share/ntopng/doc/"
   '';
 
+  dontUseCmakeConfigure = true;
   enableParallelBuilding = true;
 
   meta = {
