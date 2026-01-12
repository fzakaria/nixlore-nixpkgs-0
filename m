From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Mon, 12 Jan 2026 11:01:19 +0000
Message-ID: <474456.c3737986385@nixpkgs.nixlore.dev>
In-Reply-To: <474456@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#issuecomment-3737986385
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT, this PR does not address the fundamental issues caused by current `by-name` limitations around sometimes producing unusable override interfaces (e.g. in the case of conditional `stdenv`s) that led to @wolfgangwalther’s original PR being abandoned, right?

Unfortunately it doesn't. Personally I rarely override packages (I have 3 overrides that all set `withXYZ`, not changing package dependencies directly), I'd say it's acceptable to make this regression, there are 11 such packages if I counted correctly.
If we want to keep override compatibility, we could remove those changes from this PR (or split the simple changes to a new one).

> 
> > * I feel like we really should avoid the `{ ... }@args` pattern. It's complex, difficult to understand for new maintainers, and there's really no good reason to have it when we can just have `luajit` in the list of function inputs.
> 
> Avoiding it produces the worse outcome where you have a load‐bearing `foo'` but can still refer to the non‐overridden `foo` later in the package, as well as resulting in more code churn.

I partially agree, whenever I've seen a `foo'` being introduced, I checked for potential errors of using `foo`, but found none :)
On the other hand, the indication that it is not directly coming from `pkgs` makes it clear that it was changed in some ways.
(Not the exact same scenario, I'm especially annoyed with it when a new package-like argument gets introduced at the top level, for example`java` and I have to open up all-packages.nix to find out what actual dependency it uses.)
I'm fine with either options.

> for `{ ... }@args` or `foo'` problem we have rfc [NixOS/rfcs#192](https://github.com/NixOS/rfcs/pull/192) and implementation #464396

Great! I wonder if it can solve the previous overriding problem, or if it's out of scope of the intended use of the RFC. If we can separately override the arguments of `package.nix` and `pins.nix`, `pins.nix` could handle crafting the exact dependencies with override, e.g.:
```nix
{
  stdenv,
  darwin,
}@args:
{
  stdenv = if args.stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else args.stdenv;
}
```
And keep `package.nix` as it was before, basically acting as the old `all-packages.nix` that is scoped to a package. Again, I'm not sure if it's an intended use case as it was created to pin versions.

What do you think @emilazy, how should we proceed?
