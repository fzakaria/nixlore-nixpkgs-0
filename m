From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Tue, 07 Jul 2026 17:36:41 +0000
Message-ID: <538143.rc3538493042@nixpkgs.nixlore.dev>
In-Reply-To: <538143.rc3538398002@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev> <538143.rc3538398002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#discussion_r3538493042
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -254,19 +266,17 @@ in
> [...]
> -        { }
> -    );
> +    // genAttrs paths (name: warn msg drv.${name})
> +    // genAttrs (drv.outputs or [ ]) (name: warnOnInstantiate msg drv.${name})
> +    // {
> +      ${if isFunction (drv.overrideAttrs or null) then "overrideAttrs" else null} =
> +        args: warnOnInstantiate msg (drv.overrideAttrs args);
> +    };

I was on the fence about doing this, but decided to go for the DRY approach as I didn't think performance was particularly relevant here (deprecated leaf-package aliases). Happy to do so regardless, if you think it's worth it.

I'll certainly apply optimizations to #537799, though, as that may be a warmer codepath (at least in CI).

---

If we were micro-optimizing, I believe a single `mapAttrs` over `drv`, with no `//` at all, gets allocations down to 1. Actual attr-value lookups may be _slightly_ more expensive, but that's probably not as relevant:
```nix
let
  paths = [
    "drvPath"
    "outPath"
    "shellPath"
  ];
  outputs = drv.outputs or [];
in
mapAttrs (
  name: value:
  if name == "overrideAttrs" && isFunction value then
    args: warnOnInstantiate msg (value args);
  else if elem name paths then
    warn msg value
  else if elem name outputs then
    warnOnInstantiate msg value
  else
    value
) drv;
```
