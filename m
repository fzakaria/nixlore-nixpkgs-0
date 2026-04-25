From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbacktrace: Disable mtest_minidebug test on powerpc64-linux
Date: Sat, 25 Apr 2026 22:16:25 +0000
Message-ID: <513495.patch.42073baefa3d@nixpkgs.nixlore.dev>
In-Reply-To: <513495@nixpkgs.nixlore.dev>
References: <513495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513495/commits/42073baefa3d15729563d3a1aca59f0cc2c9b033
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbacktrace/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libbacktrace/package.nix b/pkgs/by-name/li/libbacktrace/package.nix
index 0f3abdba1ab9..2568b21be126 100644
--- a/pkgs/by-name/li/libbacktrace/package.nix
+++ b/pkgs/by-name/li/libbacktrace/package.nix
@@ -33,6 +33,15 @@ stdenv.mkDerivation {
     ./0004-libbacktrace-Support-NIX_DEBUG_INFO_DIRS-environment.patch
   ];
 
+  # https://github.com/ianlancetaylor/libbacktrace/issues/163
+  postPatch =
+    lib.optionalString
+      (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian && stdenv.hostPlatform.isAbiElfv1)
+      ''
+        substituteInPlace Makefile.am \
+          --replace-fail 'MAKETESTS += mtest_minidebug' '# MAKETESTS += mtest_minidebug'
+      '';
+
   nativeBuildInputs = [
     autoreconfHook
   ];
