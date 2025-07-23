From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Wed, 23 Jul 2025 10:02:59 +0000
Message-ID: <425773.rc2225043252@nixpkgs.nixlore.dev>
In-Reply-To: <425773.rc2217375788@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev> <425773.rc2217375788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#discussion_r2225043252
X-GitHub-Login: limwa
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

@wolfgangwalther it appears this code in `multiple-outputs.sh` that relies on outputs having a fixed order when returned by `getAllOutputNames` https://github.com/NixOS/nixpkgs/blob/54066a57598ff5d22ed30a746603a524667250fc/pkgs/build-support/setup-hooks/multiple-outputs.sh#L186-L189
