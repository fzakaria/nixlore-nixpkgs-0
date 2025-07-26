From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add new function that overrides possible args of drv
Date: Sat, 26 Jul 2025 09:18:15 +0000
Message-ID: <428540.rc2232821038@nixpkgs.nixlore.dev>
In-Reply-To: <428540.patch.647aeb87d7be@nixpkgs.nixlore.dev>
References: <428540@nixpkgs.nixlore.dev> <428540.patch.647aeb87d7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428540#discussion_r2232821038
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -853,4 +855,15 @@ rec {
> [...]
> +  */
> +  overridePossibleArgs =
> +    drv: overrides:
> +    let
> +      # TODO check that drv isDerivation and overrides is attrset?
> +      availableArgs = attrNames (functionArgs drv.override);
> +    in
> +    drv.override (filterAttrs (arg: _: elem arg availableArgs) overrides);

You could use `intersectAttrs` to avoid the names -> `elem` -> filter pipeline.
It's not specific to packages. It could be any `f` instead of `drv.override`.
Here's how that could look: `ignoreUndeclaredArgs drv.override { enableFoo = true; }`
