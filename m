From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Thu, 08 Oct 2026 04:07:26 +0000
Message-ID: <571327.rc4214495163@nixpkgs.nixlore.dev>
In-Reply-To: <571327.rc4211760623@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.rc4211760623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4214495163
X-GitHub-Login: MiniHarinn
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

I kinda agree with you, this does make lots of sense when I tried looking at it from another perspective.
