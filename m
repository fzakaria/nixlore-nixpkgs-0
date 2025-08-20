From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gotosocial: startup after boot (or restarted network) fails when configured to use s3
Date: Wed, 20 Aug 2025 04:33:34 +0000
Message-ID: <429761.c3204154607@nixpkgs.nixlore.dev>
In-Reply-To: <429761@nixpkgs.nixlore.dev>
References: <429761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429761#issuecomment-3204154607
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @Follpvosten! Totally get the frustration with boot order and minio.

If you read the [systemd NETWORK_ONLINE documentation](https://systemd.io/NETWORK_ONLINE/), it pretty strongly discourages sequencing things like network services after the `network-online.target`. Excerpt copied here:

> It is strongly recommended not to make use of this target [network-online.target] too liberally: for example network server software should generally not pull this in (since server software generally is happy to accept local connections even before any routable network interface is up). Its primary purpose is network client software that cannot operate without network.

If you scan through the NixOS repo, most other NixOS modules don't depend on `network-online.target` either.

However, if you want to change the behavior on your own machine, you should be able to override the systemd after parameter directly yourself:

```nix
{
  systemd.services.gotosocial = {
    after = [ "network-online.target" ];
    wantedBy = [ "network-online.target" ];
  };
  services.gotosocial.enable = true;
}
```

Or you can sequence it after `minio.service` as well if you want:

```nix
{
  services.minio.enable = true;

  # Manually sequence gotosocial after minio, and create a 'wanted' dependency
  systemd.services.gotosocial = {
    after = [ "minio.service" ];
    wantedBy = [ "minio.service" ];
  };
  services.gotosocial.enable = true;
}
```

Let me know if that helps!
