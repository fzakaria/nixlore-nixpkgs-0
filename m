From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:53:48 +0000
Message-ID: <547171.rc3830765787@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3785787083@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3785787083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830765787
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
> @@ -0,0 +1,199 @@
> [...]
> +      example = "eve@example.com";
> +      description = ''
> +        The target to deploy files over SSH to.
> +      '';
> +    };
> +  };
> +
> +  options.vars.generators = lib.mkOption {

I have since implemented something akin to this:
- `secrets.store.<name>` for secrets
- `secrets.backends.prompt.<name>` and `secrets.backends.store.<name>` for backends
- `secrets.backends.defaults.prompt` and `secrets.backends.defaults.store` for the default backends
- `secrets.settings.<name>` for additional options added by backends (no way to enforce this, but I'll mention it in the documentation once I get to updating that).

We've had some discussion in today's meeting about perhaps changing `secrets.store` to `secrets.secrets` (similar to `users.users`), although we haven't decided to do so yet. I guess I'll think about it until next week's meeting.
