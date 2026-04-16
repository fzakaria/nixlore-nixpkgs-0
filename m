From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Thu, 16 Apr 2026 15:25:23 +0000
Message-ID: <503416.rc3094347699@nixpkgs.nixlore.dev>
In-Reply-To: <503416.rc3081108723@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev> <503416.rc3081108723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#discussion_r3094347699
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    libxkbcommon.dev
> +    gtk4-layer-shell.dev
> +    gtksourceview5
> +    udev
> +
> +    # for generating libcava bindings
> +    pipewire.dev
> +    fftw.dev

Surprisingly, it doesn't work

> The system library `fftw3` required by crate `wayle-cava` was not found.

```diff
diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
index b1b09881de81..3a53cff92eb6 100644
--- a/pkgs/by-name/wa/wayle/package.nix
+++ b/pkgs/by-name/wa/wayle/package.nix
@@ -41,6 +41,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
     copyDesktopItems
     installShellFiles
+
+    # for generating libcava bindings
+    pipewire.dev
+    fftw.dev
+    libpulseaudio
   ];
 
   buildInputs = [
@@ -48,11 +53,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk4-layer-shell.dev
     gtksourceview5
     udev
-
-    # for generating libcava bindings
-    pipewire.dev
-    fftw.dev
-    libpulseaudio
   ];
 
   cargoBuildFlags = [
```
