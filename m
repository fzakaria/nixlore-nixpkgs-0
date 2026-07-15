From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Wed, 15 Jul 2026 16:15:24 +0000
Message-ID: <541746.rc3588945600@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3588945600
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -275,7 +275,12 @@ buildPythonPackage (finalAttrs: {
> [...]
>          bpm.testPaths = [ ];
> -        bpsync.testPaths = [ ];
> +        bpsync = {
> +          # The plugin is non-functional because the Beatport API it uses has
> +          # been retired. See https://github.com/beetbox/beets/issues/3862.
> +          singlePluginTest = false;
> +          testPaths = [ ];
> +        };

Wait this plugin has been completely deprecated since v2.8.0 - it is not only `singlePluginTest`s that should be disabled for it. Some plugins already have a `deprecated` key, you can use for this plugin too, and use it when creating the tests with `lib.mapAttrs'` below. Please deprecate this plugin in a separate commit - I'd do it after the 2nd commit that adds the single plugin tests.
