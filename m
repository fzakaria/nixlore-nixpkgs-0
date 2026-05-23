From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] zoom: enable `strictDeps`
Date: Sat, 23 May 2026 23:00:50 +0000
Message-ID: <523480.patch.145bc241988f@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/145bc241988f175f4b952b57e394396dfd86852f
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoom/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index 55a78816a884..7db0c9afc18f 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -11,6 +11,7 @@
   libx11,
   libsm,
   libice,
+  which,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,8 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8pZ/HAVV341K6QRDUC0UzzO2rGW2AvSZ++Pp445V27w=";
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     perl
+    which
+  ];
+
+  buildInputs = [
     expat
     fontconfig
     freetype
@@ -34,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrender
   ];
 
+  strictDeps = true;
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
