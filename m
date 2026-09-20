From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_tmpdir: 0.09 -> 0.11
Date: Sun, 20 Sep 2026 08:07:09 +0000
Message-ID: <565166.patch.f6dd19830d37@nixpkgs.nixlore.dev>
In-Reply-To: <565166@nixpkgs.nixlore.dev>
References: <565166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565166/commits/f6dd19830d37715a1b1315e278321c06661ed7dc
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_tmpdir/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/pam_tmpdir/package.nix b/pkgs/by-name/pa/pam_tmpdir/package.nix
index cb44ea6109bc..5e4908feab5c 100644
--- a/pkgs/by-name/pa/pam_tmpdir/package.nix
+++ b/pkgs/by-name/pa/pam_tmpdir/package.nix
@@ -8,19 +8,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pam_tmpdir";
-  version = "0.09";
+  version = "0.11";
 
   src = fetchurl {
     url = "https://deb.debian.org/debian/pool/main/p/pam-tmpdir/pam-tmpdir_${finalAttrs.version}.tar.gz";
-    hash = "sha256-MXa1CY6alD83E/Q+MJmsv8NaImWd0pPJKZd/7nbe4J8=";
+    hash = "sha256-SuMOKSsQ68zJBhhFi+5hgt3nkus73mh8jMPZhmMkzfM=";
   };
 
   postPatch = ''
     substituteInPlace pam_tmpdir.c \
-      --replace /sbin/pam-tmpdir-helper $out/sbin/pam-tmpdir-helper
+      --replace-fail '/usr/libexec/pam-tmpdir/pam-tmpdir-helper' "$out/libexec/pam-tmpdir/pam-tmpdir-helper"
 
     # chmod/chown fails on files in /nix/store
-    sed -i -E -e '/^\s*(chmod|chown)/d' Makefile.{am,in}
+    sed -i -E -e '/^\s*(chmod|chown)/d' Makefile.am
 
     # the symlinks in m4 assume FHS
     rm -rf m4
