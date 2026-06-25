From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 17:32:30 +0000
Message-ID: <535319.rc3476385084@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476385084
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -496,489 +655,320 @@ in
> [...]
> +              ))
> +              (createFile config_paths.simulation_path (toYaml cfg.settings.simulation))
> +              (createFile "${cfg.settings.config.crowdsec_service.acquisition_dir}/0-nixos-generated.yaml" (
> +                lib.strings.concatMapStringsSep "\n---\n" toYaml cfg.settings.acquisitions
> +              ))
> +              (createFile "${cfg.settings.config.api.server.console_path}" (
> +                toYaml cfg.settings.console.configuration
> +              ))

why is `console_path` here twice?
