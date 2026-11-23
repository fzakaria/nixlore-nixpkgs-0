From: "thomX75" <155175728+thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doublecmd: fix drive mounting by loading libudev and libudisks2 from the store
Date: Mon, 23 Nov 2026 20:58:47 +0000
Message-ID: <592259.patch.0b8490bb1594@nixpkgs.nixlore.dev>
In-Reply-To: <592259@nixpkgs.nixlore.dev>
References: <592259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592259/commits/0b8490bb15940fbd64dce2585743e68b128887b2
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Double Commander loads libudev and libudisks2 with dlopen (src/platform/unix/linux/uudev.pas and uudisks2.pas), so they are not in DT_NEEDED and patchelf --shrink-rpath drops them from the rpath. Patch the library names to store paths, like it is already done for libssh2. This makes the drive list mount and unmount work on NixOS.

Partially addresses #277556. The list of libraries comes from a patch proposed there by @tschan.

Assisted-by: Claude (claude.ai) Sonnet 5.5
---
 pkgs/by-name/do/doublecmd/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
index 3661fcb44f97..0048a48a2e86 100644
--- a/pkgs/by-name/do/doublecmd/package.nix
+++ b/pkgs/by-name/do/doublecmd/package.nix
@@ -11,6 +11,8 @@
   libsForQt5,
   lua5_5,
   libssh2,
+  systemdLibs,
+  udisks,
   writableTmpDirAsHomeHook,
 }:
 
@@ -76,6 +78,13 @@ stdenv.mkDerivation (finalAttrs: {
             --replace-fail "LuaDLL = 'liblua5.1.so.0';" "LuaDLL = '%COMMANDER_PATH%/liblua.so';"
           substituteInPlace plugins/wfx/ftp/src/sftp/libssh.pas \
             --replace-fail "'libssh2.so.1'" "'${lib.getLib libssh2}/lib/libssh2.so.1'"
+
+          # libudev and libudisks2 are dlopen()ed, so they are not in DT_NEEDED and
+          # patchelf --shrink-rpath drops them from the rpath. Use store paths, like for libssh2.
+          substituteInPlace src/platform/unix/linux/uudev.pas \
+            --replace-fail "'libudev.so.%d'" "'${lib.getLib systemdLibs}/lib/libudev.so.%d'"
+          substituteInPlace src/platform/unix/linux/uudisks2.pas \
+            --replace-fail "'libudisks2.so.0'" "'${lib.getLib udisks}/lib/libudisks2.so.0'"
         ''
     }
   '';
