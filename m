From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Tue, 14 Jul 2026 14:17:49 +0000
Message-ID: <541746.rc3579770903@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3579519004@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3579519004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3579770903
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -471,6 +475,14 @@ buildPythonPackage (finalAttrs: {
> [...]
> +      with-metasync-only = beets.override {
> +        disableAllPlugins = true;
> +        pluginOverrides.metasync.enable = true;
> +      };
> +      with-tidal-only = beets.override {
> +        disableAllPlugins = true;
> +        pluginOverrides.tidal.enable = true;
> +      };

@doronbehar thanks for the review.

As requested I splitted the commit to have a separate one for adding maintainer.
About adding the tests, I understand the trade-off but I believe adding is the only way to catch such problems.
