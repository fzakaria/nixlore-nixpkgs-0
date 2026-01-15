From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spatialite-tools: add -lm to fix build with GCC 15
Date: Thu, 15 Jan 2026 09:14:34 +0000
Message-ID: <480305.patch.ddb9270a272d@nixpkgs.nixlore.dev>
In-Reply-To: <480305@nixpkgs.nixlore.dev>
References: <480305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480305/commits/ddb9270a272d98ff9f8dbf085386f64b70a1e808
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spatialite-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spatialite-tools/package.nix b/pkgs/by-name/sp/spatialite-tools/package.nix
index e7fd11efae7e..bd1bc0bacd45 100644
--- a/pkgs/by-name/sp/spatialite-tools/package.nix
+++ b/pkgs/by-name/sp/spatialite-tools/package.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
 
   env = {
     NIX_LDFLAGS = toString [
+      "-lm"
       "-lxml2"
       (lib.optionalString stdenv.hostPlatform.isDarwin "-liconv")
     ];
