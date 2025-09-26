From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Fri, 26 Sep 2025 15:14:35 +0000
Message-ID: <446331.rc2382720843@nixpkgs.nixlore.dev>
In-Reply-To: <446331.rc2382349851@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev> <446331.rc2382349851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#discussion_r2382720843
X-GitHub-Login: GrimmTheShrimp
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

I did the following:
```
diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index a83ef702d631..8bd5a8fec9b4 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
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
```
and then built `fltk14-minimal` to produce the breakage
