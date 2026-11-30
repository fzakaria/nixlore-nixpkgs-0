From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-viewer: Include nasm only when targeting x86 arch
Date: Mon, 30 Nov 2026 21:33:53 +0000
Message-ID: <595807.patch.62e9ad91f5d5@nixpkgs.nixlore.dev>
In-Reply-To: <595807@nixpkgs.nixlore.dev>
References: <595807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595807/commits/62e9ad91f5d5a904747e84c3a199773329af64f4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler. Building for x86_64-linux errors out if NASM is missing, but completes without issues for
aarch64-linux. diffoscopeMinimal on aarch64-linux found no real difference in the build results between it being available
vs unavailable.
---
 pkgs/by-name/co/cosmic-viewer/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-viewer/package.nix b/pkgs/by-name/co/cosmic-viewer/package.nix
index 8916902ca368..606dceb4ec2f 100644
--- a/pkgs/by-name/co/cosmic-viewer/package.nix
+++ b/pkgs/by-name/co/cosmic-viewer/package.nix
@@ -30,9 +30,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     just
     cmake
-    nasm
     libcosmicAppHook
     rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
+    nasm
   ];
 
   dontUseJustBuild = true;
