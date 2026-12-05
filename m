From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kexec-tools: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 16:50:10 +0000
Message-ID: <598017.patch.19ee6823e6e0@nixpkgs.nixlore.dev>
In-Reply-To: <598017@nixpkgs.nixlore.dev>
References: <598017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598017/commits/19ee6823e6e03c1fa4f3167770341c455067f6d0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kexec-tools/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index ef86b4ae48c4..0d6f40155114 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -10,16 +10,16 @@
   zstd,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kexec-tools";
   version = "2.0.32";
 
   src = fetchurl {
     urls = [
-      "mirror://kernel/linux/utils/kernel/kexec/${pname}-${version}.tar.xz"
-      "http://horms.net/projects/kexec/kexec-tools/${pname}-${version}.tar.xz"
+      "mirror://kernel/linux/utils/kernel/kexec/kexec-tools-${finalAttrs.version}.tar.xz"
+      "http://horms.net/projects/kexec/kexec-tools/kexec-tools-${finalAttrs.version}.tar.xz"
     ];
-    sha256 = "sha256-j4FCKl/SNiz2ywAbUR5TVWXtDzLC9EUfteto/tZxCl0=";
+    hash = "sha256-j4FCKl/SNiz2ywAbUR5TVWXtDzLC9EUfteto/tZxCl0=";
   };
 
   patches = [
@@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
     zstd
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   passthru = {
@@ -63,6 +65,8 @@ stdenv.mkDerivation rec {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://horms.net/projects/kexec/kexec-tools";
     description = "Tools related to the kexec Linux feature";
@@ -79,4 +83,4 @@ stdenv.mkDerivation rec {
     mainProgram = "kexec";
     maintainers = [ lib.maintainers.zowoq ];
   };
-}
+})
