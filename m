From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: exclude ICO and CUR files from stripping
Date: Wed, 08 Jul 2026 03:48:16 +0000
Message-ID: <539458.patch.6794669e8eef@nixpkgs.nixlore.dev>
In-Reply-To: <539458@nixpkgs.nixlore.dev>
References: <539458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539458/commits/6794669e8eefdf128e3ea1396d62f07c64eb3a50
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are misidentified by llvm-strip as COFF files and parsed as
binaries, resulting in crashes or bloated files. Arguably, it's a bug in
llvm-strip COFF detection / parsing logic.

See: https://github.com/NixOS/nixpkgs/pull/528893
See: https://github.com/NixOS/nixpkgs/pull/376353
---
 pkgs/stdenv/darwin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index b19cdcc54de2..fe3ddd69c66c 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -58,6 +58,9 @@ let
     export NIX_ENFORCE_NO_NATIVE=''${NIX_ENFORCE_NO_NATIVE-1}
     export NIX_ENFORCE_PURITY=''${NIX_ENFORCE_PURITY-1}
     export NIX_IGNORE_LD_THROUGH_GCC=1
+
+    # llvm-strip can mis-detect ICO/CUR resources as COFF objects.
+    stripExclude+=("*.ico" "*.cur" "*.ICO" "*.CUR")
   '';
 
   bootstrapTools =
