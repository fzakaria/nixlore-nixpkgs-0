From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Sun, 24 Aug 2025 13:19:15 +0000
Message-ID: <435407.rc2296658555@nixpkgs.nixlore.dev>
In-Reply-To: <435407.rc2292894212@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev> <435407.rc2292894212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#discussion_r2296658555
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -6,166 +6,58 @@
> [...]
> +        See {manpage}`logind.conf(5)` for available options.
>        '';
> +      type = lib.types.submodule {
> +        freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
> +      };
> +      default = {
> +        KillUserProcesses = false;
> +      };

Interesting, 7 years ago... i wonder whether their default was just wrong or whether systemd changed the default since? If there is no good reason, we might even want to consider removing that default definition completely, but i'd be interested what the other systemd maintainers here think.
