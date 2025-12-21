From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 00:13:20 +0000
Message-ID: <472353.rc2637449652@nixpkgs.nixlore.dev>
In-Reply-To: <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637449652
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/bore.nix b/nixos/modules/services/networking/bore/bore.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +      skipServerPortCheck = mkOption {
> +        type = bool;
> +        default = false;
> +        description = ''
> +          Skip address/port duplication check for remote proxy servers.
> +        '';
> +      };

Negatively named "disable foo" booleans usually make more sense when refactored to positive "enable foo" booleans.

E.g. here that'd be `enableLocalPortCheck` (default `true`) and `enableServerPortCheck` (default `true`).

For convenience you could use this common pattern, if the "Whether to enable" wording is appropriate:
```nix
mkEnableOption "..." // {
  default = true;
  example = false;
}
```
