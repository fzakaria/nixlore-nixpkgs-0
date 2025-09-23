From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/readline: init
Date: Tue, 23 Sep 2025 20:24:59 +0000
Message-ID: <441801.rc2373369919@nixpkgs.nixlore.dev>
In-Reply-To: <441801.patch.0fd47af093d5@nixpkgs.nixlore.dev>
References: <441801@nixpkgs.nixlore.dev> <441801.patch.0fd47af093d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441801#discussion_r2373369919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/readline.nix b/nixos/modules/programs/readline.nix
> @@ -0,0 +1,135 @@
> [...]
> +  finalConfig =
> +    let
> +      configStr = lib.concatStringsSep "\n" (
> +        lib.mapAttrsToList mkSetVariableStr cfg.variables ++ lib.mapAttrsToList mkBindingStr cfg.bindings
> +      );
> +    in
> +    ''
> +      ${if cfg.rhel then rhelConfig else ""}

```suggestion
      ${lib.optionalString cfg.rhel rhelConfig}
```
