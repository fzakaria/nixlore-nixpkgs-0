From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftools: unconditionalize `__u128` patch
Date: Sun, 01 Nov 2026 10:42:21 +0000
Message-ID: <581705.patch.646afc121281@nixpkgs.nixlore.dev>
In-Reply-To: <581705@nixpkgs.nixlore.dev>
References: <581705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581705/commits/646afc121281fde472ef9eb09a860085ebf9e91f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftools/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index ea8d3e8ea331..c9e34f8495a2 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -27,8 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     # fix unknown type name '__vector128' on powerpc64*
     # https://www.spinics.net/lists/bpf/msg28613.html
     ./include-asm-types-for-powerpc64.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+
     # Fix unknown type name `__u128` on aarch64, analogous to
     # https://github.com/libbpf/libbpf/commit/f90a9c487d7542d91fa584b83b6a624a4fbeb341
     ./add-128-bit-integer-types-for-aarch64.patch
