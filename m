From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Mon, 19 Oct 2026 14:09:06 +0000
Message-ID: <564752.rc4314803124@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4314803124
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
> @@ -60,12 +60,24 @@ Additionally, if you prefer to use the friendly GUI,
> [...]
> +nordvpn mesh peer list
> +```
> +
> +Peer hostnames (e.g. `some-peer.nord`) do not resolve, since that would
> +require making `/etc/hosts` writable, which conflicts with NixOS's
> +declarative `/etc`. As a workaround you can connect to peers by their meshnet IP
> +instead.
> +

Could you add an example. Something like

```
  networking.hosts = {
    "1.2.3.4" = [ "some-alias" ];
  };
```
