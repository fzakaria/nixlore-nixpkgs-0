From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rmlint: simplify dep filtering
Date: Tue, 09 Jun 2026 14:19:29 +0000
Message-ID: <529961.patch.752114cb27d4@nixpkgs.nixlore.dev>
In-Reply-To: <529961@nixpkgs.nixlore.dev>
References: <529961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529961/commits/752114cb27d4ca0f7523277beb3fa932dd07921b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmlint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
index 0e2d45a24812..e6840f4ec07a 100644
--- a/pkgs/by-name/rm/rmlint/package.nix
+++ b/pkgs/by-name/rm/rmlint/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     python3.pkgs.pygobject3
   ]
-  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
+  ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
     elfutils
   ];
 
