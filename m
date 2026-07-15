From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Wed, 15 Jul 2026 08:30:47 +0000
Message-ID: <541746.rc3585682828@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3579519004@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3579519004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3585682828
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

I have an idea: Let's create `passthru.tests.` attributes that will test all plugins when they are the only ones enabled. Let's call these `passthru.tests.single-plugin-${plugin}` per plugin in `passthru.plugins.builtins`. An improvement even to your plugin specific design, would be to also run a `beet --help` test with the plugin enabled in the test's `config.yaml` file. `passthru.tests.mpd-plugins-really-disabled` could be a model, but the single plugins tests should be positive tests that only test that `beet --help` is not broken.

If you are down to work on this, please separate that into the following commits, in this order:

1. `python3Packages.beets: add staticdev as maintainer`
2. `python3Packages.beets: add passthru.tests of it building and running with only 1 plugin`
3. `python3Packages.beets: fix plugin dependencies`

This order will reflect that the 3rd commit fixes issues that were apparent thanks to the 2nd commit.
