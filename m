From: "nooneknowspeter" <nooneknowspeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: need help setting up VPN on NixOS
Date: Thu, 02 Oct 2025 14:12:38 +0000
Message-ID: <431061.c3361408869@nixpkgs.nixlore.dev>
In-Reply-To: <431061@nixpkgs.nixlore.dev>
References: <431061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431061#issuecomment-3361408869
X-GitHub-Login: nooneknowspeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you got it working by any chance?

## L2TP IPSec tunnel

Got an L2TP -> IPSec tunnel working, unfortunately I haven't got the direct L2TP working but IPSec is fine for me  for now.

An empty `strongswan.conf` file has to be `/etc`.

`networkmanager-l2tp` works with `strongswan` and not `strongswan-swanctl` even with the empty `strongswan.conf` file.
```nix
{ pkgs, ... }:
{
  networking.firewall.checkReversePath = "loose";

  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
      networkmanager-fortisslvpn
      networkmanager-l2tp
      networkmanager-openvpn
    ];
  };

  programs = {
    nm-applet = {
      enable = true;
    };
  };

  services = {
    strongswan = {
      enable = true;
    };
  };

  environment.etc."strongswan.conf" = {
    text = '''';
  };

}
```
### Related issues

https://github.com/NixOS/nixpkgs/issues/375352
https://github.com/NixOS/nixpkgs/issues/217628
https://github.com/NixOS/nixpkgs/issues/64965#issuecomment-741920446
https://github.com/NixOS/nixpkgs/pull/340325

## OpenVPN

OpenVPN worked from the very beginning, is just that the servers or the server I chose from VPNGate uses a `AES-128-CBC cipher`.

In my logs I get
```
OPTIONS ERROR: failed to negotiate cipher with server.  Add the server's cipher ('AES-128-CBC') to --data-ciphers (currently 'AES-256-GCM:AES-128-GCM:CHACHA20-POLY1305') if you want to connect to this server.
```
Unfortunately it is a pain in the ass to change it, though I could have just added it in the client .ovpn configuration like: `data-ciphers AES-128-CBC:AES-256-GCM:AES-128-GCM:CHACHA20-POLY1305` but to no avail.

I edited the connection in `/etc/NetworkManager/system-connections/<connection-name>` then add the `data-ciphers` line to it
```
[vpn]
cipher=AES-128-CBC
data-ciphers=AES-128-CBC:AES-256-GCM:AES-128-GCM:CHACHA20-POLY1305
```
then reload `nmcli` with `sudo nmcli connection reload` and start the connection.

### Related issues

https://github.com/NixOS/nixpkgs/issues/24808
