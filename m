From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: do not start at boot when used as NetworkManager backend
Date: Sun, 29 Nov 2026 11:46:29 +0000
Message-ID: <563952.rc4731245695@nixpkgs.nixlore.dev>
In-Reply-To: <563952.patch.d13ebcc2a563@nixpkgs.nixlore.dev>
References: <563952@nixpkgs.nixlore.dev> <563952.patch.d13ebcc2a563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563952#discussion_r4731245695
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -85,7 +87,11 @@ in
> [...]
>      systemd.services.iwd = {
>        path = [ config.networking.resolvconf.package ];
> -      wantedBy = [ "multi-user.target" ];
> +      # When NetworkManager is used with the iwd backend, iwd is started on-demand
> +      # via D-Bus activation by NetworkManager. Starting iwd eagerly at boot causes
> +      # a race condition with udev interface initialization when DefaultInterface
> +      # quirk is active.
> +      wantedBy = mkDefault (optional (!isNetworkManagerBackend) "multi-user.target");

This can break existing setups where users add their own `wantedBy` entries, which used to add to the default value but would now override it instead.

I think this also works and keeps existing behaviour for people using iwd standalone:
```suggestion
      wantedBy = mkIf (!isNetworkManagerBackend) [ "multi-user.target" ];
```
