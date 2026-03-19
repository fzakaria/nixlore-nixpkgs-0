From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 19 Mar 2026 23:40:32 +0000
Message-ID: <446307.c4094241924@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4094241924
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following from `crowdsec-setup.service`:

```
Starting CrowdSec setup service...
crowdsec-setup.service: ConfigurationDirectory 'crowdsec/acquis.d' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
install: cannot create directory ‘/var/lib/crowdsec/hub’: Permission denied
crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
crowdsec-setup.service: Failed with result 'exit-code'.
Failed to start CrowdSec setup service.
```

This is my configuration:

```nix
{ inputs, ... }:

{
    imports = [
        "${inputs.crowdsec}/nixos/modules/services/security/crowdsec.nix"
        "${inputs.crowdsec}/nixos/modules/services/security/crowdsec-firewall-bouncer.nix"
    ];

    disabledModules = [
        "${inputs.nixpkgs}/nixos/modules/services/security/crowdsec.nix"
        "${inputs.nixpkgs}/nixos/modules/services/security/crowdsec-firewall-bouncer.nix"
    ];

    services = {
        crowdsec = {
            enable = true;
            autoUpdateService = true;
            settings = {
                acquisitions = [
                    {
                        labels.type = "authelia";
                        source = "journalctl";
                        journalctl_filter = [ "_SYSTEMD_UNIT=authelia-haddock.service" ];
                    }
                    {
                        labels.type = "auditd";
                        filenames = [ "/var/log/audit/*.log" ];
                    }
                    {
                        labels.type = "caddy";
                        filenames = [ "/var/log/caddy-crowdsec/*.log" ];
                        poll_without_inotify = true;
                    }
                    {
                        labels.type = "immich";
                        source = "journalctl";
                        journalctl_filter = [ "_SYSTEMD_UNIT=immich-server.service" ];
                    }
                    {
                        labels.type = "jellyfin";
                        source = "journalctl";
                        journalctl_filter = [ "_SYSTEMD_UNIT=jellyfin.service" ];
                    }
                    {
                        labels.type = "syslog";
                        source = "journalctl";
                        journalctl_filter = [ "_SYSTEMD_UNIT=sshd.service" ];
                    }
                ];
            };
            hub = {
                collections = [
                    "LePresidente/authelia" # Authelia brute force detection
                    "LePresidente/jellyfin" # Jellyfin parser and bruteforce detection
                    "crowdsecurity/auditd" # Post-exploit auditd monitoring
                    "crowdsecurity/caddy" # Caddy brute force detection
                    "crowdsecurity/linux" # Core Linux support (includes SSH)
                    "gauth-fr/immich" # Immich brute force detection
                ];
                parsers = [
                    "crowdsecurity/sshd-success-logs" # Detect successful SSH logins
                    "crowdsecurity/whitelists" # Prevent banning self (e.g., private IPs)
                ];
                postoverflows = [
                    "crowdsecurity/auditd-nix-wrappers-whitelist-process" # Ignore benign Nix wrapper execs
                ];
            };
        };
        crowdsec-firewall-bouncer.enable = true;
    };

    # Give CrowdSec access to /var/log/audit
    users.users.crowdsec.extraGroups = [ "audit" ];
}
```
