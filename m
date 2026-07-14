From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Tue, 14 Jul 2026 09:24:01 +0000
Message-ID: <539500.rc3577628355@nixpkgs.nixlore.dev>
In-Reply-To: <539500.rc3545050035@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.rc3545050035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r3577628355
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -581,6 +581,96 @@ rec {
> [...]
> +    x:
> +    getApplication' x (
> +      x.meta.mainApplication or (
> +        # This could be turned into an error when 23.05 is at end of life
> +        lib.warn
> +          "getApplication: Package ${
> +            lib.strings.escapeNixIdentifier x.meta.name or x.pname or x.name
> +          } does not have the meta.mainApplication attribute. We'll assume that the main application has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main application, please set `meta.mainApplication` in its definition to make this warning go away. Otherwise, if the package does not have a main application, or if you don't control its definition, use getApplication' to specify the name to the program, such as lib.getApplication' vscodium \"VSCodium.app\"."

I think so, if you don't want to do the undeprecation in getExe.  You could even just leave off the `or`, but you can probably get a nicer error message if you throw.
