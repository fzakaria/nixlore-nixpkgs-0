From: "Dich0tomy" <Dich0tomy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: init at 0.4.1
Date: Tue, 16 Jun 2026 09:00:18 +0000
Message-ID: <527640.c4716748197@nixpkgs.nixlore.dev>
In-Reply-To: <527640@nixpkgs.nixlore.dev>
References: <527640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527640#issuecomment-4716748197
X-GitHub-Login: Dich0tomy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to chime in. I tried to build this on linux x64-86 and it failed (and still fails), for several reasons:

1. meta only lists `darwin` as a valid platform
2. For linux, the package lacks libs for build + pkgconfig, that I fixed by adding the following which makes the build phase pass:
```diff
diff --git a/packageor.nix b/package.nix
index c0e7f6d..5e20c5a 100644
--- a/packageor.nix
+++ b/package.nix
@@ -3,6 +3,10 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
+	pkg-config,
+	fontconfig,
+	libxcb,
+	libxkbcommon,
   cargo-bundle,
   nix-update-script,
 }:
@@ -36,12 +40,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   nativeBuildInputs = [
+    pkg-config
+
     cargo-bundle
     # `media` (a gpui dep) runs bindgen in its build script; bindgenHook gives it
     # libclang + the SDK include paths (same as zed-editor).
     rustPlatform.bindgenHook
   ];
 
+  buildInputs = [
+    fontconfig
+
+		libxcb
+    libxkbcommon
+	];
+
   # Only the GUI crate; the openlogi CLI doesn't carry the gpui_platform feature.
   cargoBuildFlags = [ "--package=openlogi-gui" ];
 
@@ -82,6 +95,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
     ];
     maintainers = with lib.maintainers; [ aprilnea ];
-    platforms = lib.platforms.darwin;
+    # platforms = lib.platforms.darwin;
   };
 })
```
3. However, in the install phase, (most likely) cargo-build fails because it tries to download an appimage bundle:
```
    Finished `release` profile [optimized] target(s) in 3m 14s
Finished cargoBuildHook
buildPhase completed in 3 minutes 15 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
/build/source/crates/openlogi-gui /build/source
    Bundling openlogi-gui_0.1.0_amd64.deb
    Bundling openlogi-gui_0.1.0_x86_64.AppImage
error: Failed to get appimage runtime
  Caused by: error sending request for url (https://github.com/AppImage/type2-runtime/releases/download/continuous/runtime-x86_64)
  Caused by: client error (Connect)
  Caused by: dns error
  Caused by: failed to lookup address information: Temporary failure in name resolution
<disabled>
```
Now, this can be resolved in two ways, the latter probably being preferable:
1. Download the bundle manually, point cargo-bundle at it somehow
2. Don't use cargo-bundle at all (producing an appimage from a package build in nix is weird-ish I'd say), instead manually properly copy all runtime files to their respective locations

I'd try to reconcile the other issues but I don't have much time now, I just wanted to try it rq, was met with issues so I got sidetracked working on them a little.
