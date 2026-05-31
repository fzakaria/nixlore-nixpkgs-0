From: "jeantil" <jeantil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec-firewall-bouncer: no longer autoregisters with lapi after 26.05 upgrade
Date: Sun, 31 May 2026 21:06:52 +0000
Message-ID: <526506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526506
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

after upgrading (switch) from 25.11 to 26.05 the crowdsec-firewall-bouncer fails to start 
`journalctl -ru  crowdsec-firewall-bouncer.service ` says

```
May 31 22:52:55 eidos systemd[1]: Failed to start CrowdSec Firewall Bouncer.
May 31 22:52:55 eidos systemd[1]: crowdsec-firewall-bouncer.service: Failed with result 'exit-code'.
May 31 22:52:55 eidos systemd[1]: crowdsec-firewall-bouncer.service: Control process exited, code=exited, status=243/CREDENTIALS
May 31 22:52:55 eidos (pannpshbkrx5mgwpkmvsnvlwd32h36hr-crowdsec-firewall-bouncer-config)[1823774]: crowdsec-firewall-bouncer.service: Failed at step CREDENTIALS spawning /nix/store/pannpshbkrx5mgwpkmvsnvlwd32h36>
May 31 22:52:55 eidos (pannpshbkrx5mgwpkmvsnvlwd32h36hr-crowdsec-firewall-bouncer-config)[1823774]: crowdsec-firewall-bouncer.service: Failed to set up credentials: No such file or directory
May 31 22:52:55 eidos systemd[1]: Starting CrowdSec Firewall Bouncer...
```

### Steps to reproduce

include the following module in your config under 25.11 ( you will need to provide your own credentials
```
{ config, pkgs, ... }:
{
  services = {
    crowdsec = {
      enable = true;
      autoUpdateService = true;
      openFirewall = true;
      settings = {
        general = {
          api = {
            server = {
              enable = true;
            };
          };
        };
        lapi = {
          credentialsFile = "/var/lib/crowdsec/lapi-credentials.yaml";
        };
        capi = {
          credentialsFile = "/var/lib/crowdsec/online_api_credentials.yaml";
        };
        console = {
          tokenFile = "/etc/crowdsec.token";
        };
      };
      localConfig = {
        acquisitions = [
          {
            source = "journalctl";
            journalctl_filter = [ "_SYSTEMD_UNIT=nginx.service" ];
            labels = {
              type = "syslog";
            };
          }
        ];
      };
      hub = {
        collections = [
          "crowdsecurity/linux"
          "crowdsecurity/nginx"
        ];
        postOverflows = [
          "crowdsecurity/auditd-nix-wrappers-whitelist-process"
        ];
      };
    };
    crowdsec-firewall-bouncer = {
      enable = true;
    };
  };
  systemd.tmpfiles.rules = [
    "d /var/lib/crowdsec 0755 ${config.services.crowdsec.user} ${config.services.crowdsec.group}"
    "f /var/lib/crowdsec/online_api_credentials.yaml 0600 ${config.services.crowdsec.user} ${config.services.crowdsec.group}"
  ];

  networking = {
    firewall = {
      allowedTCPPorts = [
        9428
        8428
        10428
      ];
    };
  };
}
```
the services start fine, upgrade to 26.05 and crowdsec-firewall-bouncer fails to start

### Expected behaviour

crowdsec-firewall-bouncer starts fine and automatically registers its credentials with the local lapi.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526506
