From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim.nim.nimTarget: fix the eval
Date: Thu, 07 May 2026 21:10:33 +0000
Message-ID: <517810.patch.9d3bedf8bd04@nixpkgs.nixlore.dev>
In-Reply-To: <517810@nixpkgs.nixlore.dev>
References: <517810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517810/commits/9d3bedf8bd04337908828571a5f55bbbd5e6dc8b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the eval fails as:

```
$ nix eval --impure --expr 'with import ./. {}; nim.nim.nimTarget'
evaluation warning: nimTarget is deprecated, please use stdenv.hostPlatform.nim.cpu instead.
error:
       … while evaluating the attribute 'nim.nimTarget'
         at pkgs/by-name/ni/nim-unwrapped-2_2/package.nix:101:5:
          100|     nimHost = lib.warn "nimHost is deprecated, please use stdenv.hostPlatform.nim.os instead." stdenv.hostPlatform.nim.os;
          101|     nimTarget = lib.warn "nimTarget is deprecated, please use stdenv.hostPlatform.nim.cpu instead." stdenv.hostPlatform.cpu;
             |     ^
          102|   };

       … while calling the 'warn' builtin
         at pkgs/by-name/ni/nim-unwrapped-2_2/package.nix:101:17:
          100|     nimHost = lib.warn "nimHost is deprecated, please use stdenv.hostPlatform.nim.os instead." stdenv.hostPlatform.nim.os;
          101|     nimTarget = lib.warn "nimTarget is deprecated, please use stdenv.hostPlatform.nim.cpu instead." stdenv.hostPlatform.cpu;
             |                 ^
          102|   };

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'cpu' missing
       at pkgs/by-name/ni/nim-unwrapped-2_2/package.nix:101:101:
          100|     nimHost = lib.warn "nimHost is deprecated, please use stdenv.hostPlatform.nim.os instead." stdenv.hostPlatform.nim.os;
          101|     nimTarget = lib.warn "nimTarget is deprecated, please use stdenv.hostPlatform.nim.cpu instead." stdenv.hostPlatform.cpu;
             |                                                                                                     ^
          102|   };
```
---
 pkgs/by-name/ni/nim-unwrapped-2_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
index 00b39f59eb0a..6a3c02fe4485 100644
--- a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     nimHost = lib.warn "nimHost is deprecated, please use stdenv.hostPlatform.nim.os instead." stdenv.hostPlatform.nim.os;
-    nimTarget = lib.warn "nimTarget is deprecated, please use stdenv.hostPlatform.nim.cpu instead." stdenv.hostPlatform.cpu;
+    nimTarget = lib.warn "nimTarget is deprecated, please use stdenv.hostPlatform.nim.cpu instead." stdenv.hostPlatform.nim.cpu;
   };
 
   meta = {
