From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Wed, 15 Jul 2026 16:07:26 +0000
Message-ID: <541746.rc3588887805@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3588887805
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -497,7 +523,62 @@ buildPythonPackage (finalAttrs: {
> [...]
> +                  disableAllPlugins = true;
> +                  pluginOverrides = {
> +                    ${pluginName}.enable = true;
> +                  };
> +                }).overridePythonAttrs
> +                  (_: {
> +                    # The runCommand below is the relevant check; avoid running
> +                    # the full upstream test suite once per plugin.

```suggestion
                    # the full upstream test suite once per plugin. NOTE that
                    # testing whether any plugin's `testPaths` is incorrect, is
                    # done for all plugins via the `beets-minimal` derivation.
```
