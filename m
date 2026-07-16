From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 08:05:04 +0000
Message-ID: <541746.rc3593651241@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3588887805@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3588887805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3593651241
X-GitHub-Login: staticdev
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

Commit fixed up with this change.
