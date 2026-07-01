From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Wed, 01 Jul 2026 20:45:41 +0000
Message-ID: <535319.rc3508938763@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3491141468@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3491141468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3508938763
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -496,489 +656,315 @@ in
> [...]
> +        config_paths.config_dir
> +        config_paths.data_dir
> +        config_paths.hub_dir
> +        config_paths.notification_dir
> +        config_paths.plugin_dir
> +        cfg.settings.config.crowdsec_service.acquisition_dir
> +        "${config_paths.config_dir}/console"
> +        "${config_paths.config_dir}/scenarios"

The symlinks only cover the nix-generated configs. `crowdsec-setup` also runs `cscli ... install` as the crowdsec user, which writes hub items into the same stage dirs (e.g. `crowdsecurity/syslog-logs` → `parsers/s00-raw/`). tmpfiles creates those dirs root:root, so setup fails with `mkdir /etc/crowdsec/parsers/s00-raw: permission denied` on plain `hub.collections = [ "crowdsecurity/linux" ]`.

Also turns out the `parsers`/`postoverflows` parents need to be crowdsec-owned too: on a fresh system tmpfiles auto-creates them root:root and then skips everything below with `Detected unsafe path transition /etc/crowdsec (owned by crowdsec) → /etc/crowdsec/parsers (owned by root)`. Full list:

```nix
"${config_paths.config_dir}/parsers"
"${config_paths.config_dir}/parsers/s00-raw"
"${config_paths.config_dir}/parsers/s01-parse"
"${config_paths.config_dir}/parsers/s02-enrich"
"${config_paths.config_dir}/postoverflows"
"${config_paths.config_dir}/postoverflows/s00-enrich"
"${config_paths.config_dir}/postoverflows/s01-whitelist"
"${config_paths.config_dir}/contexts"
```

Verified on a tmpfs-root machine across reboots.
