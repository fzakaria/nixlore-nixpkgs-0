From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] networkmanager: 1.56.0 -> 1.58.0
Date: Mon, 03 Aug 2026 00:20:33 +0000
Message-ID: <548280.rc3700693738@nixpkgs.nixlore.dev>
In-Reply-To: <548280.patch.a61e0179cbd3@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev> <548280.patch.a61e0179cbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280#discussion_r3700693738
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
> @@ -144,43 +165,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    gettext
> +    perl
>      pkg-config
>      vala
> -    gobject-introspection
> -    perl
> -    elfutils # used to find jansson soname
> +    udevCheckHook

```diff
diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index c229a5b0eb8e..aa5d4b8ad957 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -176,7 +176,6 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     pkg-config
     vala
-    udevCheckHook
 
     # Docs
     gtk-doc
@@ -250,6 +249,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ${buildPackages.networkmanager.man} $man
   '';
 
+  nativeInstallCheckInputs = [ udevCheckHook ];
   doInstallCheck = true;
 
   passthru = {

```
