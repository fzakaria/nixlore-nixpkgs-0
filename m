From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Tue, 07 Jul 2026 22:02:39 +0000
Message-ID: <512577.rc3539943297@nixpkgs.nixlore.dev>
In-Reply-To: <512577.rc3471750363@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.rc3471750363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r3539943297
X-GitHub-Login: m1cr0man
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

The only thing there is the typeDir entry, I don't see the point removing it for now in case someone is using it for some reason elsewhere.
