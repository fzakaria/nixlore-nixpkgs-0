From: "jimbob88" <jimbob88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea-actions-runner: fails to register runner
Date: Thu, 24 Sep 2026 15:13:15 +0000
Message-ID: <560912.c5816833554@nixpkgs.nixlore.dev>
In-Reply-To: <560912@nixpkgs.nixlore.dev>
References: <560912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560912#issuecomment-5816833554
X-GitHub-Login: jimbob88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved to `nixos/forge-runner` (`nixos-unstable`, see [here](https://search.nixos.org/options?channel=unstable&query=forgejo-runner&type=options)). This was a minimal configuration change to get it up and running with the new registration method. I had to change my token secret from being a systemd environment file (i.e., a file containing `TOKEN=<some token>` to a file containing `<some token>`).
```nix
{
  services.forgejo-runner = {
    instances.default = {
      enable = true;
      url = "<my url>";
      secrets.server.connections.default.token_url = config.age.secrets.forgejo-runner-token.path;
      settings.server.connections.default.uuid = "<cleartext uuid>";
      labels = [
        "ubuntu-latest:docker://node:26-trixie"
      ];
    };
  };

  age.secrets.forgejo-runner-token = {
    file = self + /secrets/forgejo-runner-token.age;
    mode = "400";
    owner = "forgejo";
  };
}
```
And after a little refactor:
```nix
{
  services.forgejo-runner = {
    instances.default = {
      enable = true;
      settings.server.connections.default = {
        url = "<my url>";
        uuid = "<cleartext uuid>";
      };
      secrets.server.connections.default = {
        token_url = config.age.secrets.forgejo-runner-token.path;
      };
      settings.runner.labels = [
        "ubuntu-latest:docker://node:26-trixie"
      ];
    };
  };

  age.secrets.forgejo-runner-token = {
    file = self + /secrets/forgejo-runner-token.age;
    mode = "400";
    owner = "forgejo";
  };
}
```
In your case, it would look something like so:
```nix
{
  services.forgejo-runner = {
    instances.default = {
      enable = true;
      settings.server.connections.default = {
        url = "<forgejo instance>";
        token = "<cleartext token>";
        uuid = "<cleartext uuid>";
      };
      settings.runner.labels = [
        "docker:docker://code.forgejo.org/oci/alpine:3.24"
      ];
    };
  };
}
```
