From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Thu, 11 Dec 2025 11:27:16 +0000
Message-ID: <468166.rc2610221420@nixpkgs.nixlore.dev>
In-Reply-To: <468166.rc2594489232@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev> <468166.rc2594489232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#discussion_r2610221420
X-GitHub-Login: Ma27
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

> doing this passwordless is reckless. sudo wants a password, and it makes sense. You do not want accidental unauthorized things to launch run0 in the background without user notification or password prompt. At least its not a default, but i still do not like this.

I think this depends on the use-case: I know setups where you want to remote-deploy NixOS (i.e. you strictly need `root` permissions), but do not allow direct root-login for auditing reasons. You kinda have to go for passwordless sudo/run0 there.

So this being an option seems OK to me.

> Doing an alias run0 -> sudo is a bad idea. Some programs rely on sudo CLI compat. Take --stdin for example: It is inherently incompatible with run0 (because run0 asks for password via polkit), yet it is required for nixos-rebuild --use-remote-sudo feature. This option would essentially completely break that. Or all the other options run0 doesn't have and thus just fails.

I agree that a dumb alias is not a good idea: we've learned from Microsoft aliase `curl` to `Invoke-WebRequest` in powershell that this is pretty confusing.

However, IMHO it would be fine to have a wrapper (I think this is essentially what your project already does @LordGrimmauld ?) that accepts sudo's arguments and either ignores them (with a warning  - like sudo-rs does for e.g. `-E`), creates the correct `run0` cmdline for them or throws a hard error (which is - from my understanding - reasonable for e.g. `--stdin`).
