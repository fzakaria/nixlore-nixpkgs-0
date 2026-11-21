From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lkl: enable structuredAttrs & strictDeps
Date: Sat, 21 Nov 2026 12:06:51 +0000
Message-ID: <591257.patch.8873b574072e@nixpkgs.nixlore.dev>
In-Reply-To: <591257@nixpkgs.nixlore.dev>
References: <591257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591257/commits/8873b574072e47729824dee05a50f47f487cae69
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `"-C tools/lkl"` breaks with structured attrs, as the space gets
escaped and `-C\ tools/lkl` gets passed to make and then doesn't get
found due to make looking in a relative path starting with a space.

With this fix, lkl builds identically excluding IA hash and an impurity
due to system time leaking into the build.
---
 pkgs/by-name/lk/lkl/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lk/lkl/package.nix b/pkgs/by-name/lk/lkl/package.nix
index b074d078da75..919634fe5587 100644
--- a/pkgs/by-name/lk/lkl/package.nix
+++ b/pkgs/by-name/lk/lkl/package.nix
@@ -9,6 +9,7 @@
   fuse3,
   libarchive,
   buildPackages,
+  bashNonInteractive,
 
   firewallSupport ? false,
 }:
@@ -18,6 +19,9 @@ stdenv.mkDerivation {
 
   version = "2025-11-13";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "dev"
     "lib"
@@ -41,6 +45,7 @@ stdenv.mkDerivation {
   buildInputs = [
     fuse3
     libarchive
+    bashNonInteractive # $out/bin/lkl-hijack.sh
   ];
 
   postPatch = ''
@@ -95,7 +100,7 @@ stdenv.mkDerivation {
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLoongArch64 "--no-relax";
 
   makeFlags = [
-    "-C tools/lkl"
+    "--directory=tools/lkl"
     "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
     "HOSTCC=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
     "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
