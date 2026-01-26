From: "ipsavitsky" <ipsavitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silverbullet: plugs not packaged with the server
Date: Mon, 26 Jan 2026 20:29:08 +0000
Message-ID: <483982.c3801613706@nixpkgs.nixlore.dev>
In-Reply-To: <483982@nixpkgs.nixlore.dev>
References: <483982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483982#issuecomment-3801613706
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `spaceDir` has the following permissions
```
drwxr-xr-x  9 silverbullet    silverbullet    4096 Jan 22 19:43 silverbullet
```
silverbullet uses the same user:
```
[Unit]
After=network.target
Description=Silverbullet service

[Service]
Environment="xxx"
Environment="xxx"
Environment="TZDIR=xxx"
EnvironmentFile=xxx
ExecStart=/nix/store/bv0lqdbz0wafl8rv4vd2s976vdhvxdix-silverbullet-2.3.0/bin/silverbullet --port 3000 --hostname '127.0.0.1' '/var/lib/silverbullet'
Group=silverbullet
Restart=on-failure
StateDirectory=silverbullet
Type=simple
User=silverbullet

[Install]
WantedBy=multi-user.target
```

Here is the link to my configuration - https://github.com/ipsavitsky/ipsavitsky/blob/main/hosts/apollo/silverbullet.nix
This config uses the version from mainline (2.0.0). To run from nixpkgs-unstable I set the silverbullet service to
```nix
  services.silverbullet =
  let
    pkgs_unstable = import inputs.nixpkgs-unstable { inherit (pkgs) system; };
  in {
    enable = true;
    package = pkgs_unstable.silverbullet;
    envFile = config.sops.secrets."silverbullet/environment".path;
  };
```
