From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 11 Sep 2026 18:40:44 +0000
Message-ID: <535319.rc3992336598@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3943665292@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3943665292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3992336598
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -496,489 +656,328 @@ in
> [...]
> +            directories = map createDirectory dirs;
> +
> +            files = [
> +              (createFile cfg.settings.config.api.server.console_path (toYaml cfg.settings.console.configuration))
> +              (createFile cfg.settings.config.api.server.profiles_path (
> +                lib.strings.concatMapStringsSep "\n---\n" toYaml cfg.settings.profiles
> +              ))
> +              (createFile config_paths.simulation_path (toYaml cfg.settings.simulation))

Should be fixed now. Thank you for the information!
