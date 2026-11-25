From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] musl: check installed loader name against hostPlatform.muslArch
Date: Wed, 25 Nov 2026 16:10:06 +0000
Message-ID: <593146.patch.aab90d065d90@nixpkgs.nixlore.dev>
In-Reply-To: <593146@nixpkgs.nixlore.dev>
References: <593146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593146/commits/aab90d065d905bdf46a3b1ec9814820fb7261e99
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/mu/musl/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 456156c8cce5..d056bd7c25e0 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -169,6 +169,12 @@ stdenv.mkDerivation (finalAttrs: {
       -B $out/lib \
       -Wl,-dynamic-linker=$(ls $out/lib/ld-*)
   ''
+  + lib.optionalString (stdenv.hostPlatform.muslArch != null) ''
+    if [[ ! -e $out/lib/ld-musl-${stdenv.hostPlatform.muslArch}.so.1 ]]; then
+      echo "hostPlatform.muslArch is ${stdenv.hostPlatform.muslArch}, but musl installed:" $out/lib/ld-musl-* >&2
+      exit 1
+    fi
+  ''
   + lib.optionalString (arch != null) ''
     # Create 'libc.musl-$arch' symlink
     ln -rs $out/lib/libc.so $out/lib/libc.musl-${arch}.so.1
