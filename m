From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: update patches for tree-sitter 0.26 compatibility
Date: Fri, 24 Apr 2026 16:24:19 +0000
Message-ID: <513084.rc3139013288@nixpkgs.nixlore.dev>
In-Reply-To: <513084.patch.b2d91e208ccc@nixpkgs.nixlore.dev>
References: <513084@nixpkgs.nixlore.dev> <513084.patch.b2d91e208ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513084#discussion_r3139013288
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -252,13 +252,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      pkg-config
> -  ]
> -  ++ lib.optionals (variant == "macport") [
>      texinfo
>    ]
>    ++ lib.optionals srcRepo [
>      autoreconfHook
> -    texinfo

Analogously to autotools, texinfo is only needed when building from a source tree, but not when building release tarballs, since in the case of release tarballs, the precompiled .info files are already provided (much like the `configure` script is also provided in release tarballs, and hence autotools are not needed).

Unless I'm mistaken, this change would bring texinfo to the closure in any case, instead of just when building from a srcRepo.

At any rate, this change seems out of the scope of this PR, right?
