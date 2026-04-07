From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: escape environment.variables values
Date: Tue, 07 Apr 2026 18:56:44 +0000
Message-ID: <507648.rc3047222972@nixpkgs.nixlore.dev>
In-Reply-To: <507648.rc3046576836@nixpkgs.nixlore.dev>
References: <507648@nixpkgs.nixlore.dev> <507648.rc3046576836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507648#discussion_r3047222972
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -26,7 +26,23 @@ let
>        ];
>  
>        exportVariables = lib.mapAttrsToList (
> -        n: v: ''export ${n}="${lib.concatStringsSep ":" v}"''
> +        n: v:
> +        ''export ${n}="${
> +          lib.concatStringsSep ":" (

I intentionally didn't state whether `environment.variables` *should* allow code execution. I'm not sure. I do think it's more reasonable for the values to not be interpreted as shell code, especially given that it has to be "shell agnostic". And the option description doesn't commit to the current implementation. But it's been like this for a long time, and escaping now could break people's setups.

Anyone who wants to smuggle weird values can already use `lib.escapeShellArg` today, but after this change there would be no equivalent escape-hatch to selectively allow code execution. There is `environment.extraInit`, but it has a different shape (arbitrary text, rather than attrsOf, which is harder to compose). It's not just changing a default, but making the interface less powerful.

I didn't initially realise that you just wanted to smuggle JSON. I jumped to the conclusion that if you're escaping variable values, you *must* be trying to prevent all special shell interpretation. You weren't, and your intention of *allowing more* values rather than restricting them is less controversial than what I read into it. Still, this partial escaping would be extremely confusing, to the point that I'd rather not have it at all, and require users to `environment.variables.FOO = lib.escapeShellArg ...;`.
