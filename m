From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Add dataDir options
Date: Tue, 11 Aug 2026 00:47:23 +0000
Message-ID: <529250.c5247752649@nixpkgs.nixlore.dev>
In-Reply-To: <529250@nixpkgs.nixlore.dev>
References: <529250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529250#issuecomment-5247752649
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably not as that is not really well-supported by the systemd options. You can probably achieve what you want with a bind mount.

I do something like this

```nix
systemd.services.vaultwarden = {
    unitConfig = {
      RequiresMountsFor = "/mnt/data";
    };
    serviceConfig = {
      BindPaths = [ "/mnt/data/vaultwarden:/var/lib/vaultwarden" ];
    };
};
```

After our discussion on matrix.

I just forget remove my comment here.
