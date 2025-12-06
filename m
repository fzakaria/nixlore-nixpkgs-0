From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Sat, 06 Dec 2025 18:10:55 +0000
Message-ID: <468166.rc2595222704@nixpkgs.nixlore.dev>
In-Reply-To: <468166.patch.9a417f873cd3@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev> <468166.patch.9a417f873cd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#discussion_r2595222704
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.security.run0;
> +
> +  sudoAlias = pkgs.writeScriptBin "sudo" ''run0 "$@"'';

nit:

```suggestion
  sudoAlias = pkgs.writeScriptBin "sudo" ''exec run0 "$@"'';
```

This way you don't end up with a bash process in the process hierarchy. Less to think about with signal forwarding.
