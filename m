From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 10 Jul 2026 14:05:45 +0000
Message-ID: <537261.c4936156125@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4936156125
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My configuration is now broken and I have to rollback my system to the previous generation, for some reason `$CREDENTIALS_DIRECTORY` environment variable isn't expanded by systemd. Here's a part of my configuration:
```nix
services.matrix-authentication-service = {
  enable = true;
  extraConfigFiles = [config.age.secrets.mas.path];
  settings = {
    http = {
      public_base = "https://auth.matrix.${domain}";
      listeners = [
        {
          name = "web";
          resources = [
            {name = "discovery";}
            {name = "human";}
            {name = "oauth";}
            {name = "compat";}
            {name = "graphql";}
            {name = "health";}
            {
              name = "assets";
              path = "${config.services.matrix-authentication-service.package}/share/matrix-authentication-service/assets";
            }
          ];
          binds = [
            {
              host = "0.0.0.0";
              port = 8081;
            }
          ];
          proxy_protocol = false;
        }
      ];
    };

    ...
  };
};
```
I see these fields when previewing unit file via `systemctl cat matrix-authentication-service --no-pager`:
1.
```nix
ExecStart=/nix/store/p9a3j49253j209x9x04acrvqw0v62hnb-matrix-authentication-service-1.17.0/bin/mas-cli server --config /run/matrix-authentication-service/config.yaml \
  --config $CREDENTIALS_DIRECTORY/config-0

ExecStartPre=/nix/store/m28mxzjm3im6ds164jk6xvys0zbyjfhx-mas-prepare
```
Contents of `/nix/store/m28mxzjm3im6ds164jk6xvys0zbyjfhx-mas-prepare`:
```sh
#!/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash
/nix/store/mnfvcwhr7nzgljrc4wqcbslkiz7hyb26-gettext-1.0/bin/envsubst \
  '$CREDENTIALS_DIRECTORY' \
  < /nix/store/i91dimmjh93vyvhhiwyqm8av20ajh90l-config.yaml \
  > /run/matrix-authentication-service/config.yaml
/nix/store/p9a3j49253j209x9x04acrvqw0v62hnb-matrix-authentication-service-1.17.0/bin/mas-cli config check --config /run/matrix-authentication-service/config.yaml \
  --config $CREDENTIALS_DIRECTORY/config-0
```
2. `LoadCredential=config-0:/run/agenix/mas`

When I try to run my systemd service, I can see that this environment variable is not expanded in ExecStart:
```sh
Jul 10 15:54:07 thor (mas-cli)[84355]: matrix-authentication-service.service: Invalid environment variable name evaluates to an empty string: CREDENTIALS_DIRECTORY/config-0
```
I think that this should be enclosed in the braces, like this: `${CREDENTIALS_DIRECTORY}` because `/` is not terminating the variable name like we should expect.
Or, we can replace `$CREDENTIALS_DIRECTORY` with `%d` like it's done in the [original solution](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix).

We should take action as fast as possible because more configs may be broken after applying this update. I noticed this today because I've updated my server to run v3.0.1 of Immich, which today has landed into `nixos-unstable`.
