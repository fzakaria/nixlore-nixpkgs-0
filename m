From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LycheeSlicer: fix mainProgram, wayland and extraPkgs, add maintainer ZachDavies
Date: Sun, 10 Aug 2025 10:51:19 +0000
Message-ID: <432482.rc2265227156@nixpkgs.nixlore.dev>
In-Reply-To: <432482.rc2265224353@nixpkgs.nixlore.dev>
References: <432482@nixpkgs.nixlore.dev> <432482.rc2265224353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432482#discussion_r2265227156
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

Yeah, I haven't wanted to fix it without someone to test it because nobody is reporting it broken so I was worried if I tried to fix it, it'd break everyone elses setup... Hence why I've been sat on a version that works that's not in nixpkgs :s
