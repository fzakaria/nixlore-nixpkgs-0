From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sword: fix cross-compile
Date: Thu, 06 Aug 2026 03:10:52 +0000
Message-ID: <549735.patch.987bbb6930af@nixpkgs.nixlore.dev>
In-Reply-To: <549735@nixpkgs.nixlore.dev>
References: <549735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549735/commits/987bbb6930af82a85d227d95292de927edb8c0c9
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Curl package is broken on Windows ever since the introduction of
  dependency on runtimeShellPackage, which Windows lacks
* The shell script that introduces this dep is unused by sword, which
  needs only the library
---
 pkgs/by-name/sw/sword/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
index 1c0afb3d13fb..d9496fb3cbb4 100644
--- a/pkgs/by-name/sw/sword/package.nix
+++ b/pkgs/by-name/sw/sword/package.nix
@@ -10,13 +10,21 @@
   bzip2,
   curl,
   xz,
+  zlib,
 }:
 
 stdenv.mkDerivation (
   finalAttrs:
   let
     # Used on Windows, where libpsl doesn't compile, yet
-    curlDep = curl.override { pslSupport = false; };
+    curlDep = (curl.override { pslSupport = false; }).overrideAttrs (finalCurlAttrs: {
+      buildInputs = [ ]; # Does not need runtimeShellPackage, which is Bash and unsupported on MinGW targets
+      # This is the shell script that requires runtimeShellPackage on systems, but we are
+      # only interested in the library here, not the binaries
+      postInstall = finalCurlAttrs.postInstall + ''
+        rm "''${!outputBin}/bin/wcurl"
+      '';
+    });
   in
   {
     pname = "sword";
@@ -70,6 +78,7 @@ stdenv.mkDerivation (
       "--with-xz"
       "--with-bzip2"
       "--with-icuregex"
+      "--without-zlib"
     ]);
 
     makeFlags = lib.optionals stdenv.hostPlatform.isWindows [
