From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] freebsd.makefs: set platforms
Date: Tue, 13 Oct 2026 03:08:54 +0000
Message-ID: <573462.patch.c16585cf39d8@nixpkgs.nixlore.dev>
In-Reply-To: <573462@nixpkgs.nixlore.dev>
References: <573462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573462/commits/c16585cf39d8db9ca77d53346de9bf9587d19789
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed to cross build a VM
---
 pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix
index c685a84264b7..2c0227b28569 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/makefs.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   libnetbsd,
   compatIfNeeded,
@@ -21,4 +22,6 @@ mkDerivation {
   ];
   MK_TESTS = "no";
   MK_PIE = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
