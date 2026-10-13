From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] freebsd.mkimg: set platforms
Date: Tue, 13 Oct 2026 03:08:55 +0000
Message-ID: <573462.patch.12976859364e@nixpkgs.nixlore.dev>
In-Reply-To: <573462@nixpkgs.nixlore.dev>
References: <573462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573462/commits/12976859364e6e5fb740ad0d09b437f2f39d89d3
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed to cross build a VM
---
 pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix
index 00982a2a52a7..d0fd6cee9f45 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkimg.nix
@@ -1,6 +1,8 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/mkimg";
   extraPaths = [ "sys/sys/disk" ];
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
