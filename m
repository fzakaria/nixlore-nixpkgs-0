From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] various: fix ld64 darwin build issues
Date: Wed, 01 Jul 2026 14:03:43 +0000
Message-ID: <537396.rc3506553790@nixpkgs.nixlore.dev>
In-Reply-To: <537396.rc3506504082@nixpkgs.nixlore.dev>
References: <537396@nixpkgs.nixlore.dev> <537396.rc3506504082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537396#discussion_r3506553790
X-GitHub-Login: sempiternal-aurora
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

The plan is for it to be fixed in #536365, we accidentally removed a hardening disable flag on darwin that meant undefined behaviour in ld64 causes builds to fail. This will be fixed in the next staging cycle, so will be in master for at most a month maybe. This really is intended to be just a quick fix for one staging cycle. Can definitely still simplify the pattern, and have quickly done it.
