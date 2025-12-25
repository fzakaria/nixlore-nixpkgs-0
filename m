From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Pacakges.matplotlib: fix old freetype mirror
Date: Thu, 25 Dec 2025 11:54:32 +0000
Message-ID: <474083.patch.739027fbf051@nixpkgs.nixlore.dev>
In-Reply-To: <474083@nixpkgs.nixlore.dev>
References: <474083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474083/commits/739027fbf05106e50bdabdf0bd3f05828c256ee3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Savannah mirror is broken for me, sourceforce serves the file with the same hash.
---
 pkgs/development/python-modules/matplotlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index fb984e1064c7..b8bc5d8da443 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -173,7 +173,7 @@ buildPythonPackage rec {
       doCheck = true;
       freetype = freetype.overrideAttrs (_: {
         src = fetchurl {
-          url = "mirror://savannah/freetype/freetype-old/freetype-2.6.1.tar.gz";
+          url = "mirror://sourceforge/freetype/freetype-2.6.1.tar.gz";
           hash = "sha256-Cjx9+9ptoej84pIy6OltmHq6u79x68jHVlnkEyw2cBQ=";
         };
         patches = [ ];
