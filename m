From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libarchive: Disable string conversion test on FreeBSD
Date: Fri, 22 May 2026 18:34:34 +0000
Message-ID: <523112.patch.805c37dde65a@nixpkgs.nixlore.dev>
In-Reply-To: <523112@nixpkgs.nixlore.dev>
References: <523112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523112/commits/805c37dde65a6fc9a7acebfc6c81942453196a67
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libarchive/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index 9469def9b188..8f9f756a2ee9 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -65,6 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
         #   bsdcpio: linkfile: large inode number truncated: Numerical result out of range
         "cpio/test/test_basic.c"
         "cpio/test/test_format_newc.c"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+        # Locales are broken while building FreeBSD stdenv
+        # Optimally they would be fixed, but it is challenging to debug.
+        "libarchive/test/test_archive_string_conversion.c"
       ];
       removeTest = testPath: ''
         substituteInPlace Makefile.am --replace-fail "${testPath}" ""
