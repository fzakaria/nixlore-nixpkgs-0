From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] rdma-core: disable man pages on i686
Date: Mon, 28 Sep 2026 12:54:06 +0000
Message-ID: <567863.patch.5f51aa724c72@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/5f51aa724c723ad7d1ba63553d2c35f9f694b0fb
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids pandoc and the horrible i686 GHC bootstrap chain.
---
 pkgs/by-name/rd/rdma-core/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index 66b93806a812..7ec2f0587057 100644
--- a/pkgs/by-name/rd/rdma-core/package.nix
+++ b/pkgs/by-name/rd/rdma-core/package.nix
@@ -12,6 +12,7 @@
   udevCheckHook,
   python3,
   perl,
+  withManPages ? !stdenv.hostPlatform.isi686,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,15 +31,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
+  ]
+  ++ lib.optionals withManPages [
     "man"
+  ]
+  ++ [
     "dev"
     "scripts"
   ];
 
   nativeBuildInputs = [
     cmake
+  ]
+  ++ lib.optionals withManPages [
     docutils
     pandoc
+  ]
+  ++ [
     pkg-config
     python3
     udevCheckHook
@@ -54,6 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_RUNDIR=/run"
     "-DCMAKE_INSTALL_SHAREDSTATEDIR=/var/lib"
     "-DSYSUSERS_DIR=${placeholder "out"}/lib/sysusers.d"
+  ]
+  ++ lib.optionals (!withManPages) [
+    "-DNO_MAN_PAGES=1"
   ];
 
   postPatch = ''
