From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bintools-wrapper: add support for separate static libc output
Date: Tue, 29 Sep 2026 03:23:14 +0000
Message-ID: <568099.patch.17f6ab1bb6aa@nixpkgs.nixlore.dev>
In-Reply-To: <568099@nixpkgs.nixlore.dev>
References: <568099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568099/commits/17f6ab1bb6aa63411d10d6ca63c1bbcba46375ad
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37b45e05332a7f7857de875705e07a07e89c45ae)
---
 pkgs/build-support/bintools-wrapper/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..f82f056dfb50 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -289,6 +289,9 @@ stdenvNoCC.mkDerivation {
       ''
         touch "$out/nix-support/libc-ldflags"
         echo "-L${libc_lib}${libc.libdir or "/lib"}" >> $out/nix-support/libc-ldflags
+        ${lib.optionalString (
+          targetPlatform.isStatic && libc ? static
+        ) "echo -L${libc.static}/lib >> $out/nix-support/libc-ldflags"}
 
         echo "${libc_lib}" > $out/nix-support/orig-libc
         echo "${libc_dev}" > $out/nix-support/orig-libc-dev
