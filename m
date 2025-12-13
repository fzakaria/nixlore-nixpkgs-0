From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Sat, 13 Dec 2025 19:12:56 +0000
Message-ID: <468019.rc2616478212@nixpkgs.nixlore.dev>
In-Reply-To: <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2616478212
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -0,0 +1,195 @@
> [...]
> +      };
> +
> +      system.checks =
> +        lib.optional (cfg.checkConfig && pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform)
> +          (
> +            pkgs.runCommand "reaction-config-validation" { } ''
> +              ${lib.getExe cfg.package} test-config -c ${settingsDir} >/dev/null
> +              echo "Reaction config ${settingsDir} is valid"

Sorry I'm picky, but reaction is spelled in lower case :bow:
