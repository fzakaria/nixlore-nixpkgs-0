From: "zSuperx" <zSuperx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 01:10:05 +0000
Message-ID: <472353.rc2637474810@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2637445382@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2637445382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637474810
X-GitHub-Login: zSuperx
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

I'm unfamiliar with this pattern of two files importing 1 in the context of an option module system. Would each of `server-options.nix` and `local-options.nix` have the following?
```nix
imports = [
  ./common-options.nix
];
```
Or are you implying the use of the `import` keyword, since that re-evaluates the target path per invocation. And if so, what would that look like?
