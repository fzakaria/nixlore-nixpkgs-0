From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Thu, 02 Jul 2026 12:29:29 +0000
Message-ID: <531031.rc3512996841@nixpkgs.nixlore.dev>
In-Reply-To: <531031.patch.495906d50abd@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev> <531031.patch.495906d50abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#discussion_r3512996841
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1140,6 +1140,27 @@ rec {
> [...]
> +            concatMap (
> +              { _file, imports }: map (mapAttrs (_: imports: { inherit _file imports; })) imports
> +            ) allWrappedModules
> +          );
> +        in
> +        attrTag (
> +          mapAttrs (
> +            tag: opt: opt // (optionalAttrs (tagsWithNewTypes ? ${tag}) { type = tagsWithNewTypes.${tag}; })

This is fine as-is, but if it were a "hot" code-path, one micro-optimization we could do is avoid calling `optionalAttrs`:
```suggestion
            tag: opt: opt // {
              ${if tagsWithNewTypes ? ${tag} then "type" else null} = tagsWithNewTypes.${tag};
            }
```
