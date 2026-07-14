From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Tue, 14 Jul 2026 13:47:58 +0000
Message-ID: <541746.rc3579519004@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3579519004
X-GitHub-Login: doronbehar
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

That's nice, and I'm sorry that the lack of tests probably have caused the issue you experienced to appear, but I'm a bit reluctant towards adding these tests. In principle, we should add test to every plugin, and that would be too much maybe, I'm not sure.
