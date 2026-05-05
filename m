From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/93] cairo: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:31 +0000
Message-ID: <516961.patch.d5e42408bd35@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/d5e42408bd35c89368155b6cf19a8bb7b569c4d6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cairo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index 163a15c9bfca..cf33f23bf6ab 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -30,7 +30,7 @@ in
 stdenv.mkDerivation (
   finalAttrs:
   let
-    inherit (finalAttrs) pname version;
+    inherit (finalAttrs) version;
   in
   {
     pname = "cairo";
@@ -39,7 +39,7 @@ stdenv.mkDerivation (
     src = fetchurl {
       url = "https://cairographics.org/${
         if lib.mod (builtins.fromJSON (lib.versions.minor version)) 2 == 0 then "releases" else "snapshots"
-      }/${pname}-${version}.tar.xz";
+      }/cairo-${version}.tar.xz";
       hash = "sha256-RF7YIIpuSCPeEianTKMZ02AOg/Y2n5mxQmUAZZnDLMs=";
     };
 
