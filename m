From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Mon, 27 Oct 2025 22:04:18 +0000
Message-ID: <456138.rc2467192150@nixpkgs.nixlore.dev>
In-Reply-To: <456138.rc2465223588@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev> <456138.rc2465223588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2467192150
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -726,7 +726,7 @@ rec {
>          pkgsTargetTarget = otherSplices.selfTargetTarget;
>        };
>        spliced = extra spliced0 // spliced0 // keep self;
> -      self = f self // {
> +      self = f spliced0 // {

Right, what I mean is that if you do this:

```nix
makeScopeWithSplicing' {
  …
  f = self: {
    foo = self.callPackage … { };
    bar = self.callPackage ({ foo }: …) { };
  };
}
```

then `bar`’s `foo` dependency already has `.__spliced` today, because `callPackage` is defined in terms of `spliced`. Most packages are defined with `callPackage` already. (The return values of `callPackage` don’t have it, though; that’s added in later.)

What would change is that `self.bar` would gain `.__spliced` where it doesn’t currently have it – to me, this is less confusing than the status quo. OTOH, it does have the effect that:

```nix
makeScopeWithSplicing' {
  …
  f = self: {
    foo = self.callPackage … { };
    bar = self.foo;
  };
}
```

…would put `bar.__spliced` in the unspliced versions of the scope used to splice together the scope. That could be a problem; I’d assume it’s what’s happening with https://github.com/NixOS/nixpkgs/pull/456138#issuecomment-3453240628.

(Maybe that is what you meant, but just making sure.)
