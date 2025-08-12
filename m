From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libkrun: fix darwin build
Date: Tue, 12 Aug 2025 04:52:58 +0000
Message-ID: <432992.patch.34b7d62dd905@nixpkgs.nixlore.dev>
In-Reply-To: <432992@nixpkgs.nixlore.dev>
References: <432992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432992/commits/34b7d62dd905691ec8ccf2a46d8a7b21a2968d75
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrun/package.nix | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
index 4659c00b715a..51759e80ecfc 100644
--- a/pkgs/by-name/li/libkrun/package.nix
+++ b/pkgs/by-name/li/libkrun/package.nix
@@ -18,6 +18,8 @@
   withSound ? false,
   withNet ? false,
   sevVariant ? false,
+  efiVariant ? stdenv.hostPlatform.isDarwin,
+  fixDarwinDylibNames,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,13 +45,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Make sure libkrunfw can be found by dlopen()
   # FIXME: This wasn't needed previously. What changed?
-  env.RUSTFLAGS = toString (
+  env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isLinux (toString (
     map (flag: "-C link-arg=" + flag) [
       "-Wl,--push-state,--no-as-needed"
       (if sevVariant then "-lkrunfw-sev" else "-lkrunfw")
       "-Wl,--pop-state"
     ]
-  );
+  ));
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
@@ -57,18 +59,25 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     rustc
   ]
-  ++ lib.optional (sevVariant || withGpu) pkg-config;
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ]
+  ++ lib.optional (sevVariant || efiVariant || withGpu) pkg-config;
 
   buildInputs = [
-    (libkrunfw.override { inherit sevVariant; })
+    (libkrunfw.override { inherit sevVariant efiVariant; })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     glibc
     glibc.static
   ]
-  ++ lib.optionals withGpu [
+  ++ lib.optionals (withGpu || efiVariant) [
     libepoxy
-    libdrm
     virglrenderer
   ]
+  ++ lib.optionals withGpu [
+    libdrm
+  ]
   ++ lib.optional withSound pipewire
   ++ lib.optional sevVariant openssl;
 
@@ -79,11 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withGpu "GPU=1"
   ++ lib.optional withSound "SND=1"
   ++ lib.optional withNet "NET=1"
-  ++ lib.optional sevVariant "SEV=1";
+  ++ lib.optional sevVariant "SEV=1"
+  ++ lib.optional efiVariant "EFI=1";
 
   postInstall = ''
     mkdir -p $dev/lib/pkgconfig
-    mv $out/lib64/pkgconfig $dev/lib/
+    mv $out/lib*/pkgconfig $dev/lib/
     mv $out/include $dev/
   '';
 
