From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.libsysdecode: fix build for FreeBSD 15.0-RELEASE
Date: Tue, 09 Dec 2025 01:12:30 +0000
Message-ID: <469139.patch.0e8d3515573b@nixpkgs.nixlore.dev>
In-Reply-To: <469139@nixpkgs.nixlore.dev>
References: <469139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469139/commits/0e8d3515573b8d9287a5ccca6332c5bd818c6baf
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix
index 9d27a1577031..f2774d37b88c 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libsysdecode.nix
@@ -6,8 +6,12 @@ mkDerivation {
     "libexec/rtld-elf"
   ];
 
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-unterminated-string-initialization"
+  ];
+
   preBuild = ''
-    sed -E -i -e "s|..INCLUDEDIR.|${stdenv.cc.libc}/include|g" $BSDSRCDIR/lib/libsysdecode/Makefile
+    sed -E -i -e "s|\\$\\{INCLUDEDIR\\}|${stdenv.cc.libc}/include|g" $BSDSRCDIR/lib/libsysdecode/Makefile
   '';
 
   MK_TESTS = "no";
