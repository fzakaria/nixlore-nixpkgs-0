From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Sat, 19 Jul 2025 17:40:35 +0000
Message-ID: <425773.rc2217387843@nixpkgs.nixlore.dev>
In-Reply-To: <425773.rc2217375788@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev> <425773.rc2217375788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#discussion_r2217387843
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

If I were to fix `getAllOutputNames`, it would be something like this https://github.com/NixOS/nixpkgs/pull/425773#issuecomment-3081786793. Like the comment says, it only addresses `getAllOutputNames` and scripts using `$outputs` or `${outputs[@]}` would not be fixed.

Also, in response to https://github.com/NixOS/nixpkgs/pull/425561#issuecomment-3081778212, it was said that relying on the order of `getAllOutputNames` is not correct, which I tend to agree with. Imo, `getAllOutputNames` should only be used for applying some steps equally to all outputs, where order does not matter.

I also searched Nixpkgs for occurrences of `getAllOutputNames`, `$outputs`, `${outputs[*]}`, `${outputs[@]}` and there were not that many occurrences. And the places where those were being used either the order was not relevant or there was already some fix in place to ensure the order was correct (look at `expect-fail.sh`). Only some JDK (jdk8, jetbrains-jdk) derivations were expecting the order to be correct and those are already being fixed.

In the end, if a fix for `getAllOoutputNames` is provided, I think it should be temporary. More (and clearer) documentation is needed to `$outputs` on the nix side and to `getAllOutputNames` on Nixpkgs side.
