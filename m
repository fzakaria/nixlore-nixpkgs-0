From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Wed, 15 Jul 2026 16:17:07 +0000
Message-ID: <541746.rc3588957822@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3588957822
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -497,7 +523,62 @@ buildPythonPackage (finalAttrs: {
> [...]
> +              ${pluginAttrs.singlePluginTestSetup}
> +              mkdir $out
> +
> +              cat << EOF > $out/config.yaml
> +              plugins:
> +                - ${pluginName}
> +              ${pluginAttrs.singlePluginTestConfig}
> +              EOF

Do this using https://noogle.dev/f/lib/generators/toYAML/ and create the `plugins = [ pluginName ];` key before passing the attrset to this function.
