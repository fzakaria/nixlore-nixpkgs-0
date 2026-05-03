From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] asl: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:23:04 +0000
Message-ID: <516135.patch.aed54413bfb0@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/aed54413bfb0e15ea0f54566a0473b25c5f2d17d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asl/package.nix b/pkgs/by-name/as/asl/package.nix
index d8696bc13cf4..68da0a75fc9f 100644
--- a/pkgs/by-name/as/asl/package.nix
+++ b/pkgs/by-name/as/asl/package.nix
@@ -30,10 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch =
     lib.optionalString (!buildDocs) ''
-      substituteInPlace Makefile --replace "all: binaries docs" "all: binaries"
+      substituteInPlace Makefile --replace-fail "all: binaries docs" "all: binaries"
     ''
     + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
-      substituteInPlace sysdefs.h --replace "x86_64" "aarch64"
+      substituteInPlace sysdefs.h --replace-fail "x86_64" "aarch64"
     '';
 
   dontConfigure = true;
