From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croaring: Add `updateScript` for automatic updates
Date: Fri, 02 Oct 2026 15:03:21 +0000
Message-ID: <569477.patch.f6b2644c3bdb@nixpkgs.nixlore.dev>
In-Reply-To: <569477@nixpkgs.nixlore.dev>
References: <569477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569477/commits/f6b2644c3bdbe32db70e5638ef5002a1732c81c7
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croaring/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cr/croaring/package.nix b/pkgs/by-name/cr/croaring/package.nix
index 7bde08508c2e..9ed33e877bc5 100644
--- a/pkgs/by-name/cr/croaring/package.nix
+++ b/pkgs/by-name/cr/croaring/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   cmocka,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [ (lib.cmakeBool "ROARING_USE_CPM" false) ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Compressed bitset library for C and C++";
     homepage = "https://roaringbitmap.org";
