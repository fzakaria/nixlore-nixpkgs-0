From: "ZachDavies" <ZachDavies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LycheeSlicer: fix mainProgram, wayland and extraPkgs, add maintainer ZachDavies
Date: Sun, 10 Aug 2025 10:51:30 +0000
Message-ID: <432482.rc2265227196@nixpkgs.nixlore.dev>
In-Reply-To: <432482.rc2265224353@nixpkgs.nixlore.dev>
References: <432482@nixpkgs.nixlore.dev> <432482.rc2265224353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432482#discussion_r2265227196
X-GitHub-Login: ZachDavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/LycheeSlicer/package.nix b/pkgs/by-name/ly/LycheeSlicer/package.nix
> @@ -39,16 +41,18 @@ appimageTools.wrapType2 {
>      install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
>    '';
>  
> -  extraLibraries = [
> +  extraPkgs = pkgs: with pkgs; [

building[nix@nixos:/etc/nixos/custom]$ export NIXPKGS_ALLOW_UNFREE=1

[nix@nixos:/etc/nixos/custom]$ nix-build -E 'with import <nixpkgs> {}; callPackage ./lychee.nix {}'
/nix/store/4b126ylnpz3am75dh26gq44ns81wg83v-LycheeSlicer-7.4.2

[nix@nixos:/etc/nixos/custom]$ cd /nix/store/4b126ylnpz3am75dh26gq44ns81wg83v-LycheeSlicer-7.4.2

[nix@nixos:/nix/store/4b126ylnpz3am75dh26gq44ns81wg83v-LycheeSlicer-7.4.2]$ ls
 bin   share

[nix@nixos:/nix/store/4b126ylnpz3am75dh26gq44ns81wg83v-LycheeSlicer-7.4.2]$ cd bin

[nix@nixos:/nix/store/4b126ylnpz3am75dh26gq44ns81wg83v-LycheeSlicer-7.4.2/bin]$ ls
 LycheeSlicer

[nix@nixos:/nix/store/4b126ylnpz3am75dh26gq44ns81wg83v-LycheeSlicer-7.4.2/bin]$ ./LycheeSlicer
isStaging undefined
isLocal undefined
Settings  {

i got this and it worked for me both through the desktop icon and from terminal

I think you are using the previous version 7.3.2, this is 7.4.2
