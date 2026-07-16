From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 09:54:20 +0000
Message-ID: <541746.rc3594393573@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3594393573
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -497,7 +518,69 @@ buildPythonPackage (finalAttrs: {
> [...]
> +              testConfig = {
> +                plugins = [ pluginName ];
> +              }
> +              # Some plugins do not accept an empty attribute set as config.
> +              // lib.optionalAttrs (pluginAttrs.singlePluginTestConfig != { }) {
> +                ${pluginName} = pluginAttrs.singlePluginTestConfig;
> +              };
> +              beetsWithSinglePlugin =

Do you think you could add expose these derivations a bit? So it'd be easier to build just them, through e.g the attribute `beets.passthru.tests.withSinglePlugin${pluginName}`.
