From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: point various systemd daemons to /etc/static
Date: Fri, 20 Feb 2026 18:10:44 +0000
Message-ID: <491802.rc2834487047@nixpkgs.nixlore.dev>
In-Reply-To: <491802.rc2832302407@nixpkgs.nixlore.dev>
References: <491802@nixpkgs.nixlore.dev> <491802.rc2832302407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491802#discussion_r2834487047
X-GitHub-Login: nikstur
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

You're absolutely right, the docs are wrong about this: https://systemd.io/ENVIRONMENT/

After looking more into this, the patch seems entirely superfluous because this code path and env variable are only used to list the available keymaps...
