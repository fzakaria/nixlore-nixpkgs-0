From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Sat, 19 Jul 2025 17:03:00 +0000
Message-ID: <425773.rc2217375788@nixpkgs.nixlore.dev>
In-Reply-To: <425773.patch.1bc0ebeb6708@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev> <425773.patch.1bc0ebeb6708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#discussion_r2217375788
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

Came here because I wanted to see how you dealt with `getAllOutputNames`.. glad to see you just removed it. Will have to keep thinking about this elsewhere, whether we can fix the order of that somehow.
