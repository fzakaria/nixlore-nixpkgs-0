From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/pkg-config-wrapper: prepare for structuredAttrs
Date: Wed, 24 Dec 2025 09:23:24 +0000
Message-ID: <472654.c3689225786@nixpkgs.nixlore.dev>
In-Reply-To: <472654@nixpkgs.nixlore.dev>
References: <472654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472654#issuecomment-3689225786
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far so good in terms of rebuilds: this seems to work.

But we now have three ways of substitution in one file, which are all `__structuredAttrs`-safe, but I think it's a bit messy/confusing since it's not immediately clear why we need all these different ways.

I'm tempted to revert the `replaceVars` change and use `substitute` with `--subst-var-by` instead, or rather I'd prefer to have a way to turn the `--subst-var-by` into `replaceVars` as well, but I don't know how to cleanly deal with the placeholder. Using a placeholder-placeholder and replacing that with the proper placeholder manually after resolving the `replaceVars` should work but is not very elegant.

The `makeSetupHook` call is also a bit messy w.r.t. adding the `/nix-support/setup-hook` part by hand so that stdenv handles it properly.

I think it's good to settle on a preferred way to do things before applying the same strategy on some other low-level wrappers, such as `bintools-wrapper` and `cc-wrapper`.
