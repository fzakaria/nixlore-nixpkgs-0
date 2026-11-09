From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] lilv: use finalAttrs
Date: Mon, 09 Nov 2026 16:53:26 +0000
Message-ID: <585575.patch.675a41356a61@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/675a41356a617e1eb56dcb7e739c1d107362d740
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilv/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lilv/package.nix b/pkgs/by-name/li/lilv/package.nix
index 79e60945b8f4..a1c2b4538409 100644
--- a/pkgs/by-name/li/lilv/package.nix
+++ b/pkgs/by-name/li/lilv/package.nix
@@ -17,7 +17,7 @@
   pipewire,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lilv";
   version = "0.28.0";
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "https://download.drobilla.net/lilv-${version}.tar.xz";
+    url = "https://download.drobilla.net/lilv-${finalAttrs.version}.tar.xz";
     hash = "sha256-jctwrbXPByM1EVprCR9BE3EL3HOrqtqj+enB5VlXsUk=";
   };
 
@@ -80,10 +80,10 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "http://drobilla.net/software/lilv";
-    changelog = "https://gitlab.com/lv2/lilv/-/blob/v${version}/NEWS";
+    changelog = "https://gitlab.com/lv2/lilv/-/blob/v${finalAttrs.version}/NEWS";
     description = "C library to make the use of LV2 plugins";
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
