From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: Include nasm only when targeting x86 arch
Date: Sun, 29 Nov 2026 21:52:46 +0000
Message-ID: <595247.patch.d45238c5cafe@nixpkgs.nixlore.dev>
In-Reply-To: <595247@nixpkgs.nixlore.dev>
References: <595247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595247/commits/d45238c5cafe890b8cb76539a6b0ac8c8bad1d40
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler. diffoscopeMinimal on aarch64-linux found no difference in the build results between it
being available vs unavailable.
---
 pkgs/by-name/x2/x265/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 4e0f9c739c7d..d26e0bd2650b 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -88,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
     nasm
   ];
 
