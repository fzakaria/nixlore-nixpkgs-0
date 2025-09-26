From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Fri, 26 Sep 2025 15:09:19 +0000
Message-ID: <446331.rc2382708355@nixpkgs.nixlore.dev>
In-Reply-To: <446331.rc2382349851@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev> <446331.rc2382349851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#discussion_r2382708355
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
> @@ -25,19 +25,26 @@
> [...]
>  
>    withDocs ? true,
>    doxygen,
>    graphviz,
>  
> +  withXorg ? stdenv.hostPlatform.isLinux,
> +
> +  withWayland ? stdenv.hostPlatform.isLinux && withCairo,

That's odd, if I disable Cairo, it still picks it up and builds fine:
```
-- Checking for module 'wayland-egl'
--   Found wayland-egl, version 18.1.0
-- Checking for module 'egl'
--   Found egl, version 1.5
-- Checking for module 'gl'
--   Found gl, version 1.2
-- Checking for module 'glu'
--   Found glu, version 9.0.3
-- Looking for glXGetProcAddressARB
-- Looking for glXGetProcAddressARB - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Checking for module 'cairo'
--   Found cairo, version 1.18.4
```
Here is the diff:

wayland-without-cairo.patch
```diff
---
 pkgs/development/libraries/fltk/1.4.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index a83ef702d631..a2546643bcaf 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -22,7 +22,7 @@
   libGLU,
   glew,
 
-  withCairo ? true,
+  withCairo ? false,
   cairo,
 
   withPango ? withXorg,
@@ -34,7 +34,7 @@
 
   withXorg ? stdenv.hostPlatform.isLinux,
 
-  withWayland ? stdenv.hostPlatform.isLinux && withCairo,
+  withWayland ? stdenv.hostPlatform.isLinux,
   wayland,
   wayland-protocols,
   libxkbcommon,
@@ -49,7 +49,7 @@
 assert withPango -> withXorg;
 
 # wayland support depends on cairo
-assert withWayland -> withCairo;
+# assert withWayland -> withCairo;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fltk";
-- 
2.50.1

```
