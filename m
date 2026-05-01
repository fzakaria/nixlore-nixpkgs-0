From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mew: 1.0-unstable-2025-06-20 -> 1.0-unstable-2026-03-18
Date: Fri, 01 May 2026 19:35:54 +0000
Message-ID: <515581.patch.addfc1330e17@nixpkgs.nixlore.dev>
In-Reply-To: <515581@nixpkgs.nixlore.dev>
References: <515581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515581/commits/addfc1330e17dc1d129ae1c48e847367ddc75359
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to add a cflag to disable a compiler enforced rule.
---
 pkgs/by-name/me/mew/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
index ff3911fde990..e497d2a5f3e5 100644
--- a/pkgs/by-name/me/mew/package.nix
+++ b/pkgs/by-name/me/mew/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation {
   pname = "mew";
-  version = "1.0-unstable-2025-06-20";
+  version = "1.0-unstable-2026-03-18";
 
   src = fetchFromCodeberg {
     owner = "sewn";
     repo = "mew";
-    rev = "af6440da8fe6683cf0b873e0a98c293bf02c3447";
-    hash = "sha256-NbpYITHO81fnaDY0dtolaUBdRqQNKwHQz/lBQMOHM5c=";
+    rev = "98dea211e634ccc2f75b4dae09fc2705666c6322";
+    hash = "sha256-u0TBWPBOdXNYwuwn9U1xqJsUShyOz9MIP1CNozcxbzg=";
   };
 
   nativeBuildInputs = [
@@ -41,6 +41,8 @@ stdenv.mkDerivation {
   makeFlags = [
     # The PREFIX var is hardcoded in the makefile.
     "PREFIX=$(out)"
+    # Disables the incompatible-pointer-types build check.
+    "CFLAGS=-Wno-error=incompatible-pointer-types"
   ];
 
   postFixup = ''
