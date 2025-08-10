From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LycheeSlicer: fix mainProgram, wayland and extraPkgs, add maintainer ZachDavies
Date: Sun, 10 Aug 2025 10:58:09 +0000
Message-ID: <432482.rc2265229677@nixpkgs.nixlore.dev>
In-Reply-To: <432482.rc2265224353@nixpkgs.nixlore.dev>
References: <432482@nixpkgs.nixlore.dev> <432482.rc2265224353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432482#discussion_r2265229677
X-GitHub-Login: acid-bong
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

```suggestion
  extraPkgs = _: [
```
since you're using those packages from top args and not from `pkgs`, you can simplify this line
