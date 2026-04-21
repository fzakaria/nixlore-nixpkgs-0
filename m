From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Tue, 21 Apr 2026 08:21:41 +0000
Message-ID: <509595.rc3116036469@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3112848622@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3112848622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3116036469
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -39,16 +41,118 @@ in
> [...]
> +              }
> +            )
> +          );
> +          default = { };
> +          apply = lib.mapAttrs (_: v: v.value);
> +          description = ''
> +            Flags to pass to the service process.
> +            The key is the flag name (e.g. `"--port"`), the value is the flag value.

maybe sub-commands by themselves could have their wrappers exposed like `nix = { flake = <wrapper>; };` or something, but then perhaps the top-level thing would similarly need to be a wrapper (routing to the child wrappers?) to handle the parent flags... maybe positional args need more thought, hm.
