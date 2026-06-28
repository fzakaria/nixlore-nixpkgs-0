From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: new systemd-networkd integration
Date: Sun, 28 Jun 2026 17:29:59 +0000
Message-ID: <516073.c4826857104@nixpkgs.nixlore.dev>
In-Reply-To: <516073@nixpkgs.nixlore.dev>
References: <516073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516073#issuecomment-4826857104
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference, the following networkd config work for me
```
    systemd.network.networks = {
      "40-wwan" = {
        matchConfig.Type = "wwan";
        networkConfig = {
          LLDP = false;
          LinkLocalAddressing = false;
          IPv6AcceptRA = false;
        };
        mobileNetworkConfig = {
          # Defaults to unset and no attempt to establish the connection is made
          APN = "internet";
          IPFamily = "both";
        };
      };
    };
 ```
 See also https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html.
 
 We have to set APN for automatic connection though "internet" might not be semantically correct.

Not sure if systemd-networkd will support using default apn acquired from modem's bearer so we will be free of specifing APN.
For now, i would suggest make networking.modemmanager.apn a `nullor string` option.

BTW, A typical networkManager configuration looks like

```
    ensureProfiles.profiles = {
      wwan0 = {
        connection = {
          autoconnect = "true";
          id = "wwan0";
          interface-name = "cdc-wdm0";
          type = "gsm";
          mptcp-flags = 1;
        };
        ipv4 = {
          method = "auto";
          route-metric = "400";
        };
        ipv6 = {
          method = "auto";
          route-metric = "400";
        };
        gsm = {
          apn = "internet";
        };
      };
    };
```
but i am not sure how to make interface-name = "cdc-wdm0"; generic in case we are using a pcie modem.
