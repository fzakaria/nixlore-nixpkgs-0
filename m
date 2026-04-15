From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-phosh: pkgsCross.aarch64-multiplatform.xdg-desktop-portal-phosh fails on x86_64-linux
Date: Wed, 15 Apr 2026 21:02:34 +0000
Message-ID: <510098.c4255451332@nixpkgs.nixlore.dev>
In-Reply-To: <510098@nixpkgs.nixlore.dev>
References: <510098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510098#issuecomment-4255451332
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue exists with libglycin. Same workaround as borrowed before from pwvumeter seems to help.

diff
```patch
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 324c6ff988d2..d37b1c9d4ee3 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7x4Ts0wRFoxZ2u3AHVEey8g6+XWDpxM/hFZeomkojKU=";
   };
 
+  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
+
   buildInputs = [
     libseccomp
     lcms2
@@ -78,6 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+     substituteInPlace libglycin/meson.build --replace-fail \
+      "cargo_output = cargo_target_dir / rust_target / f'libglycin" \
+      "cargo_output = cargo_target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / f'libglycin"
+
     patch -p2 < ${finalAttrs.passthru.glycin3PathsPatch}
 
     patchShebangs \
```
