From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 16:38:25 +0000
Message-ID: <571327.rc4209477950@nixpkgs.nixlore.dev>
In-Reply-To: <571327.rc4208697644@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.rc4208697644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4209477950
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -398,24 +361,15 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals (hasFeature "gr-uhd") [ "share/gnuradio/examples/uhd" ]
>    ++ lib.optionals (hasFeature "gr-qtgui") [ "share/gnuradio/examples/qt-gui" ];
>  
> -  # NOTE: Other outputs are disabled due to upstream not using GNU InstallDIrs
> -  # cmake  module. It's not that bad since it's a development package for most
> -  # purposes. If closure size needs to be reduced, features should be disabled
> -  # via an override.
> -  outputs = [

I thought surfacing the output at the top is a good idea, just like how we place `__structuredAttrs` and `strictDeps`. I can also move it back if you wanted :)
