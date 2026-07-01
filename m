From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] various: fix ld64 darwin build issues
Date: Wed, 01 Jul 2026 13:33:22 +0000
Message-ID: <537396.rc3506320799@nixpkgs.nixlore.dev>
In-Reply-To: <537396.patch.27f813249bb0@nixpkgs.nixlore.dev>
References: <537396@nixpkgs.nixlore.dev> <537396.patch.27f813249bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537396#discussion_r3506320799
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -422,6 +428,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        # See https://github.com/NixOS/nixpkgs/issues/127902
>        NIX_CFLAGS_COMPILE = "-isystem ${./macport-noescape-noop}";
> +    }
> +    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +      # workaround for ld64 hardening issue
> +      #
> +      # TODO: Clean up on `staging`
> +      NIX_CFLAGS_COMPILE = "-fuse-ld=lld";

`NIX_CFLAGS_COMPILE` set when `variant == "macport"` should not be discarded.
