From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: strictly enforce only overrides in `overrides.nix`
Date: Sun, 31 Aug 2025 14:06:32 +0000
Message-ID: <438906.c3240170197@nixpkgs.nixlore.dev>
In-Reply-To: <438906@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906#issuecomment-3240170197
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could there be a scenario where you'd like to have the same package available as two attributes with some overrides applied? Maybe a different version or something else.
> 
> In this case, it's not unthinkable to add a new attribute via override. Now, I don't know whether that hypothetical scenario is something you'd like to deal with differently and still keep out of overrides.nix.

This is certainly something worth considering.

My understanding is that the intention of `overrides.nix` is purely to provide a way to tweak plugins from `generated.nix` and `luaPackagesPlugins.nix`, so I don't think it really needs to handle variants.

The closest I can see to a variant is `ssr`: https://github.com/NixOS/nixpkgs/pull/438906/files#diff-5a523ef120c1096205b2620474ded6471974da5b75beb6083781cfe767bd72c4

(Although I'm not sure if it is _intended_ that there is both a `ssr` and `ssr-nvim` attribute, one with overrides and one without?)

As I've done there, these cases _can_ be handled by adding them to the `non-generated` tree and accessing the base-variant, e.g:

```nix
# plugins/non-generated/foo/default.nix
{ vimPlugins }:
vimPlugins.bar.overrideAttrs {
  # ...
}
```

I'll let the vim team decide whether they'd prefer the strict enforcement proposed in this PR or another approach that allows introducing new attributes in `overrides.nix` to allow for multiple variants of the same plugin.

---

> > As the eval CI ignores `vimPlugins`,
>
> > Why is that btw? Are they not built on hydra and why?
> 
> This happened in #377508. We decided to exclude regular vim plugins from hydra for two main reasons:

I agree with the reasoning, but it does make it difficult to verify a PR doesn't break anything. I struggle to get nixpkgs-review to build the `vimPluins` set, for example, although I'm sure the vim team know some tricks.

> We should find a way to at least eval them, but possibly even pass them to nixpkgs-review to build. They should not count as rebuilds though. Does that make sense?

That'd be great.

I do feel like _something_ should be automatically evaluating and building modified plugins to avoid unnoticed regressions in PRs.

I'm guessing this **doesn't** apply more broadly to all packages with `meta.hydraPlatforms = []` and there are good reasons not to eval/build them normally?
