From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Wed, 09 Sep 2026 19:25:51 +0000
Message-ID: <552662.c5607486095@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5607486095
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `__structuredAttrs= true` and `strictDeps` being always set.

Note: `__structuredAttrs` was already set in `fetchurl`, we only add `strictDeps` (the original version of the PR added `__structuredAttrs` to the mirrorFile but that is now completely sidestepped by `toFile`).
I'll make a release note for the `strictDeps`, but since the function only accepted `nativeBuildInputs` directly (i.e. not via `derivationArgs`) I don't expect problems there.

> `NIX_MIRRORS_${site}`  becoming the official way to add custom mirror sites in addition to overriding mirror candidates.

I've had a change of heart here: I'd prefer to hear from the security people first to have this blessed - and revert to the old behaviour for now. Allowing it later is a matter of trivially shuffling some `if`-statements around and I'd rather decouple that from the change I was actually aiming for here.

The story around `impureEnvVars` is also not great with arbitrary sites.

> [...], and [this] is not considered backward incompatible (we currently don't guarentee the stability of the `<pkg>.overrideAttrs` interdface unless the behaviour is explicitly documented). Nevertheless, I dont mind if you place them together under the "Backward incompatibility" section.

Not only is it not "considered" backwards incompatible because we don't guarantee anything, we don't actually break any existing behaviour here, right, with my latest commit (will be squashed later, but please take a look first)?

This works on master already:
```
$ nix-build --expr 'let pkgs = import ./. { }; in pkgs.hello.src.overrideAttrs (prevAttrs: { env = prevAttrs.env // { NIX_MIRRORS_gnu = "https://ftp.nluug.nl/pub/gnu/"; }; })' --check --keep-failed
resolved derivation: '/nix/store/vhdv9k7hh47yyim225w3kydhk091cbcb-hello-2.12.3.tar.gz.drv' -> '/nix/store/762dlqs2kyb8jjmpkzjwif3rzany6k8h-hello-2.12.3.tar.gz.drv'...
checking outputs of '/nix/store/762dlqs2kyb8jjmpkzjwif3rzany6k8h-hello-2.12.3.tar.gz.drv'...
structuredAttrs is enabled

trying https://ftp.nluug.nl/pub/gnu/hello/hello-2.12.3.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
100  1.13M 100  1.13M   0      0  3.86M      0                              0
100  1.13M 100  1.13M   0      0  3.86M      0                              0
100  1.13M 100  1.13M   0      0  3.85M      0                              0
/nix/store/wj7phsmi7ncidl8k00p489krqss7n9sd-hello-2.12.3.tar.gz
```
> It would also be nice to document the new `NIX_MIRROR_${site}` behaviour in the Nixpkgs Reference Manual, but that's up to you. I'm not particularly good at technical writing, and will give little suggestion on the documentation.

Probably also best to do that after it's decided how much will be allowed for `NIX_MIRRORS_${site}`
