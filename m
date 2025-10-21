From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer: add new options to customize sd-card image creation
Date: Tue, 21 Oct 2025 13:48:55 +0000
Message-ID: <450774.rc2448407318@nixpkgs.nixlore.dev>
In-Reply-To: <450774.patch.f5ae72b1c104@nixpkgs.nixlore.dev>
References: <450774@nixpkgs.nixlore.dev> <450774.patch.f5ae72b1c104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450774#discussion_r2448407318
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -333,7 +347,7 @@ in
>            ${pkgs.parted}/bin/partprobe
>            ${pkgs.e2fsprogs}/bin/resize2fs $rootPart
>          '';
> -        nixPathRegistrationFile = config.sdImage.nixPathRegistrationFile;
> +        inherit (config.sdImage) nixPathRegistrationFile;

>        nixPathRegistrationFile = config.sdImage.nixPathRegistrationFile;

This change is unrelated. And `inherit` isn't better as in clearer.
