From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Wed, 15 Jul 2026 16:10:46 +0000
Message-ID: <541746.rc3588912554@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3588912554
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -363,19 +378,28 @@ buildPythonPackage (finalAttrs: {
> [...]
> -          ffmpeg
> -          mp3gain
> -        ];
> +        replaygain = {
> +          singlePluginTestConfig = ''
> +            replaygain:
> +              backend: gstreamer
> +          '';

I'd make this declarative: Nix can be easily converted to Yaml, and since all of the plugins' `singlePluginTestConfig`s start with `"${plugin-name}:"`, deducing the Yaml section can be done automatically too. If in the future we'll encounter plugins that require settings to other yaml sections, we can think how to generalize it then.
