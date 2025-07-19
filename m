From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] libseccomp: fix build on mlibc
Date: Sat, 19 Jul 2025 22:01:58 +0000
Message-ID: <426772.patch.7f14c225fe39@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/7f14c225fe39b6f9934463e8528c566857f40d43
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libseccomp/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index f3721858b2da..de0d9cea2000 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -38,11 +38,15 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
+  env = lib.optionalAttrs (stdenv.hostPlatform.libc == "mlibc") {
+    NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
+  };
+
   nativeCheckInputs = [
     util-linuxMinimal
     which
   ];
-  doCheck = !(stdenv.targetPlatform.useLLVM or false);
+  doCheck = !(stdenv.targetPlatform.useLLVM or false) && stdenv.hostPlatform.libc != "mlibc";
 
   # Hack to ensure that patchelf --shrink-rpath get rids of a $TMPDIR reference.
   preFixup = "rm -rfv src";
