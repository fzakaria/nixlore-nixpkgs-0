From: "JohannesRudolph" <JohannesRudolph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman fails to connect container to macvlan network after netavark transition
Date: Sun, 19 Nov 2023 13:41:03 +0000
Message-ID: <250263.c1817859302@nixpkgs.nixlore.dev>
In-Reply-To: <250263@nixpkgs.nixlore.dev>
References: <250263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250263#issuecomment-1817859302
X-GitHub-Login: JohannesRudolph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the nixos modlue (or the podman nixpkg, not sure where this belongs properly) is missing the required systemd units to launch the netavark dhcp proxy. I was able to code these up in a small module imported from my `configuration.nix` and it seems to work. 

```nix
{ config, lib, pkgs, ... }:
{
  config =
    {
      # These files are nix implemetations of systemd files provided upstream in
      # https://github.com/containers/netavark/tree/v1.6.0/contrib/systemd/system

      systemd.sockets.netavark-dhcp-proxy =
        {
          description = "Netavark DHCP proxy socket";
          socketConfig = {

            SocketGroup = "podman";
            ListenStream = "%t/podman/nv-proxy.sock";
            SocketMode = "0660";
          };

          wantedBy = [ "sockets.target" ];
        };

      systemd.services.netavark-dhcp-proxy = {
        description = "Netavark DHCP proxy service";

        serviceConfig = {
          Type = "exec";
          ExecStart = "${pkgs.netavark}/bin/netavark dhcp-proxy -a 30";
        };

        after = [ "netavark-dhcp-proxy.socket" ];
        requires = [ "netavark-dhcp-proxy.socket" ];
        startLimitIntervalSec = 0;

        wantedBy = [ "default.target" ];
      };
    };
}
```

Unfortunately i'm too much of a nix noob to properly contribute this upstream (with proper configuration options etc. - not every podman user wants to use netavark or needs the dhcp proxy).
