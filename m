From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] jemalloc: split outputs, fix jemalloc-config shebang
Date: Thu, 17 Sep 2026 10:09:30 +0000
Message-ID: <564161.patch.b7f50449776a@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/b7f50449776afba0a788ca7946aafa1be0017241
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split outputs to avoid pulling in perl for the libs.
---
 pkgs/by-name/je/jemalloc/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
index 8d707c84581f..174932981967 100644
--- a/pkgs/by-name/je/jemalloc/package.nix
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -49,6 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-uGQppR2LS/Hhx4eWnavPDW3tzMyI1Df4XYrWEMQwBuw=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+  ];
+
   patches = [
     # -O3 appears to introduce an unreproducibility where
     # `rtree_read.constprop.0` shows up in some builds but
@@ -109,9 +115,18 @@ stdenv.mkDerivation (finalAttrs: {
   # Tries to link test binaries binaries dynamically and fails
   doCheck = !stdenv.hostPlatform.isStatic;
 
+  preFixup = ''
+    # jemalloc-config will end up in $dev, so we must patch its shebangs for the build host
+    patchShebangs --build $bin/bin/jemalloc-config
+  '';
+
+  postFixup = ''
+    moveToOutput bin/jemalloc-config "$dev"
+  '';
+
   doInstallCheck = true;
   installCheckPhase = ''
-    ! grep missing_version_try_git_fetch_tags $out/include/jemalloc/jemalloc.h
+    ! grep missing_version_try_git_fetch_tags $dev/include/jemalloc/jemalloc.h
   '';
 
   # Parallel builds break reproducibility.
