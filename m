From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 20:41:59 +0000
Message-ID: <571327.rc4211760623@nixpkgs.nixlore.dev>
In-Reply-To: <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4211760623
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -281,6 +281,17 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "gnuradio";
>    version = "3.10.12.0";
>  
> +  # NOTE: Other outputs are disabled due to upstream not using GNU InstallDIrs
> +  # cmake  module. It's not that bad since it's a development package for most
> +  # purposes. If closure size needs to be reduced, features should be disabled
> +  # via an override.
> +  outputs = [

TBH, I really dislike putting the outputs between `version` and `src`, and I'll tell you exactly why: `version` and the `src`'s `hash` naturally change together most of the time. Putting them near each other ensures that a patch that changes both of them will consist of a single diff hunk.

In general, I think the existence of outputs is a minor detail in comparison to the version and src's arguments, so I don't think it should be so close to the beginning.

OTH, I won't mind at all putting the `passthru` right before `meta` - that kind of makes sense.
