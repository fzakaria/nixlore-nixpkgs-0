From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: fix build on x86_64-darwin
Date: Wed, 01 Apr 2026 03:38:51 +0000
Message-ID: <505541.patch.3afdf6e886d3@nixpkgs.nixlore.dev>
In-Reply-To: <505541@nixpkgs.nixlore.dev>
References: <505541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505541/commits/3afdf6e886d31957a5aa690b533b261568e522d1
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is imported from:
https://github.com/Homebrew/homebrew-core/commit/ddccb9936c9edb49a7f945384e7d3d94339dc739
---
 pkgs/by-name/gd/gdb/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index f0fc625aff49..7570b70ae0a6 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -75,7 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch =
     optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace gdb/darwin-nat.c \
-        --replace-fail '#include "bfd/mach-o.h"' '#include "mach-o.h"'
+        --replace-fail '#include "bfd/mach-o.h"' '#include "mach-o.h"' \
+        --replace-fail '#include "inferior.h"' $'#include "inferior.h"\n#include "gdbsupport/common-inferior.h"'
     ''
     + optionalString stdenv.hostPlatform.isMusl ''
       substituteInPlace sim/erc32/erc32.c  --replace-fail sys/fcntl.h fcntl.h
