From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Thu, 13 Aug 2026 10:56:44 +0000
Message-ID: <533027.rc3774714478@nixpkgs.nixlore.dev>
In-Reply-To: <533027.rc3773653861@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.rc3773653861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r3774714478
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncro.nix b/nixos/modules/services/networking/ncro.nix
> @@ -0,0 +1,166 @@
> [...]
> +        ++ lib.optional cfg.socketActivation "AF_UNIX";
> +        RestrictNamespaces = true;
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        SystemCallFilter = [ "@system-service" ];
> +        SystemCallArchitectures = "native";
> +      }
> +      // lib.optionalAttrs cfg.socketActivation { Type = "notify"; };

> Suggested change
>       // lib.optionalAttrs cfg.socketActivation { Type = "notify"; };
> SystemCallArchitectures = "native";
> ${if cfg.socketActivation then "Type" else null} = "notify";
> This looks a lot cleaner than a optionalAttrs call.

That... is a *lot* worse than using `lib.optionalAttrs` here.
