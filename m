From: "betaigeuze" <betaigeuze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Thu, 14 May 2026 20:58:40 +0000
Message-ID: <509038.c4454682067@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4454682067
X-GitHub-Login: betaigeuze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to write it all up.
I gave it a shot, but ran into some new issues with the PR.

Here's my whole `crowdsec.nix` module with your added changes.
(note that I added your files inside my repo, in a `tmp/` folder, so I didn't have to rebuild with `--impure` flag.

```nix
{
  lib,
  config,
  pkgs,
  ...                                                                              
}:
let
  crowdsec-package = pkgs.callPackage ../../tmp/package.nix { };
in
{

  disabledModules = [
    "services/security/crowdsec.nix"
    "services/security/crowdsec-firewall-bouncer.nix"
  ];

  imports = [
    ../../tmp/crowdsec-modules/crowdsec.nix
    ../../tmp/crowdsec-modules/crowdsec-firewall-bouncer.nix
  ];

  options = {
    crowdsec.enable = lib.mkEnableOption "Enables my crowdsec config";
  };

  config = lib.mkIf config.crowdsec.enable {
    services.crowdsec = {
      enable = true;
      package = crowdsec-package;

      settings.config = {
        api.server = {
          enable = true;
          listen_uri = "127.0.0.1:8081";
          console_path = "/var/lib/crowdsec/state/console.yaml";
          console_path = "/var/lib/crowdsec/state/console.yaml";
        };
        crowdsec_service.console_context_path = "/var/lib/crowdsec/state/console.yaml";
        lapi.credentialsFile = "/var/lib/crowdsec/state/lapi-credentials.yaml";
        capi.credentialsFile = "/var/lib/crowdsec/state/online_api_credentials.yaml";
      };
      hub.collections = [
        "crowdsecurity/sshd"
        "crowdsecurity-traefik"
      ];
    };
    services.crowdsec-firewall-bouncer = {
      enable = true;
      registerBouncer.enable = false;
      secrets.apiKeyPath = "/var/lib/crowdsec-firewall-bouncer/api-key";
    };
    # I added this after running into an issue where `/etc/crowdsec/` wasn't writeable.
    # I had this as part of my original config, where it helped, but tried without it first.
    systemd.services.crowdsec.serviceConfig.DynamicUser = lib.mkForce false;                 
    systemd.services.crowdsec-firewall-bouncer.serviceConfig.DynamicUser = lib.mkForce false;
  };
}
```

# The issues I encountered:
## I get the following error for `crowdsec-setup.service` in the logs:
```bash
nixos systemd[1]: Starting CrowdSec setup service...                                        
nixos crowdsec-setup[144672]: Creating directories...                                       
nixos crowdsec-setup[144672]: Installing notification plugins...                            
nixos crowdsec-setup[144672]: Creating files...                                             
nixos crowdsec-setup[144672]: Updating hub...                                               
nixos crowdsec-setup[144685]: Error: /etc/crowdsec/config.yaml: yaml: unmarshal errors:     
nixos crowdsec-setup[144685]:   line 58: field capi not found in type csconfig.Config       
nixos crowdsec-setup[144685]:   line 60: field lapi not found in type csconfig.Config       
nixos systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
```
I looked at the content of `/etc/crowdsec/config.yaml` and can confirm that it doesn't contain either of the 2 fields. However, when looking up the [valid fields](https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#configuration-directives), I was confused, because there is neither a `capi` nor a `lapi` top level field mentioned in there. So not sure what's going on there.

## `DynamicUser` write issues
As you can see in my module config, I first removed, but then re-added the systemd overwrites for `DynamicUser`. 
```nix
systemd.services.crowdsec.serviceConfig.DynamicUser = lib.mkForce false;
systemd.services.crowdsec-firewall-bouncer.serviceConfig.DynamicUser = lib.mkForce false;
```
This had initially solved my issues with `/etc/crowdsec` not being writable, but I wanted to test if this changed with the updates in your PR.
It seems it didn't (for me), so I added it back in. This did fix the write issue right away, but caused another issue:
```bash
May 14 22:28:30 nixos (crowdsec)[144694]: crowdsec.service: Failed to determine credentials for user 'crowdsec': Unknown user
May 14 22:28:30 nixos (crowdsec)[144694]: crowdsec.service: Failed at step USER spawning /nix/store/b4qhpga13nhhcm5by9h105fzh72vd7zx-crowdsec-1.7.6/bin/crowdsec: Invalid argument
```

Let me know if this makes any sense to you and I'm happy to try out other suggestions.
