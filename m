From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Mon, 12 Oct 2026 08:12:58 +0000
Message-ID: <568738.rc4245896585@nixpkgs.nixlore.dev>
In-Reply-To: <568738.patch.c28b0c9c849f@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.patch.c28b0c9c849f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4245896585
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -97,11 +80,56 @@ let
> [...]
> +    if patch == [ ] then
> +      [ ]
> +    else
> +      let
> +        # We only expect a single patch.
> +        # TODO warn if there's more than one patch.
> +        p = builtins.head patch;
> +      in

```suggestion
      let
        # We only expect a single patch.
        p = lib.warnIf (builtins.length patch > 1) "multiple applicable versions of patch '${name}'" (
          builtins.head patch
        );
      in
```

Could do something like this?
