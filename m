From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 18 Jan 2026 21:24:32 +0000
Message-ID: <446307.rc2702736702@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2701248488@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2701248488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2702736702
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +              "${config_dir}/config.yaml".source = yaml.generate "config.yaml" cfg.settings.general;
> +              "${config_dir}/acquis.d/00-nixos-generated.yaml".source = pkgs.writeText "aquisitions.yaml" ''
> +                ---
> +                ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.settings.acquisitions}
> +                ---
> +              '';
> +              "${config_dir}/console.yaml".source =
> +                yaml.generate "console.yaml" cfg.settings.console.configuration;

Ok, I'm hitting a wall: How do I create the file `/var/lib/crowdsec/console.yaml`? Currently I'm getting the error mesage:
```
while loading console options: reading console config file '/var/lib/crowdsec/console.yaml': open /var/lib/crowdsec/console.yaml: permission denied
```
I've tried to use
```
            "${cfg.settings.config.api.server.console_path}".f = lib.mergeAttrs
              entry_permissions
              ({ argument = lib.generators.toYAML { } cfg.settings.console.configuration; });
```
and I've tried to add this to the `setupScript`
```bash
          if [ ! -f ${cfg.settings.config.api.server.console_path} ]; then
            install -o ${cfg.user} -g ${cfg.group} -m 750 ${console-file} ${cfg.settings.config.api.server.console_path}
          fi

```
but I'm still getting the error.
