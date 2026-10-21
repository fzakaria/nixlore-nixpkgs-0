From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch-nupkgs: revert patchelf to fix elf corruption
Date: Wed, 21 Oct 2026 15:50:42 +0000
Message-ID: <576897.patch.967152e4070a@nixpkgs.nixlore.dev>
In-Reply-To: <576897@nixpkgs.nixlore.dev>
References: <576897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576897/commits/967152e4070ab72a7b510bccac2fd598602314eb
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same hack as #574271.

Fixes: #576678
---
 .../compilers/dotnet/patch-nupkgs.nix         | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
index c09435cde540..ca830830b495 100644
--- a/pkgs/development/compilers/dotnet/patch-nupkgs.nix
+++ b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
@@ -10,6 +10,7 @@
   lttng-ust_2_12,
   patchelf,
   writeShellScriptBin,
+  fetchurl,
 }:
 
 let
@@ -26,6 +27,18 @@ let
     ++ lib.optional stdenv.hostPlatform.isLinux lttng-ust_2_12
   );
 
+  patchelf' = (
+    patchelf.overrideAttrs (
+      finalAttrs: _: {
+        version = "0.15.2";
+        src = fetchurl {
+          url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+          hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+        };
+      }
+    )
+  );
+
 in
 writeShellScriptBin "patch-nupkgs" (
   ''
@@ -58,19 +71,19 @@ writeShellScriptBin "patch-nupkgs" (
           cp --reflink=auto "$p" "$tmp" || continue
           echo "Patchelfing $p as $tmp"
 
-          ${patchelf}/bin/patchelf \
+          ${patchelf'}/bin/patchelf \
             --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
             "$tmp"
 
           # This makes sure that if the binary requires some specific runtime dependencies, it can find it.
           # This fixes dotnet-built binaries like crossgen2
-          ${patchelf}/bin/patchelf \
+          ${patchelf'}/bin/patchelf \
             --add-needed libicui18n.so \
             --add-needed libicuuc.so \
             --add-needed libz.so \
             --add-needed libssl.so \
             "$tmp"
-          ${patchelf}/bin/patchelf \
+          ${patchelf'}/bin/patchelf \
             --add-rpath "${binaryRPath}" \
             "$tmp"
 
