From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 11:32:33 +0000
Message-ID: <541746.rc3595029196@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3594393573@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3594393573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3595029196
X-GitHub-Login: staticdev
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

Done.
