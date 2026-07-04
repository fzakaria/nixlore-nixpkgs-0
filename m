From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Sat, 04 Jul 2026 18:07:59 +0000
Message-ID: <512577.rc3523642043@nixpkgs.nixlore.dev>
In-Reply-To: <512577.rc3471792529@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.rc3471792529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r3523642043
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/nspawn.nix b/nixos/modules/system/boot/systemd/nspawn.nix
> @@ -102,49 +102,97 @@ let
> [...]
> +
>      };
>  
> -  };
> +  makeUnit' =
> +    name: def:
> +    if def.extraDrvConfig == null || !def.enable then
> +      pkgs.runCommand "nspawn-inst" { } "cat ${makeUnit name def}/${shellEscape name} > $out"

I opted to keep the Exec/Files/Network suboptions for the sake of documentation but this is otherwise switched to the new pattern now.
