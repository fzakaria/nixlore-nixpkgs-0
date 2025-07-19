From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Sat, 19 Jul 2025 18:28:19 +0000
Message-ID: <425773.rc2217408587@nixpkgs.nixlore.dev>
In-Reply-To: <425773.rc2217375788@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev> <425773.rc2217375788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#discussion_r2217408587
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -630,26 +632,17 @@ stdenv.mkDerivation (finalAttrs: {
>        EOF
>      '';
>  
> -  postFixup = ''
> -    # Build the set of output library directories to rpath against
> -    LIBDIRS=""
> -    for output in $(getAllOutputNames); do

> If I were to fix `getAllOutputNames`, it would be something like this [#425773 (comment)](https://github.com/NixOS/nixpkgs/pull/425773#issuecomment-3081786793).

I'd do it differently: I'd just sort the outputs both with and without structuredAttrs alphabetically. That's consistent and rather simple to do.

It implies the same, though: Scripts should not rely on a specific order of these.
