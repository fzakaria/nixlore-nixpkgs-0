From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Fri, 01 May 2026 22:48:32 +0000
Message-ID: <498932.rc3175494848@nixpkgs.nixlore.dev>
In-Reply-To: <498932.patch.a64df99abac4@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev> <498932.patch.a64df99abac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3175494848
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -214,22 +214,23 @@ rec {
> [...]
> -        options = builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix);
> +        options = optionsNix;
>          # merge with an empty set if baseOptionsJSON is null to run markdown
>          # processing on the input options
> -        baseJSON = if baseOptionsJSON == null then builtins.toFile "base.json" "{}" else baseOptionsJSON;
> +        # TODO: allow baseJSON to be passed to the top-level function as an actual nix attrset instead
> +        baseOptions =
> +          if baseOptionsJSON == null then { } else (builtins.fromJSON (builtins.readFile baseOptionsJSON));

```
       … while calling the 'readFile' builtin
         at /nix/store/4w9ai1wgcx9jjaqm9na5vm7qj3dy69jk-source/nixos/lib/make-options-doc/default.nix:222:72:
          221|         baseOptions =
          222|           if baseOptionsJSON == null then { } else (builtins.fromJSON (builtins.readFile baseOptionsJSON));
             |                                                                        ^
          223|         __structuredAttrs = true;

       … while realising the context of path '/nix/store/xi0iakbr6vw06r0dfpajidq7d2ag63l2-lazy-options.json'

       error: path 'xqm3nmbm6d4dfrakdvavp0brm0q3qxgz-lazy-options.json.drv' is not valid
```

This is a bit critic, probably because of how the eval CI chunks up derivations to eval and doesn't actually try to build them.

Essentially, this is failing because it is [IFD](https://nix.dev/manual/nix/2.34/language/import-from-derivation). The `baseOptionsJSON` [supplied](https://github.com/NixOS/nixpkgs/blob/01f34771b4ecb71c5d6c246d25fc0a3e5b25028f/nixos/modules/misc/documentation.nix#L111-L180) is a derivation that must be built before it can be read.

If we want to support `baseOptions` being another derivation, then it must be passed in as a path (or derivation) not an attrset.
