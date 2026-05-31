From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-vm-tools: fix strictDeps inputs
Date: Sun, 31 May 2026 00:39:13 +0000
Message-ID: <526173.patch.326409525108@nixpkgs.nixlore.dev>
In-Reply-To: <526173@nixpkgs.nixlore.dev>
References: <526173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526173/commits/3264095251089348bbaf4e0e46234b56cd24228b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-vm-tools/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 8d0823306974..6736e664eccc 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -15,6 +15,7 @@
   pciutils,
   procps,
   libtirpc,
+  libtool,
   rpcsvc-proto,
   libx11,
   libxext,
@@ -71,8 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
+    glib # provides glib-genmarshal at build time
     makeWrapper
     pkg-config
+    rpcsvc-proto # provides rpcgen at build time
     udevCheckHook
   ];
 
@@ -84,12 +87,12 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
     libmspack
     libtirpc
+    libtool # provides libltdl (libxmlsec dynamic loading)
     libxcrypt
     libxml2
     openssl
     pam
     procps
-    rpcsvc-proto
     udev
     xercesc
     xmlsec
@@ -186,6 +189,8 @@ stdenv.mkDerivation (finalAttrs: {
       }"
   '';
 
+  strictDeps = true;
+
   meta = {
     homepage = "https://github.com/vmware/open-vm-tools";
     changelog = "https://github.com/vmware/open-vm-tools/releases/tag/stable-${finalAttrs.version}";
