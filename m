From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Fri, 03 Jul 2026 16:08:53 +0000
Message-ID: <538143.rc3520940570@nixpkgs.nixlore.dev>
In-Reply-To: <538143.rc3520902468@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev> <538143.rc3520902468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#discussion_r3520940570
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -254,19 +266,14 @@ in
> [...]
> -    // (
> -      if drv ? overrideAttrs && builtins.isFunction drv.overrideAttrs then
> -        { overrideAttrs = x: lib.derivations.warnOnInstantiate msg (drv.overrideAttrs x); }
> -      else
> -        { }
> -    );
> +    // genAttrs paths (name: warn msg drv.${name})
> +    // genAttrs outputs (name: warnOnInstantiate msg drv.${name})


I started off with something like:

```nix
// listToAttrs (
  map (output: rec {
    name = output + "Path";
    value = warn msg drv.${name};
  }) (drv.outputs or [] + ["drv"])
)
```

before I realized we also need to recurse into the output-attrs. A concatMap that also handles output attrs would be even messier, and would also need to handle `drvPath` separately.

IMO the separate `genAttrs` are much more declarative and readable.

I'm not sure if you were thinking from a performance perspective, but if so I don't think that's too relevant to `warnOnInstantiate`, which is typically only applied to deprecated packages. Typically, only a handful of `warnOnInstantiate`-wrapped packages will be ever be evaluated in a user's config, for example.

[^1]: most usage of nixpkgs will only ever evaluate one or two packages with warnings
