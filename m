From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 17 Jan 2026 16:11:16 +0000
Message-ID: <446307.rc2701250546@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2701250546
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +          let
> +            config_dir = "crowdsec";
> +
> +            start = lib.mapAttrs (name: value: lib.mergeAttrs value entry_permissions) {
> +              "${config_dir}/config.yaml".source = yaml.generate "config.yaml" cfg.settings.general;
> +              "${config_dir}/acquis.d/00-nixos-generated.yaml".source = pkgs.writeText "aquisitions.yaml" ''
> +                ---
> +                ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.settings.acquisitions}

I understand that this will resolve into the same JSON structure, but the file itself is expected to be YAML, so let's use `toYAML`.
```suggestion
                ${lib.strings.concatMapStringsSep "\n---\n" (lib.generators.toYAML { } cfg.settings.acquisitions)}
```
