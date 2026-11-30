From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openh264: Include nasm only when targeting x86 arch
Date: Mon, 30 Nov 2026 21:52:42 +0000
Message-ID: <595811.patch.b35075c19011@nixpkgs.nixlore.dev>
In-Reply-To: <595811@nixpkgs.nixlore.dev>
References: <595811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595811/commits/b35075c19011f094e97af39eaa9bd5a927b340da
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler. Building for x86_64-linux errors out if NASM is missing, but completes without issues for
aarch64-linux. diffoscopeMinimal on aarch64-linux found no difference in the build results between it being available vs unavailable.
---
 pkgs/by-name/op/openh264/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openh264/package.nix b/pkgs/by-name/op/openh264/package.nix
index 1eb342449840..9ea81afdfa73 100644
--- a/pkgs/by-name/op/openh264/package.nix
+++ b/pkgs/by-name/op/openh264/package.nix
@@ -29,9 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     meson
-    nasm
     ninja
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
+    nasm
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isWindows [ windows.pthreads ];
