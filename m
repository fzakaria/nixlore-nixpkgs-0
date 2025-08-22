From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] jansson: nit - more precision when replacing in .cmake
Date: Fri, 22 Aug 2025 22:44:11 +0000
Message-ID: <436007.patch.b90a8d5d1d2f@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/b90a8d5d1d2f73d29100a5f95a9e8b100ee7db72
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jansson/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jansson/package.nix b/pkgs/by-name/ja/jansson/package.nix
index c949486def69..1478f46feae7 100644
--- a/pkgs/by-name/ja/jansson/package.nix
+++ b/pkgs/by-name/ja/jansson/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     # Incorrectly references the dev output, libjansson.so is in out
     substituteInPlace $dev/lib/cmake/jansson/janssonTargets-release.cmake \
-      --replace-fail "\''${_IMPORT_PREFIX}" "$out"
+      --replace-fail "\''${_IMPORT_PREFIX}/lib" "$out/lib"
   '';
 
   passthru = {
