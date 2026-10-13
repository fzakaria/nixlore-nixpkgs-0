From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] freebsd.cap_mkdb: set platforms
Date: Tue, 13 Oct 2026 03:08:53 +0000
Message-ID: <573462.patch.8cd1eb74bf31@nixpkgs.nixlore.dev>
In-Reply-To: <573462@nixpkgs.nixlore.dev>
References: <573462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573462/commits/8cd1eb74bf314b4d9db77b3f1de3b9ced505d77a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed to cross build a VM
---
 pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix b/pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix
index d579b5605bcf..91405c4705f7 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/cap_mkdb.nix
@@ -1,6 +1,8 @@
-{ mkDerivation }:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/cap_mkdb";
 
   MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.unix;
 }
