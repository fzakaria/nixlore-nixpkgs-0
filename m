From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Sun, 06 Sep 2026 10:27:58 +0000
Message-ID: <535319.rc3943665292@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3943665292
X-GitHub-Login: nicomem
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

I found that once the `/etc/crowdsec/simulation.yaml` file has been created, changes to `cfg.settings.simulation` will not cause this file to be updated.

To reproduce:
- ```nix
  services.crowdsec.settings.simulation = {
    simulation = false;
    exclusions = [ "crowdsecurity/http-probing" ];
  };
  ```
- `nixos-rebuild test`
- `cat /etc/crowdsec/simulation.yaml` contains the correct settings ✔️ 
- Add another item to `services.crowdsec.settings.simulation.exclusions`
- `nixos-rebuild test`
- `cat /etc/crowdsec/simulation.yaml` has not been modified and still contains the old settings ❌ 

At this point, even trying to manually calling `systemd-tmpfiles --create` or restarting the crowdsec services will do nothing.
To have this file updated, I needed to delete the file and then call `systemd-tmpfiles --create`.

I only tested this with the `simulation.yaml` file but I suspect that this problem could happen with the other `tmpfiles`-generated files.

Not sure if there is a way to indicate to `tmpfiles` that the files are to be recreated when the config changes, or if we would need to do it via a preStart script...
