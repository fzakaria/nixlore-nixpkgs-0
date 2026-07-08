From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impossible to customise kernel configfile (makeOverridable shadowing)
Date: Wed, 08 Jul 2026 21:30:18 +0000
Message-ID: <539722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539722
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### The problem

```nix
nix-repl> f = lib.makeOverridable ({ a, b }: { val_a = a; val_b = b; })
nix-repl> g = lib.makeOverridable ({ c }: f { a = c * 10; b = c * 100; })
nix-repl> x = g { c = 10; }
nix-repl> x
{
  override = { ... };
  overrideDerivation = «lambda overrideDerivation @ ...»;
  val_a = 100;
  val_b = 1000;
}
```

How do I override `a`?

Naïvely, one might think that `g`, ultimately, returns a result of a call to `f`, so, given that `f` was made overridable, it should be possible to do `x.override { a = 11; }`. But, of course, this doesn’t work because the second `makeOverridable` on `g` _is shadowing_ the one that was coming from `f`.

### Why

My use case is that I want to customise the `configfile` of my kernel, where by “customise” I mean e.g. add a `postBuild` to the `configfile` expression to tweak the config.

I checked the source and saw that [`kernel/build.nix`](https://github.com/NixOS/nixpkgs/blob/9cc2f852332bb971cc3741bcf11ce999211ebbf5/pkgs/os-specific/linux/kernel/build.nix#L65) (aka `manualConfig`) takes `configfile`as an argument and the whole thing is wrapped in `lib.makeOverridable`. This is then called from [`kernel/generic.nix`](https://github.com/NixOS/nixpkgs/blob/9cc2f852332bb971cc3741bcf11ce999211ebbf5/pkgs/os-specific/linux/kernel/generic.nix#L290) (aka `buildLinux`), so, I figured, I can just override `configfile`.

Unfortunately, the entirety of `buildLinux` is wrapped in `makeOverridable` too, which means that `makeOverridable` on the kernel is basically useless. For me, this means that I can’t just easily add an extra step to the standard `configfile` derivation, or at least I can’t see how, other than reimplementing `buildLinux` myself.

### Solutions

The simplest solution that I could think of would be to just make `makeOverridable` preserve the `override` attribute if it already exists e.g. by renaming it to, I don’t know, `override_` (and then `override__` and so on).

While searching through the issue tracker, I also noticed that `makeOverridableWithName` from #87394 (cc @infinisil) could have also addressed this, e.g. if `manualConfig` and `buildLinux` were to define differently named override functions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539722
