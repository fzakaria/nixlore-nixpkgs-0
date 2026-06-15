From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libu2f-emu: install headers back in original location
Date: Mon, 15 Jun 2026 23:16:41 +0000
Message-ID: <532116.patch.94a8be950198@nixpkgs.nixlore.dev>
In-Reply-To: <532116@nixpkgs.nixlore.dev>
References: <532116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532116/commits/94a8be95019879a70ecf8e55e68283f4e36ab074
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libu2f-emu/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/li/libu2f-emu/package.nix b/pkgs/by-name/li/libu2f-emu/package.nix
index 640402e64d20..97e9a69032e8 100644
--- a/pkgs/by-name/li/libu2f-emu/package.nix
+++ b/pkgs/by-name/li/libu2f-emu/package.nix
@@ -39,12 +39,6 @@ stdenv.mkDerivation {
     # Fix header guard typo: TRANSaCTION_H -> TRANSACTION_H
     substituteInPlace src/usb/transaction.h \
       --replace-fail "define TRANSaCTION_H" "define TRANSACTION_H"
-
-    # Install headers into a u2f-emu/ subdirectory so consumers can
-    # use #include <u2f-emu/u2f-emu.h> (expected by QEMU).
-    substituteInPlace src/meson.build \
-      --replace-fail "install_headers(u2f_emu_headers)" \
-                     "install_headers(u2f_emu_headers, subdir: 'u2f-emu')"
   '';
 
   # Disable -Werror: upstream uses OpenSSL EC_KEY APIs deprecated since 3.0.
