From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 26 Jan 2026 19:07:52 +0000
Message-ID: <446307.c3801263768@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3801263768
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work to make this module more usable! I'm trying to get the version from this PR set up to test

When I copy it into my config as 'vendor_crowdsec.nix' and use the below configuration, I end up with the error `failed to create temporary download file for /var/lib/crowdsec/hub/.index.json: open /var/lib/crowdsec/hub/.index.json.2860424687.download: permission denied` in the systemd journal from crowdsec startup.

```
[josephlong@x:~]$ sudo ls -la /var/lib/crowdsec/
total 16
drwxr-x--- 4 crowdsec crowdsec 4096 Jan 26 11:59 .
drwx------ 5 root     root     4096 Jan 26 11:53 ..
drwxr-x--- 2 nobody   nogroup  4096 Jan 26 11:59 hub
drwx------ 2 crowdsec crowdsec 4096 Jan 26 11:59 trace
```

I tried removing the entire `/var/lib/crowdsec` dir since I thought it was from a previous attempt, but the re-created one has `nobody/nogroup` ownership on `hub` as well.

If I manually set the ownership, I get a different error:

```
Jan 26 12:03:30 x systemd[1]: Starting CrowdSec setup service...
Jan 26 12:03:34 x crowdsec-setup[112460]: Downloading /var/lib/crowdsec/hub/.index.json
Jan 26 12:03:34 x crowdsec-setup[112576]: install: cannot stat '/nix/store/1yk0p5viml4f8arfmdvp4706lwzgrylq-crowdsec-1.7.2/libexec/crowdsec/plugins/notification-dummy': No such file or directory
Jan 26 12:03:34 x systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
Jan 26 12:03:34 x systemd[1]: crowdsec-setup.service: Failed with result 'exit-code'.
Jan 26 12:03:34 x systemd[1]: Failed to start CrowdSec setup service.
Jan 26 12:03:34 x systemd[1]: crowdsec-setup.service: Consumed 1.386s CPU time, 82M memory peak, 46.8M read from disk, 624K written to disk, 201.8K incoming IP traffic, 8.7K outgoing IP traffic.
```

The full config follows. (I had to set `api_url = "http://localhost:${toString crowdSecApiPort}";` for `crowdsec-firewall-bouncer` to get this far, but that's not a problem with this PR I think.)

```nix
{ config, pkgs, lib, cfg, ... }:
let
  crowdSecSyslogPort = 4242;
  crowdSecApiPort = 4002;
  yaml = pkgs.formats.yaml {};
in
{
  disabledModules = [ "services/security/crowdsec.nix" ];
  imports = [
    ./vendor_crowdsec.nix  # from refactoring PR https://github.com/NixOS/nixpkgs/pull/446307
  ];

  services.crowdsec = {
    enable = true;

    settings = {
      config.api.server.listen_uri = "http://localhost:${toString crowdSecApiPort}";
      acquisitions = [
        {
          source = "syslog";
          listen_addr = "127.0.0.1";
          listen_port = crowdSecSyslogPort;
          labels = { type = "nginx"; };
        }
      ];
    };
  };

  # make the config available in the default location
  environment.etc."crowdsec/config.yaml".source = yaml.generate "crowdsec.yaml" config.services.crowdsec.settings.config;

  # attempted workaround for "failed to create temporary download file for /var/lib/crowdsec/hub/.index.json: open /var/lib/crowdsec/hub/.index.json.2860424687.download: permission denied"
  systemd.tmpfiles.rules = [
    "d /var/lib/crowdsec 0750 ${config.services.crowdsec.user} ${config.services.crowdsec.group} - -"
  ];

  services.crowdsec-firewall-bouncer = {
    enable = true;
    # registerBouncer.enable = true;  # default
    # createRulesets = true;  # default
    settings = {
      mode = "nftables";
      api_url = "http://localhost:${toString crowdSecApiPort}";
    };
  };

  # use nftables firewall
  networking.nftables.enable = true;

  # Default nginx 'combined' format:
  # log_format combined '$remote_addr - $remote_user [$time_local] '
  #                  '"$request" $status $body_bytes_sent '
  #                  '"$http_referer" "$http_user_agent"';
  services.nginx.appendHttpConfig = ''
    # send to local UDP syslog port where CrowdSec listens
    access_log syslog:server=127.0.0.1:${toString crowdSecSyslogPort},tag=nginx combined;
  '';

  # enable cli
  environment.systemPackages = with pkgs; [
    crowdsec
  ];
}
```
