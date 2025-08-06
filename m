From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Wed, 06 Aug 2025 18:10:04 +0000
Message-ID: <431450.rc2257921864@nixpkgs.nixlore.dev>
In-Reply-To: <431450.patch.79748defd7b7@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev> <431450.patch.79748defd7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#discussion_r2257921864
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ;
> +
> +  maintainer = mkOptionType {
> +    name = "maintainer";
> +    check = email: lib.elem email (lib.attrValues lib.maintainers);
> +    merge =
> +      loc: defs:
> +      lib.listToAttrs (lib.singleton (lib.nameValuePair (lib.last defs).file (lib.last defs).value));

Style nit: this feels unnecessarily complex just to get it formatted on a single line?

Or at least, using `listToAttrs` with an explicit singleton feels like a code smell.

```suggestion
      {
        ${(lib.last defs).file} = (lib.last defs).value;
      }
```

I also feel like the merge function only looking at the `last` definition requires some explanation and/or justification, perhaps as a comment?
