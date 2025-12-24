From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: Allow setting --enable-cxx-flags in platform
Date: Wed, 24 Dec 2025 07:41:58 +0000
Message-ID: <473799.patch.86fcd8a43c4b@nixpkgs.nixlore.dev>
In-Reply-To: <473799@nixpkgs.nixlore.dev>
References: <473799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473799/commits/86fcd8a43c4b69ab6d75570db2830b293f87aa6d
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/pre-configure.nix            | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
index 39c9d73fa232..1ad05a052c78 100644
--- a/pkgs/development/compilers/gcc/common/pre-configure.nix
+++ b/pkgs/development/compilers/gcc/common/pre-configure.nix
@@ -91,3 +91,14 @@ lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
 + lib.optionalString (!hostIsTarget && withoutTargetLibc && enableShared) (
   import ./libgcc-buildstuff.nix { inherit lib stdenv; }
 )
+
+# Allow setting --enable-cxx-flags (https://gcc.gnu.org/onlinedocs/libstdc++/manual/configure.html)
+# This would better belong in platform-flags.nix, but this value contains spaces, which configureFlags does not support.
++ (
+  let
+    p = targetPlatform.gcc or { } // targetPlatform.parsed.abi;
+  in
+  lib.optionalString (p ? enableCxxFlags) ''
+    configureFlagsArray+=('--enable-cxx-flags=${builtins.concatStringsSep " " p.enableCxxFlags}')
+  ''
+)
