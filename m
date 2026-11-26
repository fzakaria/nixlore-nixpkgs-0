From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bore: use finalAttrs
Date: Thu, 26 Nov 2026 15:27:17 +0000
Message-ID: <593689.patch.d4fd11f61e0f@nixpkgs.nixlore.dev>
In-Reply-To: <593689@nixpkgs.nixlore.dev>
References: <593689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593689/commits/d4fd11f61e0f44c6913f8caa09fe9e17635b2eb2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bore/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/bore/package.nix b/pkgs/by-name/bo/bore/package.nix
index 09eef10efb56..3e8068594260 100644
--- a/pkgs/by-name/bo/bore/package.nix
+++ b/pkgs/by-name/bo/bore/package.nix
@@ -6,21 +6,21 @@
   installShellFiles,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bore";
   version = "0.4.1";
 
   src = fetchFromBitbucket {
     owner = "delan";
     repo = "nonymous";
-    rev = "${pname}-${version}";
+    rev = "bore-${finalAttrs.version}";
     hash = "sha256-qYFRUWSMy6xkBjHp+Y2hS+GWzsCGtbBnJvKh0E63trk=";
   };
 
   cargoHash = "sha256-6uIqvX50XoWCPQ8u38rUdi4LwtMTBcNuefNmzGY+vLU=";
   cargoBuildFlags = [
     "-p"
-    pname
+    "bore"
   ];
 
   # error[E0793]: reference to packed field is unaligned
@@ -57,4 +57,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "bore";
     broken = stdenv.hostPlatform.isDarwin; # bindgen fails on: "in6_addr_union_(...)" is not a valid Ident
   };
-}
+})
