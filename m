From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 00:00:11 +0000
Message-ID: <472353.rc2637445382@nixpkgs.nixlore.dev>
In-Reply-To: <472353.r3601373867@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.r3601373867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637445382
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server/options.nix b/nixos/modules/services/networking/bore/server/options.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    secretFile = mkOption {
> +      type = nullOr path;
> +      default = null;
> +      description = ''
> +        Optional path to file containing secret for authentication.
> +      '';
> +    };

A lot of these options are duplicated across `local/options.nix` and `server/options.nix`.

I'd suggest refactoring to `local-options.nix`, `server-options.nix` and `common-options.nix` and having the first two import the common options.
