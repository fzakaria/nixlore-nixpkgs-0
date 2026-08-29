From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Sat, 29 Aug 2026 21:17:56 +0000
Message-ID: <554366.rc3887705169@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3887705169
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -0,0 +1,95 @@
> [...]
> +    package = lib.mkOption {
> +      description = "Package to use for git-pages";
> +      defaultText = "The git-pages package that provided this module.";
> +      type = lib.types.package;
> +    };
> +
> +    secretFile = lib.mkOption {
> +      description = "Path to secrets.toml";

This is not descriptive enough IMHO. As we want to avoid consumers of this service to accidentally make secrets world-readable, my own description of `environmentFile`:

```nix
environmentFile = mkOption {
  description = ''
    File that contains values for the git-pages config. This file may be used for secrets.


    ::: {.note}
    See the [git-pages documentation](https://git-pages.org/running-a-server/#environment-variables) on environment variables.
    :::
  '';
  type = nullOr path;
  default = null;
  example = "/run/secrets/git-pages.env";
};
```

Translates nicely to:

```suggestion
      description = ''
        File that contains secrets for the git-pages config.
        If values in this file are set, any options specified take priority over the options set in
        {option}`git-pages.settings`.
    
        ::: {.note}
        See the [git-pages documentation](https://git-pages.org/running-a-server/#configuration) on 
        secrets and environment variables.
        :::
      '';
```
