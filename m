From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] freebsd.vtfontcvt: set platforms
Date: Tue, 13 Oct 2026 03:08:56 +0000
Message-ID: <573462.patch.04c78469dcba@nixpkgs.nixlore.dev>
In-Reply-To: <573462@nixpkgs.nixlore.dev>
References: <573462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573462/commits/04c78469dcbabf25dc5027bc66fd3302fdde152c
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed to cross build a VM
---
 pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix b/pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix
index 14212c82062d..522c11fa6678 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/vtfontcvt.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/vtfontcvt";
   extraPaths = [ "sys/cddl/contrib/opensolaris/common/lz4" ];
@@ -6,4 +6,6 @@ mkDerivation {
   NIX_CFLAGS_COMPILE = [
     "-Wno-unterminated-string-initialization"
   ];
+
+  meta.platforms = lib.platforms.unix;
 }
