From: "Cheng Shao" <terrorjack@type.dance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] acpica-tools: fix build on aarch64-darwin
Date: Fri, 24 Apr 2026 14:57:03 +0000
Message-ID: <513104.patch.a27f12009e4c@nixpkgs.nixlore.dev>
In-Reply-To: <513104@nixpkgs.nixlore.dev>
References: <513104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513104/commits/a27f12009e4c7eda51a83d0859640bb4bc09ddb8
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acpica-tools/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/acpica-tools/package.nix b/pkgs/by-name/ac/acpica-tools/package.nix
index 5cf7ae30268d..c6027ed0ae27 100644
--- a/pkgs/by-name/ac/acpica-tools/package.nix
+++ b/pkgs/by-name/ac/acpica-tools/package.nix
@@ -39,6 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
       "-O3"
     ];
 
+    # ACPICA emits packed structs that produce unaligned pointers. Apple's
+    # arm64 linker rejects these under chained fixups; opt back into the
+    # legacy fixup format so the link succeeds.
+    NIX_LDFLAGS = lib.optionalString (
+      stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
+    ) "-no_fixup_chains";
+
     # i686 builds fail with hardening enabled (due to -Wformat-overflow). Disable
     # -Werror altogether to make this derivation less fragile to toolchain
     # updates.
@@ -46,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # We can handle stripping ourselves.
     # Unless we are on Darwin. Upstream makefiles degrade coreutils install to cp if _APPLE is detected.
-    INSTALLFLAGS = lib.optionals (!stdenv.hostPlatform.isDarwin) "-m 555";
+    INSTALLFLAGS = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-m 555";
   };
 
   enableParallelBuilding = true;
