From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stalwart: secret doesn't work with agenix
Date: Fri, 23 Jan 2026 07:55:11 +0000
Message-ID: <482937.c3788859719@nixpkgs.nixlore.dev>
In-Reply-To: <482937@nixpkgs.nixlore.dev>
References: <482937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482937#issuecomment-3788859719
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok... sorry for the noise... last post. Afterwards I'll take a break...

Alright. I used the following config:
```nix
{ config, ... }:
{
  age.secrets = {
    fallback-admin = {
      # password: `admin`
      file = ../../secrets/stalwart/fallback-admin.age;
    };
  };

  services = {
    stalwart-mail = {
      enable = true;
      openFirewall = true;
      credentials = {
        fallback-admin = config.age.secrets.fallback-admin.path;
      };
      settings = {
        server = {
          listener = {
            management = {
              bind = [ "[::]:50000" ];
              protocol = "http";
            };
          };
        };

        authentication.fallback-admin = {
          user = "admin";
          secret = "%{file:/run/credentials/stalwart-mail.service/fallback-admin}%";
        };
      };
    };
  };
}
```
After executing
```
sudo nixos-rebuild test --flake .
sudo systemctl restart stalwart-mail.service
```
I got the following output of `journalctl -eu stalwart-mail.service --no-pager`:
```
Jan 23 08:54:10 pc systemd[1]: Stopped Stalwart Server.
Jan 23 08:54:10 pc systemd[1]: stalwart-mail.service: Consumed 740ms CPU time, 121.3M memory peak, 6.7M written to disk, 54.8M incoming IP traffic, 155.2K outgoing IP traffic.
Jan 23 08:54:10 pc systemd[1]: Starting Stalwart Server...
Jan 23 08:54:10 pc systemd[1]: Started Stalwart Server.
Jan 23 08:54:10 pc stalwart[194747]: 2026-01-23T07:54:10Z INFO Starting Stalwart Server v0.14.1 (server.startup) version = "0.14.1"
Jan 23 08:54:10 pc stalwart[194747]: 2026-01-23T07:54:10Z INFO Webadmin resource unpacked (resource.webadmin-unpacked) path = "/var/cache/stalwart-mail/STALWART_WEBADMIN"
Jan 23 08:54:10 pc stalwart[194747]: 2026-01-23T07:54:10Z WARN Configuration build warning (config.build-warning) details = "WARNING for "resolver.public-suffix.0000": Database key defined in local configuration, this might cause issues. See https://stalw.art/docs/configuration/overview/#local-and-database-settings"
Jan 23 08:54:10 pc stalwart[194747]: 2026-01-23T07:54:10Z WARN Configuration build warning (config.build-warning) details = "WARNING for "webadmin.path": Database key defined in local configuration, this might cause issues. See https://stalw.art/docs/configuration/overview/#local-and-database-settings"
Jan 23 08:54:10 pc stalwart[194747]: 2026-01-23T07:54:10Z WARN Configuration build warning (config.build-warning) details = "WARNING for "resolver.type": Database key defined in local configuration, this might cause issues. See https://stalw.art/docs/configuration/overview/#local-and-database-settings"
Jan 23 08:54:10 pc stalwart[194747]: 2026-01-23T07:54:10Z WARN Configuration build warning (config.build-warning) details = "WARNING for "webadmin.resource": Database key defined in local configuration, this might cause issues. See https://stalw.art/docs/configuration/overview/#local-and-database-settings"
Jan 23 08:54:10 pc stalwart[194747]: 2026-01-23T07:54:10Z WARN Configuration build warning (config.build-warning) details = "WARNING for "spam-filter.resource": Database key defined in local configuration, this might cause issues. See https://stalw.art/docs/configuration/overview/#local-and-database-settings"
Jan 23 08:54:10 pc stalwart[194747]: 2026-01-23T07:54:10Z INFO Network listener started (network.listen-start) listenerId = "management", localIp = ::, localPort = 50000, tls = false
Jan 23 08:54:10 pc stalwart[194747]: 2026-01-23T07:54:10Z INFO Housekeeper process started (housekeeper.start)
Jan 23 08:54:11 pc stalwart[194747]: 2026-01-23T07:54:11Z INFO Downloading external resource (resource.download-external) details = "Downloaded ASN/Geo data", url = "https://cdn.jsdelivr.net/npm/@ip-location-db/asn/asn-ipv4.csv", elapsed = 532ms
Jan 23 08:54:11 pc stalwart[194747]: 2026-01-23T07:54:11Z INFO Downloading external resource (resource.download-external) details = "Downloaded ASN/Geo data", url = "https://cdn.jsdelivr.net/npm/@ip-location-db/asn/asn-ipv6.csv", elapsed = 294ms
Jan 23 08:54:12 pc stalwart[194747]: 2026-01-23T07:54:12Z INFO Downloading external resource (resource.download-external) details = "Downloaded ASN/Geo data", url = "https://cdn.jsdelivr.net/npm/@ip-location-db/geolite2-geo-whois-asn-country/geolite2-geo-whois-asn-country-ipv4.csv", elapsed = 349ms
Jan 23 08:54:12 pc stalwart[194747]: 2026-01-23T07:54:12Z INFO Downloading external resource (resource.download-external) details = "Downloaded ASN/Geo data", url = "https://cdn.jsdelivr.net/npm/@ip-location-db/geolite2-geo-whois-asn-country/geolite2-geo-whois-asn-country-ipv6.csv", elapsed = 445ms
```
Also checked if the file exists:
```
> sudo ls -l /run/credentials/stalwart-mail.service/fallback-admin
-r--r-----+ 1 root root 6 23. Jan 08:54 /run/credentials/stalwart-mail.service/fallback-admin
> sudo cat /run/credentials/stalwart-mail.service/fallback-admin
admin
```
