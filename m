From: "peterkmet" <peterkmet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 15 Feb 2026 18:56:37 +0000
Message-ID: <446307.c3905001685@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3905001685
X-GitHub-Login: peterkmet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing PR #446307 - commit 4b22b83 (verified via nix-prefetch-url hash match)
Tested on NixOS 26.05 (nixos-vm on Proxmox). Clean install - all CrowdSec state directories removed before each test.
What works well:

CrowdSec engine starts and runs correctly
Hub collections install declaratively
Acquisitions (journalctl + file sources) work
Parsers load and process logs correctly
Prometheus metrics work

**Issue 1**: Firewall bouncer register - credentials permissions
The register service runs successfully and creates /var/lib/private/crowdsec-firewall-bouncer-register/api-key.cred, but the file is owned by nobody:nogroup with 0600 permissions. The bouncer service (separate DynamicUser) cannot read it via LoadCredential, failing with:
Failed to set up credentials: Protocol error
Manual workaround:
chmod 644 /var/lib/private/crowdsec-firewall-bouncer-register/api-key.cred
chmod 755 /var/lib/private/crowdsec-firewall-bouncer-register/
systemctl restart crowdsec-firewall-bouncer
**Issue 2**: CAPI not auto-registered on fresh install
After a clean install, the engine starts but does not register with the Central API automatically. No online_api_credentials.yaml is generated. Manual registration is required:
cscli capi register --file /var/lib/crowdsec/online_api_credentials.yaml
After adding settings.config.api.server.online_client.credentials_path pointing to this file and restarting, CAPI works (community blocklist with ~15k entries loads successfully).
**Issue 3**: Caddy log permissions (minor, not PR-specific)
CrowdSec user needs to be in the caddy group to read log files. Solved with users.users.crowdsec.extraGroups = [ "caddy" ] and adjusting Caddy's UMask.
Test config used:

```
nix{ config, pkgs, lib, ... }:
let
  csSrc = builtins.fetchTarball {
    url = "https://github.com/TornaxO7/nixpkgs/archive/crowdsec.tar.gz";
    sha256 = "1lrf4y6ffhz0d7gg5kbq3xip7477xkdyi6m13b5l1xi3njrs33kg";
  };
  crowdsecPkg = pkgs.callPackage "${csSrc}/pkgs/by-name/cr/crowdsec/package.nix" { };
in
{
  disabledModules = [
    "services/security/crowdsec.nix"
    "services/security/crowdsec-firewall-bouncer.nix"
  ];
  imports = [
    "${csSrc}/nixos/modules/services/security/crowdsec.nix"
    "${csSrc}/nixos/modules/services/security/crowdsec-firewall-bouncer.nix"
  ];
  users.users.crowdsec.extraGroups = [ "caddy" ];
  services.crowdsec = {
    enable = true;
    package = crowdsecPkg;
    hub.collections = [
      "crowdsecurity/linux"
      "crowdsecurity/sshd"
      "crowdsecurity/caddy"
      "crowdsecurity/base-http-scenarios"
      "crowdsecurity/http-cve"
      "crowdsecurity/whitelist-good-actors"
    ];
    settings.acquisitions = [
      {
        source = "file";
        filenames = [ "/var/log/caddy/*.log" ];
        labels.type = "caddy";
      }
    ];
    settings.config.prometheus.enabled = true;
  };
  services.crowdsec-firewall-bouncer = {
    enable = true;
    settings.mode = "iptables";
    registerBouncer.enable = true;
  };
  environment.systemPackages = [ pkgs.ipset ];
}
```
Overall the refactor is a big improvement - declarative hub management and structured settings are great. Just the two registration issues need fixing for a fully automated fresh deployment.
