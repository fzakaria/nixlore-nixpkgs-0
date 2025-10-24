From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: `tailscaled-autoconnect.service` prevents `multi-user.target` from reaching "active" state when server errors
Date: Fri, 24 Oct 2025 09:40:41 +0000
Message-ID: <430756.c3442163491@nixpkgs.nixlore.dev>
In-Reply-To: <430756@nixpkgs.nixlore.dev>
References: <430756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430756#issuecomment-3442163491
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > tailscaled-autoconnect.service currently runs forever if tailscaled fails to connect.
> 
> This should be resolved now in nixos-unstable after [#396399](https://github.com/NixOS/nixpkgs/pull/396399). If not, I would be interested to hear.

Tailscale is still preventing `multi-user.target` when im not connected to the internet, which stops me from entering my wayland session. I can reproduce this everytime by turning the internet off on my laptop and restarting, both in stable and unstable versions of tailscale.

Adding this mentioned above fixes the issue:
```nix
systemd.services.tailscaled-autoconnect.serviceConfig.Type = lib.mkForce "simple";
```

tailscale config:
```nix
{
  config,
  inputs,
  pkgs,
  ...
}:
{
  services.tailscale = {
    enable = true;
    package = pkgs.unstable.tailscale;
    authKeyFile = config.age.secrets.tailscale.path;
    openFirewall = true;
    useRoutingFeatures = "client";
    extraUpFlags = [
      "--ssh"
    ];
  };

  networking.firewall = {
    trustedInterfaces = [
      "tailscale0"
    ];
  };
}
```
journalctl logs:
```
Oct 24 05:30:56 boron tailscaled[1100]: bootstrapDNS("derp10d.tailscale.com", "2607:f740:14::500") for "log.tailscale.com" error: Get "https://derp10d.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp [2607:f740:14::500]:443: connect: network is unreachable
Oct 24 05:30:56 boron tailscaled[1100]: trying bootstrapDNS("derp9.tailscale.com", "207.148.3.137") for "log.tailscale.com" ...
Oct 24 05:30:56 boron tailscaled[1100]: bootstrapDNS("derp9.tailscale.com", "207.148.3.137") for "log.tailscale.com" error: Get "https://derp9.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp 207.148.3.137:443: connect: network is unreachable
Oct 24 05:30:56 boron tailscaled[1100]: trying bootstrapDNS("derp26c.tailscale.com", "2a01:4f8:1c1c:5c70::1") for "log.tailscale.com" ...
Oct 24 05:30:56 boron tailscaled[1100]: bootstrapDNS("derp26c.tailscale.com", "2a01:4f8:1c1c:5c70::1") for "log.tailscale.com" error: Get "https://derp26c.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp [2a01:4f8:1c1c:5c70::1]:443: connect: network is unreachable
Oct 24 05:30:56 boron tailscaled[1100]: trying bootstrapDNS("derp5f.tailscale.com", "172.105.166.103") for "log.tailscale.com" ...
Oct 24 05:30:56 boron tailscaled[1100]: bootstrapDNS("derp5f.tailscale.com", "172.105.166.103") for "log.tailscale.com" error: Get "https://derp5f.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp 172.105.166.103:443: connect: network is unreachable
Oct 24 05:30:56 boron tailscaled[1100]: trying bootstrapDNS("derp8g.tailscale.com", "2a00:dd80:3a::ed") for "log.tailscale.com" ...
Oct 24 05:30:56 boron tailscaled[1100]: bootstrapDNS("derp8g.tailscale.com", "2a00:dd80:3a::ed") for "log.tailscale.com" error: Get "https://derp8g.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp [2a00:dd80:3a::ed]:443: connect: network is unreachable
Oct 24 05:30:56 boron tailscaled[1100]: trying bootstrapDNS("derp20c.tailscale.com", "205.147.105.30") for "log.tailscale.com" ...
Oct 24 05:30:56 boron tailscaled[1100]: bootstrapDNS("derp20c.tailscale.com", "205.147.105.30") for "log.tailscale.com" error: Get "https://derp20c.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp 205.147.105.30:443: connect: network is unreachable
Oct 24 05:30:56 boron tailscaled[1100]: trying bootstrapDNS("derp11.tailscale.com", "2600:1f1e:ee4:5611:ec5c:1736:d43b:a454") for "log.tailscale.com" ...
Oct 24 05:30:56 boron tailscaled[1100]: bootstrapDNS("derp11.tailscale.com", "2600:1f1e:ee4:5611:ec5c:1736:d43b:a454") for "log.tailscale.com" error: Get "https://derp11.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp [2600:1f1e:ee4:5611:ec5c:1736:d43b:a454]:443: connect: network is unreachable
Oct 24 05:30:56 boron tailscaled[1100]: logtail: internet down; waiting
Oct 24 05:30:57 boron tailscaled-autoconnect-start[1370]: State = NoState
Oct 24 05:30:57 boron tailscaled-autoconnect-start[1370]: State = NoState
Oct 24 05:30:58 boron tailscaled-autoconnect-start[1370]: State = NoState
Oct 24 05:30:58 boron tailscaled-autoconnect-start[1370]: State = NoState
Oct 24 05:30:59 boron tailscaled-autoconnect-start[1370]: State = NoState
Oct 24 05:30:59 boron tailscaled-autoconnect-start[1370]: State = NoState
Oct 24 05:31:00 boron tailscaled-autoconnect-start[1370]: State = NoState
Oct 24 05:31:00 boron tailscaled-autoconnect-start[1370]: State = NoState
Oct 24 05:31:01 boron tailscaled-autoconnect-start[1370]: State = NoState
Oct 24 05:31:01 boron tailscaled-autoconnect-start[1370]: State = NoState
```
