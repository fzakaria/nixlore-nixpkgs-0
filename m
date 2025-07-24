From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 22:44:22 +0000
Message-ID: <427007.rc2229729095@nixpkgs.nixlore.dev>
In-Reply-To: <427007.rc2228368361@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.rc2228368361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2229729095
X-GitHub-Login: JuneStepp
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

I was worried about users where `secure_path` doesn't include peertube-runner, but that's probably not a comparatively relevant concern.
