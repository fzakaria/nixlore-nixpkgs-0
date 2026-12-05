From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/ldso: use ld-musl-i386.so.1 for ldsoBasename32 on musl
Date: Sat, 05 Dec 2026 16:54:22 +0000
Message-ID: <598019.patch.9d51f56802f3@nixpkgs.nixlore.dev>
In-Reply-To: <598019@nixpkgs.nixlore.dev>
References: <598019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019/commits/9d51f56802f32f0888d4aed07900d2c2374744c1
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/ldso.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
index 5ea3842b6e04..a626e3db0345 100644
--- a/nixos/modules/config/ldso.nix
+++ b/nixos/modules/config/ldso.nix
@@ -21,7 +21,7 @@ let
 
   # Hard-code to avoid creating another instance of nixpkgs. Also avoids eval errors in some cases.
   libDir32 = "lib"; # pkgs.pkgsi686Linux.stdenv.hostPlatform.libDir
-  ldsoBasename32 = "ld-linux.so.2"; # last (splitString "/" pkgs.pkgsi686Linux.stdenv.cc.bintools.dynamicLinker)
+  ldsoBasename32 = if pkgs.stdenv.hostPlatform.isMusl then "ld-musl-i386.so.1" else "ld-linux.so.2"; # baseNameOf (lib.trim (builtins.readFile "${pkgs.pkgsi686Linux.stdenv.cc.bintools}/nix-support/dynamic-linker"))
 in
 {
   options = {
