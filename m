From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dav1d: Include nasm only when targeting x86 arch
Date: Sun, 29 Nov 2026 20:33:41 +0000
Message-ID: <595211.patch.04ae81b89ccc@nixpkgs.nixlore.dev>
In-Reply-To: <595211@nixpkgs.nixlore.dev>
References: <595211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595211/commits/04ae81b89ccc8d3b9a85e7395663f073853136a4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler. diffoscopeMinimal on aarch64-linux found no difference in the build results between it
being available vs unavailable.
---
 pkgs/by-name/da/dav1d/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/dav1d/package.nix b/pkgs/by-name/da/dav1d/package.nix
index fe55ef184b43..89b76c4d94bf 100644
--- a/pkgs/by-name/da/dav1d/package.nix
+++ b/pkgs/by-name/da/dav1d/package.nix
@@ -45,10 +45,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     ninja
-    nasm
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
+    nasm
   ];
   # TODO: doxygen (currently only HTML and not build by default).
+
   buildInputs = [
     xxhash
   ]
