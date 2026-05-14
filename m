From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 14 May 2026 18:37:06 +0000
Message-ID: <496325.rc3243486890@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3243486890
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,338 @@
> [...]
> +              };
> +
> +              credentials = lib.mkOption {
> +                type = attrsOf lib.types.path;
> +                default = { };
> +                example = {
> +                  WORKER1_TOKEN = "/run/keys/worker1";
> +                };

How can we use these credentials properly?

I've tried this example for the first time, my full config:
```nix
{
  services.forgejo.runner.instances.test = {
    enable = true;
    url = "https://git.tchfoo.com";
    labels = [ "native:host" ];
    settings.server.connections.gepbird = {
      uuid = "634c3257-0e5a-4d35-b5bb-8620f1b70212";
      token_url = "file:$WORKER1_TOKEN";
    };
    credentials.WORKER1_TOKEN = "/run/keys/worker1";
  };
}
```

System log:
```console
forgejo-runner[1849855]: Error: invalid configuration: invalid `server` settings: connection "gepbird" is invalid: invalid `token_url`: cannot read secret "file:$WORKER1_TOKEN": open : no such file or directory
```

According to [this comment in the example config](https://code.forgejo.org/forgejo/runner/src/commit/d5693e379c034a3afcb920087570d9a6e179e86e/internal/pkg/config/config.example.yaml#L243-L246), only `$CREDENTIALS_DIRECTORY` will be resolved. After modifying this part of the configuration:
```nix
{
  services.forgejo.runner.instances.test = {
    settings.server.connections.gepbird.token_url = "file:$CREDENTIALS_DIRECTORY/worker1";
    credentials.CREDENTIALS_DIRECTORY = "/run/keys";
  };
}
```

It still fails, but the variable is resolved:
```console
forgejo-runner[1867313]: Error: invalid configuration: invalid `server` settings: connection "gepbird" is invalid: invalid `token_url`: cannot read secret "file:/run/credentials/forgejo-runner@test.service/worker1": open /run/credentials/forgejo-runner@test.service/worker1: no such file or directory
```

This configuration works (if the permissions are broad enough):
```nix
{
  services.forgejo.runner.instances.test = {
    settings.server.connections.gepbird.token_url = "file:/run/keys/worker1";
    # no credentials option set
  };
}
```
