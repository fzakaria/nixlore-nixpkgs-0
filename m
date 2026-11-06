From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgccjit: Teach the embedded driver where binutils and libc are
Date: Fri, 06 Nov 2026 21:09:09 +0000
Message-ID: <584104.rc4497608011@nixpkgs.nixlore.dev>
In-Reply-To: <584104.patch.a9c3e0391ee6@nixpkgs.nixlore.dev>
References: <584104@nixpkgs.nixlore.dev> <584104.patch.a9c3e0391ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104#discussion_r4497608011
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -57,7 +57,9 @@ let
>          {
>            inherit explicitRequires lndir emacs;
>          }
> -        // lib.optionalAttrs withNativeCompilation {
> +        # Only set where Emacs itself still sets it, which since the libgccjit
> +        # changes is just Darwin (see make-emacs.nix).

In the future `which since the libgccjit changes` is going to read as nonsensical.
