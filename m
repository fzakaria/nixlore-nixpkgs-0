From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 08:04:22 +0000
Message-ID: <541746.rc3593647302@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3588912554@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3588912554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3593647302
X-GitHub-Login: staticdev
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

Updated `singlePluginTestConfig` to use declarative Nix attribute sets. The test generator now infers the plugin’s YAML section from `pluginName` and serializes the complete configuration with `lib.generators.toYAML`. Empty plugin sections are omitted because some plugins, such as `advancedrewrite`, do not accept an empty attribute set as their configuration.
