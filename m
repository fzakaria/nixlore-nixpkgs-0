From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] ld64: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 06:53:17 +0000
Message-ID: <535508.patch.23c052050234@nixpkgs.nixlore.dev>
In-Reply-To: <535508@nixpkgs.nixlore.dev>
References: <535508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535508/commits/23c05205023464c322a0df9ac0834c00f4da9fa8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ld64/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
index f21f90a37929..184f635cffe3 100644
--- a/pkgs/by-name/ld/ld64/package.nix
+++ b/pkgs/by-name/ld/ld64/package.nix
@@ -138,9 +138,6 @@ stdenv.mkDerivation (finalAttrs: {
     xar
   ];
 
-  # ld built with this fails to link glib's gio on x86_64 darwin
-  hardeningDisable = [ "libcxxhardeningfast" ];
-
   dontUseCmakeConfigure = true; # CMake is only needed because it’s used by Meson to find LLVM.
 
   # Note for overrides: ld64 cannot be built as a debug build because of UB in its iteration implementations,
