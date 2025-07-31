From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Thu, 31 Jul 2025 06:41:52 +0000
Message-ID: <426875.c3138740625@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3138740625
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can anyone confirm that they have been able to successfully test this module?
>
> I’ve been trying to setup a minimal test case equivalent to the stock fail2ban rule (watch logs via journald, monitor for failed SSH logins, ban via iptables).

Yup, here is my config for an SSH log processor (that doesn't act like a security engine):

```nix
services.crowdsec = {
  enable = true;
  autoUpdateService = true;
  name = "${config.networking.hostName}-sshd";

  localConfig.acquisitions = [
    {
      source = "journalctl";
      journalctl_filter = [ "_SYSTEMD_UNIT=sshd.service" ];
      labels.type = "syslog";
      use_time_machine = true;
    }
  ];
  hub.collections = [ "crowdsecurity/linux" ];
  settings.lapi.credentialsFile = config.sops.secrets."crowdsec/sshd-creds".path;
};
```

For the CrowdSec security engine, this is my config:

```nix
# Add secrets using an environment file.
systemd.services.crowdsec.serviceConfig.EnvironmentFile = envFile;
services.crowdsec = {
  enable = true;
  autoUpdateService = true;
  name = "${config.networking.hostName}-lapi";

  # XXX: CrowdSec refuses to start unless some acquisitions are specified.
  localConfig.acquisitions = [
    {
      source = "journalctl";
      journalctl_filter = [ "_SYSTEMD_UNIT=ssh.service" ];
      labels.type = "syslog";
    }
  ];

  settings.general = {
    db_config = {
      type = "postgres";
      user = "crowdsec";
      password = "\${DB_PASSWORD}";
      db_name = "crowdsec";
      host = constants.bridges.csec-pg.pg.ip4;
      port = constants.ports.postgres;
    };
    api.server = {
      enable = true;
      listen_uri = "0.0.0.0:${toString constants.ports.crowdsec}";
      console_path = "/var/lib/crowdsec/credentials/console.yaml";
      online_client.credentials_path = "/var/lib/crowdsec/credentials/capi.yaml";
    };
  };
  settings.lapi.credentialsFile = "/var/lib/crowdsec/credentials/lapi.yaml";
};
```

> Additionally, doesn’t `crowdsec-firewall-bouncer` also need a module? Should it be handled as a part of this module? `services.crowdsec.firewall-bouncer.enable`?
> 
> EDIT: I forgot that @rharish101 reported testing the module. Did you need to create a custom service definition for `crowdsec-firewall-bouncer`?

I wrote a custom module (just for my own use case) for a `crowdsec-firewall-bouncer` systemd service:

```nix
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.crowdsec-bouncer = {
    enable = lib.mkEnableOption "Enable CrowdSec firewall bouncer";
  };

  config =
    let
      package = pkgs.crowdsec-firewall-bouncer;
      configFmt = pkgs.formats.yaml { };
      configFile = configFmt.generate "crowdsec-firewall-bouncer.yaml" {
        mode = "ipset";
        log_mode = "stdout";
        api_url = "\${API_URL}";
        api_key = "\${API_KEY}";
      };
      ip4List = "crowdsec-blacklists";
      ip6List = "crowdsec6-blacklists";
    in
    lib.mkIf config.modules.crowdsec-bouncer.enable {
      networking.firewall.extraPackages = [ pkgs.ipset ];
      networking.firewall.extraCommands = ''
        ipset -exist create ${ip4List} hash:net timeout 3600
        ipset -exist create ${ip6List} hash:net family inet6 timeout 3600
        iptables -A INPUT -m set --match-set ${ip4List} src -j DROP
        iptables -A FORWARD -m set --match-set ${ip4List} src -j DROP
        ip6tables -A INPUT -m set --match-set ${ip6List} src -j DROP
        ip6tables -A FORWARD -m set --match-set ${ip6List} src -j DROP
      '';

      environment.systemPackages = [
        package
        pkgs.ipset
      ];

      sops.secrets."crowdsec/bouncer-env".restartUnits = [ "crowdsec-firewall-bouncer.service" ];

      # Reference: https://github.com/crowdsecurity/cs-firewall-bouncer/blob/main/config/crowdsec-firewall-bouncer.service
      systemd.services.crowdsec-firewall-bouncer = {
        description = "The firewall bouncer for CrowdSec";
        after = [
          "syslog.target"
          "network.target"
          "remote-fs.target"
          "nss-lookup.target"
          "crowdsec.service"
        ];
        wantedBy = [ "multi-user.target" ];
        path = with pkgs; [
          iptables
          ipset
        ];
        serviceConfig = {
          Type = "notify";
          ExecStart = [ "${lib.getExe package} -c ${configFile}" ];
          ExecStartPre = [ "${lib.getExe package} -c ${configFile} -t" ];
          ExecStartPost = [ "${lib.getExe' pkgs.coreutils-full "sleep"} 0.1" ];
          Restart = "always";
          RestartSec = 10;
          LimitNOFILE = 65536;
          KillMode = "mixed";
          EnvironmentFile = config.sops.secrets."crowdsec/bouncer-env".path;
        };
      };
    };
}
```
