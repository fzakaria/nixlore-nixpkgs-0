From: "spwhitton" <spwhitton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgccjit: Teach the embedded driver where binutils and libc are
Date: Tue, 10 Nov 2026 10:58:33 +0000
Message-ID: <584104.rc4524040066@nixpkgs.nixlore.dev>
In-Reply-To: <584104.rc4497608011@nixpkgs.nixlore.dev>
References: <584104@nixpkgs.nixlore.dev> <584104.rc4497608011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104#discussion_r4524040066
X-GitHub-Login: spwhitton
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

Thanks, fixed it.
