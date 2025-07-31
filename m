From: "ralichkov" <ralichkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/glance.configFile AND/OR glance.extraConfig
Date: Thu, 31 Jul 2025 23:27:11 +0000
Message-ID: <426790.c3141625404@nixpkgs.nixlore.dev>
In-Reply-To: <426790@nixpkgs.nixlore.dev>
References: <426790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426790#issuecomment-3141625404
X-GitHub-Login: ralichkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for this
In the meantime, here's an easy way to reuse your YAML as-is.
```nix
glance = {
  enable = true;
  settings = lib.importJSON ./glance.json;
};
```
I use [just](https://github.com/casey/just) to run my rebuild commands.
This `glance.json` is (over)written on the fly right before each rebuild.

In my `justfile`:
```yaml
switch:
  yq -o=json glance.yaml > glance.json
  sudo nixos-rebuild switch --flake .
```

@SigmaSquadron Having to define an entire configuration file in Nix is extremely clunky, inconvenient and not portable.
Glance let's you point to a YAML configuration but this option is missing here.
