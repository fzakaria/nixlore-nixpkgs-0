From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 12:23:44 +0000
Message-ID: <427007.rc2228368361@nixpkgs.nixlore.dev>
In-Reply-To: <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2228368361
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube-runner.nix b/nixos/modules/services/web-apps/peertube-runner.nix
> @@ -0,0 +1,246 @@
> [...]
> +    environment.systemPackages = [
> +      (pkgs.writeShellScriptBin "peertube-runner" ''
> +        ${lib.concatMapAttrsStringSep "\n" (name: value: ''export ${name}="${toString value}"'') env}
> +
> +        if [[ "$USER" == ${cfg.user} ]]; then
> +          exec ${cfg.package}/bin/peertube-runner "$@"
> +        else
> +          exec /run/wrappers/bin/sudo -u ${cfg.user} \

We have `sudo` alternatives that don't have the exact same wrapper name as `sudo`, i.e. `doas` or `please`. This would fail when neither `security.sudo.enable` nor `security.sudo-rs.enable` is true.

Maybe just cut this from the script, and leave it up to the user to run this as the correct user? Could replace this with an error telling them what user they must use instead.
