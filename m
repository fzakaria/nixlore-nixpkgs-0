From: "redshiftltd" <redshiftltd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Fri, 12 Sep 2025 18:26:20 +0000
Message-ID: <438765.c3286408140@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3286408140
X-GitHub-Login: redshiftltd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on what kernel are you on ? (`uname -rv`)

uname -rv
6.12.44 #1-NixOS SMP PREEMPT_DYNAMIC Thu Aug 28 14:31:16 UTC 2025

For reference I ran this, which did not work.
```
  #Tailscale
  services.tailscale = {
        enable = true;
       package = pkgs.tailscale.overrideAttrs { doCheck = false; };
        useRoutingFeatures = "server";
        extraSetFlags = [
                "--accept-dns=false"
                ];
        };
```
rebooted, then this

```
  #Tailscale
  services.tailscale = {
        enable = true;
       package = pkgs.tailscale.overrideAttrs { doCheck = false; };
        useRoutingFeatures = "server";
        extraSetFlags = [
                "--accept-dns=false"
                ];
        };
```

I just ran `nixos-rebuild switch` with only this instead 
```
services.tailscale.package = pkgs.tailscale.overrideAttrs { doCheck = false; };
```
then reboot then this
```
  #Tailscale
  services.tailscale = {
        enable = true;
        useRoutingFeatures = "server";
        extraSetFlags = [
                "--accept-dns=false"
                ];
        };
```
and things still broke in the same way.
