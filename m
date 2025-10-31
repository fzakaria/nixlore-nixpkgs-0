From: "raj-magesh" <raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/firefox-syncserver: Crashes with Access denied for user 'firefox-syncserver'@'localhost'
Date: Fri, 31 Oct 2025 02:54:11 +0000
Message-ID: <455602.c3471106592@nixpkgs.nixlore.dev>
In-Reply-To: <455602@nixpkgs.nixlore.dev>
References: <455602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455602#issuecomment-3471106592
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to get this service working for the longest time but never succeeded :(

`firefox-syncserver-setup.service` always fails with a bunch of these errors in the journal: `ERROR 1049 (42000) at line 1: Unknown database 'firefox_syncserver'`

EDIT: Actually, a recent retry didn't show that error but instead showed many lines of `Deprecated program name. It will be removed in a future release, use '/nix/store/kkw2q24ikm0bm41sk2fya04fb3qk5907-mariadb-server-11.4.8/bin/mariadb' instead` (which shouldn't be an issue I guess) but also ends with `Single-node setup failed`.

My configuration:

```
{ pkgs, config, ... }:
{
  # documentation for this configuration
  # https://nixos.org/manual/nixos/stable/#module-services-firefox-syncserver

  services.mysql.package = pkgs.mariadb;

  services.firefox-syncserver = {
    enable = true;
    secrets = config.sops.templates."firefox-syncserver/secrets".path;
    singleNode = {
      enable = true;
      hostname = "0.0.0.0";
      capacity = 1;
      enableNginx = true;
      enableTLS = true; # setting this to true causes an error: SSL length too long or something like that
    };
    settings = {
      host = "0.0.0.0";
      tokenserver.enabled = true;
    };
  };

  networking.firewall.allowedTCPPorts = [ config.services.firefox-syncserver.settings.port ];

  sops.secrets = {
    "firefox-syncserver/SYNC_MASTER_SECRET" = { };
  };
  sops.templates."firefox-syncserver/secrets" = {
    content = ''
      SYNC_MASTER_SECRET=${config.sops.placeholder."firefox-syncserver/SYNC_MASTER_SECRET"}
    '';
  };

  environment.persistence."/persist" = {
    hideMounts = true;
    directories = [
      "/var/lib/mysql"
    ];
  };
}
```

If you figure out what's going on, please let me know!
