From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Sat, 06 Dec 2025 10:27:23 +0000
Message-ID: <468166.rc2594709500@nixpkgs.nixlore.dev>
In-Reply-To: <468166.rc2594489232@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev> <468166.rc2594489232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#discussion_r2594709500
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -0,0 +1,46 @@
> [...]
> +      default = true;
> +      description = ''
> +        Whether users of the `wheel` group must
> +        provide a password to run commands as super user via {command}`run0`.
> +      '';
> +    };
> +
> +    enableSudoAlias = lib.mkEnableOption "make {command}`sudo` an alias to {command}`run0`.";

Couple notes:
- doing this passwordless is reckless. `sudo` wants a password, and it makes sense. You do *not* want accidental unauthorized things to launch run0 in the background without user notification or password prompt. At least its not a default, but i still do not like this.
- Doing an alias run0 -> sudo is a bad idea. Some programs rely on sudo CLI compat. Take `--stdin` for example: It is inherently incompatible with run0 (because run0 asks for password via polkit), yet it is required for nixos-rebuild `--use-remote-sudo` feature. This option would essentially completely break that. Or all the other options run0 doesn't have and thus just fails.

My shim does not solve all of these issues. But silently adding a trivial alias is something any user can do trivially themselves, and must be a very explicit decision. I planned on adding my shim to nixpkgs once i figure out how to make `--stdin` work (potentially by hacks), but a regular alias is overly trivializing the problems imo.
