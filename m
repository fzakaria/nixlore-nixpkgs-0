From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Sun, 01 Feb 2026 21:33:38 +0000
Message-ID: <481563.c3832096628@nixpkgs.nixlore.dev>
In-Reply-To: <481563@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#issuecomment-3832096628
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a Darwin user, but looks clean to me.
> 
> Non-blocking:
> 
>     1. How this patchset interacts with `noGui`?
>        If I am not wrong, this patchset touches graphical APIs more than other things, then it looks orthogonal to a noGui build (in the sense the patches will not affect noGui builds when applied).
>        On the other hand, it looks silly to apply graphical patches to a non-graphical product.
>        Further, currently the code does not allow a "macport+nogui" build, so it makes sense to me to block noGui for emacs-plus builds.

Personally I agree, which is why I originally made emacs-plus not a variant but just a set of patches on the main derivation which you can toggle. I just built a version with noGui and with emacs-plus patches combined and it works fine. Of course as you say the emacs-plus patches are now useless, but I (maybe too philosophically?) think it's not up to "us" to determine that: emacs-plus is just a set of patches to make emacs integrate with non-free macos APIs, and currently those happen to be windowing related, but that feels like an upstream concern.

I do of course, as a prospective user, like the benefit of variants being built by hydra.

Maybe the right solution is a compromise between the original patch and the second one: have `withEmacsPlus` parameter on the original derivation as in the first patch, but register it as a variant, although not by specifying a src but by just overriding a flag (like [emacs-nox](https://github.com/NixOS/nixpkgs/blob/316b15b3302e28da62d2bd78f006ade0e6873560/pkgs/applications/editors/emacs/default.nix#L26-L28))?

>     2. Does it deserve a different `pname`? https://github.com/NixOS/nixpkgs/blob/a32aa4e06ce43fa7f59e217fafa033f50a1e30e9/pkgs/applications/editors/emacs/make-emacs.nix#L147-L160

I'm completely neutral on that. I definitely never thought of changing the pname for this as it's really just upstream emacs with a few light weight patches. Then again, I'd also not change the pname for passing `noGui = true`, so I might not be the best judge of this. LMK what you think and I'll do it, don't mind either way.
