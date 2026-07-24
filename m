From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: pick additional gcc 16 fixes onto wip-gcc-16
Date: Fri, 24 Jul 2026 16:32:36 +0000
Message-ID: <545260.rc3646772063@nixpkgs.nixlore.dev>
In-Reply-To: <545260.rc3646741144@nixpkgs.nixlore.dev>
References: <545260@nixpkgs.nixlore.dev> <545260.rc3646741144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545260#discussion_r3646772063
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assimp/package.nix b/pkgs/by-name/as/assimp/package.nix
> @@ -23,6 +27,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # https://src.fedoraproject.org/rpms/assimp/blob/e0ca8c040bfd661b6d68551b6dc189ba33ffdac1/f/assimp-unbundle.patch
> +    # https://salsa.debian.org/debian/assimp/-/tree/c60e93150d63590d671d9aab165cf259c71f5df9/debian/patches
> +    ./use-system-libraries.patch
> +
> +    # GCC 16 gains stronger analysis than previous versions, particularly of
> +    # unused variables. This causes build failures, as assimp builds with
> +    # -Werror by default. Thus, we pull the upstream patch which fixes this.
> +    # The whole patch does not apply, but the fourth hunk does all we need.

works for me. we're never sure what exactly to do when there's also an alternate solution (e.g. take a patch) but we always prefer not having Werror, so I'm happy to switch to that instead. I'll do so in https://github.com/NixOS/nixpkgs/pull/538300 in a moment.
