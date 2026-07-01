From: "BelgianDev" <BelgianDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.network WireGuard: PublicKeyFile fails to load peer despite valid perms/format, falls back to no encryption ('Required key not available')
Date: Wed, 01 Jul 2026 11:24:45 +0000
Message-ID: <474737.c4853893905@nixpkgs.nixlore.dev>
In-Reply-To: <474737@nixpkgs.nixlore.dev>
References: <474737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474737#issuecomment-4853893905
X-GitHub-Login: BelgianDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue also seem to happen with `networking.wireguard.interfaces.<name>.privateKeyFile` whithout using the `useNetworkd` option, my theory is that the whole legacy script method is now broken,

I'm not familiar with the systemd.network options but here is a config using the `networking.wireguard` which seems to achieve the same result (correct me if I'm wrong):
```nix
networking.wireguard = {
      useNetworkd = true;

      interfaces.wg0 = {
        ips = [ cfg.localAddress ];
        listenPort = 51820;

        privateKeyFile = cfg.privateKeyFile;

        peers = [ 
          {
            publicKey = "d599yMLsdVFEWz0mnkpOYNtEuQ+hn/B5WpNNTLioiwA=";
            allowedIPs = [ "10.10.10.1/32" "192.168.0.0/24" ];
            endpoint = "example.com:51820";
            persistentKeepalive = 22;
          } 
        ];
      };
    };
};
```
All options are available here: https://search.nixos.org/options?channel=26.05&query=networking.wireguard
