From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmsym: refactor
Date: Wed, 08 Oct 2025 14:41:56 +0000
Message-ID: <449952.patch.6226a2456aa5@nixpkgs.nixlore.dev>
In-Reply-To: <449952@nixpkgs.nixlore.dev>
References: <449952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449952/commits/6226a2456aa5a6c3a9a0a43e0270b4c7d3c0c23c
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* rm "with lib"
* use finalAttrs
* cleanup fetcher, use tag
---
 pkgs/by-name/li/libmsym/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libmsym/package.nix b/pkgs/by-name/li/libmsym/package.nix
index 4a767802c429..1cf0e1ce6666 100644
--- a/pkgs/by-name/li/libmsym/package.nix
+++ b/pkgs/by-name/li/libmsym/package.nix
@@ -5,14 +5,14 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libmsym";
   version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "mcodev31";
     repo = "libmsym";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "k+OEwrA/saupP/wX6Ii5My0vffiJ0X9xMCTrliMSMik=";
   };
 
@@ -20,11 +20,11 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
 
-  meta = with lib; {
+  meta = {
     description = "Molecular point group symmetry lib";
     homepage = "https://github.com/mcodev31/libmsym";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.sheepforce ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sheepforce ];
   };
-}
+})
