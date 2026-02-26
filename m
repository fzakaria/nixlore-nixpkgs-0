From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmlbird: modernize derivation
Date: Thu, 26 Feb 2026 02:48:26 +0000
Message-ID: <494220.patch.baf69af46e1d@nixpkgs.nixlore.dev>
In-Reply-To: <494220@nixpkgs.nixlore.dev>
References: <494220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494220/commits/baf69af46e1d53604ddf3a25cf38fb69e940e738
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlbird/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xm/xmlbird/package.nix b/pkgs/by-name/xm/xmlbird/package.nix
index 0e3d3d47a1c0..7112ab320ca3 100644
--- a/pkgs/by-name/xm/xmlbird/package.nix
+++ b/pkgs/by-name/xm/xmlbird/package.nix
@@ -9,13 +9,13 @@
   gobject-introspection,
 }:
 
-gccStdenv.mkDerivation rec {
+gccStdenv.mkDerivation (finalAttrs: {
   pname = "xmlbird";
   version = "1.2.15";
 
   src = fetchurl {
-    url = "https://birdfont.org/${pname}-releases/lib${pname}-${version}.tar.xz";
-    sha256 = "sha256-8GX4ijF+AxaGGFlSxRPOAoUezRG6592jOrifz/mWTRM=";
+    url = "https://birdfont.org/xmlbird-releases/libxmlbird-${finalAttrs.version}.tar.xz";
+    hash = "sha256-8GX4ijF+AxaGGFlSxRPOAoUezRG6592jOrifz/mWTRM=";
   };
 
   nativeBuildInputs = [
@@ -43,4 +43,4 @@ gccStdenv.mkDerivation rec {
     license = lib.licenses.lgpl3;
     maintainers = [ ];
   };
-}
+})
