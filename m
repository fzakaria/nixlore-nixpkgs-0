From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Wed, 14 Oct 2026 06:14:16 +0000
Message-ID: <570621.rc4267390530@nixpkgs.nixlore.dev>
In-Reply-To: <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4267390530
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -18,25 +25,66 @@ let
> [...]
> +      origArgs':
>        let
> +        # Transparently transition `disabled` -> `meta.problems.unsupportedPython`
> +        origArgs =
> +          if isFunction origArgs' then
> +            finalAttrs:
> +            let
> +              previousArgs = origArgs' finalAttrs;

It took me a while to realize why this is called `previousArgs` rather than something more fixpointy.

Something about the word "previous" made my brain think overlays, where prev would be the previous layer being extended. From that perspective this is more like a `final`; but it is a _different_ final fixpoint to the actual `finalAttrs` that has had `disabled` removed and coerced to `meta.problems`.

Maybe words like "raw", "original", "unchecked" convey that better than "previous"? I'm sure there's an even better name out there.
