From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rav1e: Include nasm only when targeting x86 arch
Date: Sun, 29 Nov 2026 21:30:15 +0000
Message-ID: <595235.patch.39223df5222a@nixpkgs.nixlore.dev>
In-Reply-To: <595235@nixpkgs.nixlore.dev>
References: <595235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595235/commits/39223df5222a3d5ed7b3d944e9cf3280541d1011
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler. diffoscopeMinimal on aarch64-linux found no real difference in the build results between it
being available vs unavailable.
---
 pkgs/by-name/ra/rav1e/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
index 629f88080f07..a2720527e3ad 100644
--- a/pkgs/by-name/ra/rav1e/package.nix
+++ b/pkgs/by-name/ra/rav1e/package.nix
@@ -26,6 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cargo-c
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
     nasm
   ];
 
