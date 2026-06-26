From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 26 Jun 2026 10:37:00 +0000
Message-ID: <535319.rc3480794206@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3475948756@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3475948756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3480794206
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -54,6 +54,16 @@ in
> [...]
> +    extraGroups = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      description = ''
> +        List of additional groups that are assigned to the crowdsec user.
> +
> +        The main usecase for this is to allow reading group readable log files.
> +      '';
> +      defaultText = lib.literalExpression ''[ "systemd-journal" ]'';

> This likely isn't what you want - providing a defaultText without a real default. ;)

Regarding this: The default value is automatically added at the bottom of the file.
