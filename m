From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ldso: use ld-musl-i386.so.1 for ldsoBasename32 on musl
Date: Thu, 26 Nov 2026 03:43:27 +0000
Message-ID: <593419.patch.5b2bb1aa3a3e@nixpkgs.nixlore.dev>
In-Reply-To: <593419@nixpkgs.nixlore.dev>
References: <593419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593419/commits/5b2bb1aa3a3ed7722b1220c92e50d97d4fae7b9e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/ldso.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
index 5ea3842b6e04..71ca6744c3b3 100644
--- a/nixos/modules/config/ldso.nix
+++ b/nixos/modules/config/ldso.nix
@@ -21,7 +21,7 @@ let
 
   # Hard-code to avoid creating another instance of nixpkgs. Also avoids eval errors in some cases.
   libDir32 = "lib"; # pkgs.pkgsi686Linux.stdenv.hostPlatform.libDir
-  ldsoBasename32 = "ld-linux.so.2"; # last (splitString "/" pkgs.pkgsi686Linux.stdenv.cc.bintools.dynamicLinker)
+  ldsoBasename32 = if pkgs.stdenv.hostPlatform.isMusl then "ld-musl-i386.so.1" else "ld-linux.so.2"; # last (splitString "/" pkgs.pkgsi686Linux.stdenv.cc.bintools.dynamicLinker)
 in
 {
   options = {
