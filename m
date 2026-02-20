From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: point various systemd daemons to /etc/static
Date: Fri, 20 Feb 2026 09:42:16 +0000
Message-ID: <491802.rc2832302407@nixpkgs.nixlore.dev>
In-Reply-To: <491802.patch.ba8e1547428a@nixpkgs.nixlore.dev>
References: <491802@nixpkgs.nixlore.dev> <491802.patch.ba8e1547428a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491802#discussion_r2832302407
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -807,6 +802,35 @@ in
> [...]
> +    # If you use the overlay mechanism to manage /etc, this is unnecessary
> +    # because either the overlay is mutable (and users can legitimately change
> +    # values without them being overridden) or it is immutable and systemd will
> +    # suggest to only make runtime changes.
> +    systemd.services."systemd-localed".environment = lib.mkMerge [
> +      {
> +        # This will only take effect once we have systemd v259
> +        SYSTEMD_XKB_DIRECTORY = "/etc/X11/xkb";

As far as I can tell from systemd source on current main, this only affects localectl and not localed?
