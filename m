From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: clarify profileDir option documentation
Date: Wed, 29 Apr 2026 21:15:57 +0000
Message-ID: <514837.rc3164215907@nixpkgs.nixlore.dev>
In-Reply-To: <514837.patch.2e7933762974@nixpkgs.nixlore.dev>
References: <514837@nixpkgs.nixlore.dev> <514837.patch.2e7933762974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514837#discussion_r3164215907
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -76,7 +76,12 @@ in
>      profileDir = mkOption {
>        type = path;
>        default = "/var/lib/qBittorrent/";
> -      description = "the path passed to qbittorrent via --profile.";
> +      description = ''
> +        The path passed to qbittorrent via --profile.
> +        Please note that the resulting systemd service will be run with some very strict security controls,

"""
Note: this and any path defined in `serverConfig` pointing to `/home/*` will require overwriting `services.qbittorrent.serviceConfig.ProtectHome` to false.
"""
the above would be my recommendation for how to word this.
as for `PrivateUsers`, as per [FreeDesktop](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html?__goaway_challenge=meta-refresh&__goaway_id=c065dfc774e7416ea03735246247d849&__goaway_referer=https%3A%2F%2Fwww.google.com%2F#PrivateUsers=) only hides all other users & groups but the ones used by the service and root.
from what I can tell, disabling this protection would only be useful when the service user or group needs to access a path of another home directory it shares neither with, that use case seems bizarre, I'd also assume it to not work with typical sane home permissions.

similarly for `ProtectSystem`, as per [FreeDesktop](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html?__goaway_challenge=meta-refresh&__goaway_id=c065dfc774e7416ea03735246247d849&__goaway_referer=https%3A%2F%2Fwww.google.com%2F#ProtectSystem=) I cant see the use case for having a service like qbittorrent access what this protects.

and a nit-pick, the issue mentioned has been labelled an enhancement not bug report.
