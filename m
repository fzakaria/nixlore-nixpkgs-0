From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Thu, 25 Jun 2026 03:51:51 +0000
Message-ID: <512577.rc3471750363@nixpkgs.nixlore.dev>
In-Reply-To: <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r3471750363
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/nspawn.nix b/nixos/modules/system/boot/systemd/nspawn.nix
> @@ -180,23 +232,14 @@ in
> [...]
> +        value.source = value.unit;
> +      }) cfg;
>      in
>      mkMerge [
>        (mkIf (cfg != { }) {
> -        environment.etc."systemd/nspawn".source = mkIf (cfg != { }) (generateUnits {
> -          allowCollisions = false;
> -          type = "nspawn";

If we're not using `generateUnits` anymore then we need to delete the nspawn code from the `generateUnits` function.
