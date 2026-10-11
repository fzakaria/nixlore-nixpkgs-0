From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canokey-usbip: fix build with GCC 16
Date: Sun, 11 Oct 2026 15:20:42 +0000
Message-ID: <572853.patch.1e01958d2ac1@nixpkgs.nixlore.dev>
In-Reply-To: <572853@nixpkgs.nixlore.dev>
References: <572853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572853/commits/1e01958d2ac18f493a22d18a0f6424e9334ce208
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vendored mbedtls is compiled with -Werror, and GCC 16 reports
set-but-unused variables and parameters (-Wunused-but-set-variable,
-Wunused-but-set-parameter).

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/ca/canokey-usbip/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/canokey-usbip/package.nix b/pkgs/by-name/ca/canokey-usbip/package.nix
index 4fde140277b4..56f339e4b716 100644
--- a/pkgs/by-name/ca/canokey-usbip/package.nix
+++ b/pkgs/by-name/ca/canokey-usbip/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=incompatible-pointer-types"
+      # GCC 16 warns about set-but-unused variables/parameters in the vendored mbedtls
+      "-Wno-error=unused-but-set-variable"
+      "-Wno-error=unused-but-set-parameter"
       (lib.optionalString stdenv.cc.isClang "-Wno-error=documentation")
     ];
   };
