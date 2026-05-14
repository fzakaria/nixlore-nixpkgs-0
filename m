From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Thu, 14 May 2026 22:35:17 +0000
Message-ID: <509038.c4455271764@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4455271764
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was confused, because there is neither a capi nor a lapi top level field mentioned in there. So not sure what's going on there.

https://emojis.tornaxo7.de/peepoYes.png yes, there's no `capi` or `lapi` because the [`services.crowdsec.settings.`](https://search.nixos.org/options?channel=25.11&query=crowdsec#show=option%253Aservices.crowdsec.settings) is a custom option of the current nixos-module.

In my PR `services.crowdsec.settings.config` reflects the _actual_ config file. So you need to use different. fields:
```nix
{...}:
{
  services.crowdsec.settings.config = {
    api = {
      # In the same field as in the config file (https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#credentials_path)
      # Note: this is already the default. So you don't need to set it.
      client.credentials_path = "/var/lib/crowdsec/state/lapi-credentials.yaml";

      # Also in the same field as in the config file (https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#credentials_path-1)
      server.online_client.credentials_path = "/var/lib/crowdsec/state/online_api_credentials.yaml";
    };
  };
}
```
Also you are getting this error message:
```
crowdsec.service: Failed to determine credentials for user 'crowdsec': Unknown user
```
because the module doesn't actually declare a new user (and group) for you since we let systemd create a `DynamicUser` which is why
`DynamicUser` is set to `true`.

So please remove those lines:
```nix
systemd.services.crowdsec.serviceConfig.DynamicUser = lib.mkForce false;
systemd.services.crowdsec-firewall-bouncer.serviceConfig.DynamicUser = lib.mkForce false;
```
> As you can see in my module config, I first removed, but then re-added the systemd overwrites for DynamicUser.

You need to remove all previous directories first since we are now using a different user now for the crowdsec module.

So try to do a clean start:
```bash
sudo systemctl stop crowdsec.service

# remove its config and data directories
sudo rm -rf /etc/crowdsec /var/lib/crowdsec

# rebuild your config...
sudo nixos-rebuild test --flake <path>
# ... or just restart the service
sudo systemctl restart crowdsec.service
```
this should do it.
