From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 04 Aug 2026 17:21:46 +0000
Message-ID: <442904.rc3714726745@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3714726745
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,925 @@
> [...]
> +          fi
> +        fi
> +
> +        if ${boolToString (!(cfg.enable && profilesEnabled))}; then
> +          ${getExe' pkgs.coreutils "rm"} -f ${escapeShellArg profilesApiKeyPath}
> +        fi
> +      '';
> +    }

This block is what's causing the mass rebuild of nixos tests. It's outside the cfg.enable check meaning it would apply to every config. The entire config block for this module should be gated on cfg.enable.
