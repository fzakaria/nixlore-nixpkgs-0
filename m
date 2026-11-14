From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] mealie: fix build
Date: Sat, 14 Nov 2026 16:29:34 +0000
Message-ID: <588260.patch.d4a1557381ce@nixpkgs.nixlore.dev>
In-Reply-To: <588260@nixpkgs.nixlore.dev>
References: <588260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588260/commits/d4a1557381cea7873f85271822300843c3484b09
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b70b2f308d8b83a1cdd71588695bbc0f256ff4c5)
---
 pkgs/by-name/me/mealie/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index f7d1a6b76251..9597d26dea0c 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -32,7 +32,7 @@ let
   frontend = stdenv.mkDerivation (finalAttrs: {
     name = "mealie-frontend";
     inherit version src;
-    sourceRoot = "${src.name}/frontend";
+    sourceRoot = "${finalAttrs.src.name}/frontend";
 
     __structuredAttrs = true;
 
@@ -48,6 +48,7 @@ let
       pname = "mealie-frontend";
       inherit pnpm;
       inherit (finalAttrs) version src;
+      sourceRoot = "${finalAttrs.src.name}/frontend";
       fetcherVersion = 4;
       hash = "sha256-y5w6hI6T+QOxmy65rN44/0H18eqmoNXhUE1NL7NtpqY=";
     };
