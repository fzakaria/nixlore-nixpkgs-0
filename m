From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Mon, 25 Aug 2025 10:29:55 +0000
Message-ID: <435407.rc2297735798@nixpkgs.nixlore.dev>
In-Reply-To: <435407.patch.89526e117150@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev> <435407.patch.89526e117150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#discussion_r2297735798
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -5,164 +5,39 @@
> [...]
> -        Specifies what to do when the laptop lid is closed
> -        and another screen is added.
> +        Settings option for systemd-logind.
> +        See {manpage}`logind.conf(5)` for available options.
>        '';
> +      type = lib.types.submodule {
> +        freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
> +        options.KillUserProcesses = lib.mkOption {

This workaround might not be needed anymore at all, and we should probably drop this entirely (and add/update release notes).

tmux now spawns panes in separate cgroups, see https://github.com/tmux/tmux/pull/3514.
