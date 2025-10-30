From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Thu, 30 Oct 2025 19:11:07 +0000
Message-ID: <455994.c3469669563@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#issuecomment-3469669563
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000


> Can someone help me updating https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/prefer-remote-fetch/default.nix#L25 to fit this?

The `fetchurl` part should work for now, as there's currently no `fetchurl (finalAttrs: { })` usage in Nixpkgs. There soon will be, as #456751 is using it. `fetchhg (finalAttrs: { })` probably exists in Nixpkgs, though.

The safest way to extend these build helper in an overlay and avoid breaking transient compatibility layer such as #271762's is to handle plain attrset and unfixed set differently. You can write it this way:
```nix
self: super:
let
  inherit (self) lib;
  safeExtends =
    newArgs: args:
    if lib.isFunction args then
      lib.extend (_: lib.toFunction newArgs) args
    else
      args // lib.toFunction newArgs args;
{
  fetchurl =
    fpArgs:
    super.fetchurl (safeExtends (args: { preferLocalBuild = args.preferLocalBuild or false; }) fpArgs);
}
```

Things will get much easier without considering the potential difference between `construct args` and `construct (_: args)`. The fetchers overridden in the above-linked overlay should all support this:
```nix
self: super:
let
  inherit (self) lib;
in
{
  fetchurl =
    fpArgs:
    super.fetchurl (lib.extends
      (finalAttrs: args: { preferLocalBuild = args.preferLocalBuild or false; })
      (lib.toFunction fpArgs));
}
```

> ```nix
> nix-repl> fetchurl.overrideDerivation (_: { abc = ""; })
> error:
> ```

While `lib.makeOverridable` does provide `result.overrideDerivation` and build helpers called with `callPackage` do have, e.g., `fetchurl.overrideDerivation`, this doesn't mean they are usable. After all, `fetchurl` is not a derivation.
