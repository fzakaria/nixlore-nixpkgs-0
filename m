From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Thu, 25 Jun 2026 04:03:18 +0000
Message-ID: <512577.rc3471792529@nixpkgs.nixlore.dev>
In-Reply-To: <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r3471792529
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

Actually, we probably just shouldn't be using `makeUnit` for this anymore. The relationship between `nspawn` and units doesn't really make sense here, so if we're going to be changing how this is structured, we should just change it to use the `settingsToSections` function like all the other newer options do, e.g. `services.resolved.settings` / `services.logind.settings` / `systemd.settings`, which all use the same `attrsOf unitOption` type and `settingsToSections` function.
