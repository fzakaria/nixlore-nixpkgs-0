From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Sat, 13 Dec 2025 17:47:12 +0000
Message-ID: <468019.rc2616438026@nixpkgs.nixlore.dev>
In-Reply-To: <468019.rc2615073155@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.rc2615073155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2616438026
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -0,0 +1,194 @@
> [...]
> +        groups.reaction = { };
> +      };
> +
> +      system.checks =
> +        lib.optional (cfg.checkConfig && pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform)
> +          (
> +            pkgs.runCommand "reaction-config-validation" { } ''
> +              ${lib.getExe cfg.package} test-config -c ${settingsDir}

done
