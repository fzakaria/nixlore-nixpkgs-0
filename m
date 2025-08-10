From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LycheeSlicer: fix mainProgram, wayland and extraPkgs, add maintainer ZachDavies
Date: Sun, 10 Aug 2025 10:42:44 +0000
Message-ID: <432482.rc2265224353@nixpkgs.nixlore.dev>
In-Reply-To: <432482.patch.a28ae98486b0@nixpkgs.nixlore.dev>
References: <432482@nixpkgs.nixlore.dev> <432482.patch.a28ae98486b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432482#discussion_r2265224353
X-GitHub-Login: Tarinaky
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

So I get /nix/store/8zvh91xmmarr8ms5lfc0z64yysdhbx4f-LycheeSlicer-7.3.2-extracted/lycheeslicer: error while loading shared libraries: libxshmfence.so.1: cannot open shared object file: No such file or directory
when I try to run the binary here...

I think it might actually want to be
  extraPkgs = pkgs: [
but I'm not sure why, that's just what I have in the version I've been running that works.
