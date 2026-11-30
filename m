From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-bg: Include nasm only when targeting x86 arch
Date: Mon, 30 Nov 2026 21:33:52 +0000
Message-ID: <595807.patch.09715aa890ea@nixpkgs.nixlore.dev>
In-Reply-To: <595807@nixpkgs.nixlore.dev>
References: <595807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595807/commits/09715aa890eab392f368ef5cf2a9d159dff4c66d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler. diffoscopeMinimal on aarch64-linux found no real difference in the build results between it
being available vs unavailable.

(diffoscopeMinimal on x86_64-linux also finds no real difference when I remove it, so maybe this could be dropped completely?)
---
 pkgs/by-name/co/cosmic-bg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index c88bc020ef75..fdaec320f7c7 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -38,6 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     just
     libcosmicAppHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
     nasm
   ];
 
