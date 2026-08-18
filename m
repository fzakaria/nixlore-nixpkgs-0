From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Switch Prometheus to RFC42
Date: Tue, 18 Aug 2026 06:22:38 +0000
Message-ID: <471743.rc3801533326@nixpkgs.nixlore.dev>
In-Reply-To: <471743.patch.a54eaa129136@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev> <471743.patch.a54eaa129136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743#discussion_r3801533326
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -1806,79 +239,101 @@ in
> [...]
> -        Parameters of the endpoints to send samples to.
> -        See [the official documentation](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#remote_write) for more information.
> -      '';
> -    };
> +      type = types.submodule {
> +        freeformType = yaml.type;
>  
> -    rules = mkOption {

Removing the ability to write rules inline and forcing users to create `pkgs.writeText` wrappers themselves feels like a step back.

How about going the opposite way, and redesigning this option to let people write freeform nix code yaml?

To maintain backwards compatibility, you could set the type to something like

```nix
  type = let
    coerce = text: lib.warn "plz dont" {
      __raw = true;
      __content = text;
    };
  in
    with lib.types; coercedTo
      (addCheck (listOf str) (lib.all lib.isString))
      (map coerce)
      (listOf (submodule { freeformType = yaml.type; }));
```

And then have a block in `config` that states

```nix
    services.prometheus.settings.rule_files = map (
      ruleset:
        if ruleset.__raw or false
          then pkgs.writeText "rules.conf" ruleset.__content
          else yaml.generate "rules.conf" ruleset
    ) cfg.rules;
```

Then you should be able to write the content of the first test as

```nix
services.prometheus.rules = [{
  groups = [{
    name = "test";
    rules = [{
      alert = "InstanceDown";
      expr = "up == 0";
      for = "5s";
      labels.severity = "page";
      annotations.summary = "Instance {{ $labels.instance }} down";
    }];
  }];
}]

```
