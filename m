From: "micartey" <micartey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitlab: cannot change config after initial installation
Date: Mon, 01 Sep 2025 10:03:26 +0000
Message-ID: <439089.c3241717156@nixpkgs.nixlore.dev>
In-Reply-To: <439089@nixpkgs.nixlore.dev>
References: <439089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439089#issuecomment-3241717156
X-GitHub-Login: micartey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more context. Here is my nix file for gitlab. I tried to force the change with **mkForce** but that won't change anything:

```nix

{
  meta,
  pkgs,
  ...
}:

{
  services.gitlab = {
    enable = true;

    # Written to /var/lib/gitlab/config/gitlab.yml
    host = "gitlab.${meta.domain}";
    port = 443;
    https = true;

    statePath = "/var/lib/gitlab";

    initialRootEmail = "me@micartey.dev";
    initialRootPasswordFile = pkgs.writeText "rootPassword" "vekbxrkfielw52637A!";

    databasePasswordFile = pkgs.writeText "dbPassword" "jekxbrksh6273";

    # Secrets (replace with secure generation for production)
    secrets = {
      secretFile = pkgs.writeText "secret" "kenLdbelwkxjglrneb6374";
      otpFile = pkgs.writeText "otpsecret" "jakfognrbwkxignrkJ62748";
      dbFile = pkgs.writeText "dbsecret" "jakfklglrnsv6384bfkfbwbfn";
      jwsFile = pkgs.runCommand "oidcKeyBase" { } "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";

      activeRecordPrimaryKeyFile =
        pkgs.runCommand "arpKeyBase" { }
          "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
      activeRecordDeterministicKeyFile =
        pkgs.runCommand "ardKeyBase" { }
          "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
      activeRecordSaltFile =
        pkgs.runCommand "aKeyBase" { }
          "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
    };

    backup = {
      path = "/var/lib/gitlab/backups";
      keepTime = 60 * 60 * 24 * 7; # seconds
      startAt = "daily";
    };
  };

  environment.systemPackages = [
    pkgs.gitlab-runner
  ];

  # PostgreSQL (GitLab 18 compatibility)
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_16;
  };

  # Internal loopback nginx proxy to workhorse socket
  services.nginx.virtualHosts."gitlab-socket" = {
    listen = [
      {
        addr = "[::1]";
        port = 61026;
      }
    ];

    locations."/" = {
      proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
      proxyWebsockets = true;
      extraConfig = ''
        proxy_set_header Host gitlab.${meta.domain};
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto https;
        proxy_set_header X-Forwarded-Ssl on;
      '';
    };

    extraConfig = "client_max_body_size 0;";
  };

  # Traefik HTTP routing (no header rewrites that would confuse GitLab)
  services.traefik = {
    dynamicConfigOptions.http = {
      routers.gitlab = {
        rule = "Host(`gitlab.${meta.domain}`)";
        entryPoints = [ "websecure" ];
        service = "gitlab";
      };

      services.gitlab.loadBalancer = {
        passHostHeader = true;
        servers = [
          { url = "http://localhost:61026"; }
        ];
      };
    };
  };
}

```

But it sets port 8443 the entire time which was the port I used initially for the first setup as I have a Webserver on 443 and notice my mistake later on as I only need gitlab to think it runs on 443 for the links and redirects in the ui
