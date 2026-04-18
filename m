From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: pin electron to 39; add prince213 as maintainer
Date: Sat, 18 Apr 2026 09:04:23 +0000
Message-ID: <510075.rc3104908794@nixpkgs.nixlore.dev>
In-Reply-To: <510075.rc3104677719@nixpkgs.nixlore.dev>
References: <510075@nixpkgs.nixlore.dev> <510075.rc3104677719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510075#discussion_r3104908794
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -3,7 +3,7 @@
>    fetchurl,
>    lib,
>    makeWrapper,
> -  electron,
> +  electron_39, # https://github.com/NixOS/nixpkgs/pull/510075

this doesn't work as far as i can tell:
```diff
❯ git diff
diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index f60ea4f2e9c3..92dd75ed2a63 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -4,6 +4,7 @@
   lib,
   makeWrapper,
   electron_39, # https://github.com/NixOS/nixpkgs/pull/510075
+  electron ? electron_39,
   makeDesktopItem,
   imagemagick,
   autoPatchelfHook,
@@ -80,7 +81,7 @@ let
     installPhase = ''
       runHook preInstall
       mkdir -p $out/bin
-      makeWrapper ${electron_39}/bin/electron $out/bin/obsidian \
+      makeWrapper ${electron}/bin/electron $out/bin/obsidian \
         --add-flags $out/share/obsidian/app.asar \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-wayland-ime=true --wayland-text-input-version=3}}" \
         --add-flags ${lib.escapeShellArg commandLineArgs}
```
and then running
```
NIXPKGS_ALLOW_UNFREE=1 nix derivation show .#obsidian --impure | grep electron
```
yields output containing `"/nix/store/c76kf5x9isqycq0zb2mzrmgpp29b7895-electron-41.2.0.drv": {`
am i doing something wrong?
