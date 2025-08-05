From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: add warning for usage with non-stdenv derivations
Date: Tue, 05 Aug 2025 20:30:01 +0000
Message-ID: <431189.rc2255275690@nixpkgs.nixlore.dev>
In-Reply-To: <431189.rc2255201448@nixpkgs.nixlore.dev>
References: <431189@nixpkgs.nixlore.dev> <431189.rc2255201448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431189#discussion_r2255275690
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
> @@ -69,12 +69,15 @@ if lib.isDerivation attrs && attrs ? overrideAttrs then
> [...]
>    let
> -    # TODO(@sternenseemann): remove drvAttrs special casing
>      # If we don't have overrideAttrs, it is extremely unlikely that we are seeing
>      # a derivation constructed by stdenv.mkDerivation. Since srcOnly assumes
>      # that we are using stdenv's setup.sh, it therefore doesn't make sense to
>      # have derivation specific logic in this branch.
> -    args = attrs.drvAttrs or attrs;
> +    # TODO(@sternenseemann): remove drvAttrs special casing in NixOS 26.05

I would change it to

```nix
  args = attrs;
```

There is not really a plausible situation where you should be able to pass a derivation to `srcOnly` that does not have an `overrideAttrs` and `srcOnly` would work as expected. So our expectation would be that if we are in this branch we are using `srcOnly` as a builder and there is no reason for a `drvAttrs` set to be passed.
