From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Thu, 16 Jul 2026 15:09:56 +0000
Message-ID: <541746.rc3596638678@nixpkgs.nixlore.dev>
In-Reply-To: <541746.rc3595699114@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.rc3595699114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3596638678
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -497,7 +519,75 @@ buildPythonPackage (finalAttrs: {
> [...]
> +            '';
> +          }
> +        )
> +        (
> +          # Deprecated plugins are not useful regression targets. Other
> +          # non-functional plugins can explicitly opt out as well.
> +          lib.filterAttrs (
> +            _: pluginAttrs: !(pluginAttrs.deprecated or false) && (pluginAttrs.singlePluginTest or true)

See the commit log I pushed - no boolean `singlePluginTest` was introduced through out all of the PR's commits.
