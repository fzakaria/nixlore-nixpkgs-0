From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Thu, 25 Jun 2026 03:55:32 +0000
Message-ID: <512577.rc3471764956@nixpkgs.nixlore.dev>
In-Reply-To: <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r3471764956
X-GitHub-Login: ElvishJerricco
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

Seems like there's no point in the extra `nspawn-inst` derivation in this case; it could just return `"${makeUnit name def}/${shellEscape name}"`.
