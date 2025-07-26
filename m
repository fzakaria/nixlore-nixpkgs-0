From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmpdclient: fix cross compilation
Date: Sat, 26 Jul 2025 19:18:19 +0000
Message-ID: <428668.patch.2ad3a9394075@nixpkgs.nixlore.dev>
In-Reply-To: <428668@nixpkgs.nixlore.dev>
References: <428668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428668/commits/2ad3a9394075fe1b2679c39c6fd2902d3bd3f8b1
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmpdclient/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmpdclient/package.nix b/pkgs/by-name/li/libmpdclient/package.nix
index 7aec1677d894..27d18d8412d1 100644
--- a/pkgs/by-name/li/libmpdclient/package.nix
+++ b/pkgs/by-name/li/libmpdclient/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     check
   ];
 
-  mesonFlags = lib.optional finalAttrs.doCheck (lib.strings.mesonBool "test" true);
+  mesonFlags = [ (lib.strings.mesonBool "test" finalAttrs.finalPackage.doCheck) ];
 
   doCheck = true;
 
