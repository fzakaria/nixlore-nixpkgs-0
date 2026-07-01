From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] various: fix ld64 darwin build issues
Date: Wed, 01 Jul 2026 13:56:44 +0000
Message-ID: <537396.rc3506504082@nixpkgs.nixlore.dev>
In-Reply-To: <537396.patch.27f813249bb0@nixpkgs.nixlore.dev>
References: <537396@nixpkgs.nixlore.dev> <537396.patch.27f813249bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537396#discussion_r3506504082
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -418,10 +424,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      NIX_CFLAGS_COMPILE = "-fuse-ld=lld";
> +    }
>      // lib.optionalAttrs (variant == "macport") {
>        # Fixes intermittent segfaults when compiled with LLVM >= 7.0.
>        # See https://github.com/NixOS/nixpkgs/issues/127902
> -      NIX_CFLAGS_COMPILE = "-isystem ${./macport-noescape-noop}";
> +      # TODO: Clean up on `staging`
> +      NIX_CFLAGS_COMPILE = "-isystem ${./macport-noescape-noop} -fuse-ld=lld";

> TODO: Clean up on `staging`

I am not a big fan of duplicating `-fuse-ld=lld` in two places.  But I am fine with this change if `-fuse-ld=lld` and friends will be removed soon.  The TODO comment seems to indicate that they will be removed soon.  But I am not sure when.  The comment mentions "staging", does it mean in this staging cycle or the next one?  Who will remove them?

If `-fuse-ld=lld` is going to stay for some time, maybe something like this is better?

```nix
// {
  NIX_CFLAGS_COMPILE =
    # comment
    lib.optionalString (variant == "macport") "-isystem ${./macport-noescape-noop}"
    # comment
    + lib.optionalString stdenv.hostPlatform.isDarwin " -fuse-ld=lld";
}
```
