From: "onatustun" <onatustun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Sun, 30 Aug 2026 14:30:11 +0000
Message-ID: <552387.rc3889632394@nixpkgs.nixlore.dev>
In-Reply-To: <552387.rc3858279274@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev> <552387.rc3858279274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#discussion_r3889632394
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -36,87 +43,91 @@ let
> [...]
> -      --prefix PATH : ${ffmpeg}/bin \
> +      --prefix PATH : ${lib.strings.makeBinPath [ ffmpeg ]} \
>        --add-flags "backend.app.main:app"
>  
>      runHook postInstall
>    '';
>  
> +  passthru = {

https://nixos.org/manual/nixpkgs/stable/#sec-common-passthru-attributes

Reasoning for python being in passthru is so you can override and append (also why seperation between python and pythonPackages). And exposing frontend in passthru due to nix-update script https://github.com/Mic92/nix-update/#subpackages
