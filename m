From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] guileImportsCheckHook: init and convert various
Date: Sun, 13 Sep 2026 18:42:53 +0000
Message-ID: <562657.rc4000511654@nixpkgs.nixlore.dev>
In-Reply-To: <562657.rc3997974801@nixpkgs.nixlore.dev>
References: <562657@nixpkgs.nixlore.dev> <562657.rc3997974801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562657#discussion_r4000511654
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/guileImportsCheckHook.section.md b/doc/hooks/guileImportsCheckHook.section.md
> @@ -0,0 +1,25 @@
> [...]
> +  guileImportsCheckHook,
> +  # ...
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  # ...
> +
> +  nativeBuildInputs = [ guileImportsCheckHook ];

Hmmmmm. I almost wonder if this should just be a `propagatedNativeBuildInputs` of `guile`? then we can do the `stdenv.buildPlatform == stdenv.hostPlatform` check in guile itself? I think I would prefer this:

guile derivation:
```nix
propagatedNativeBuildInputs = lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
  guileImportsCheckHook
];
```
then in situations where the conditional fails the `guileImportsCheck` list is just ignored. Otherwise this just seems kinda footgun'y and hard to use. 

This is what python does in its builder: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L349-L352

But given guile doesn't have a builder...

What do you/others think?
