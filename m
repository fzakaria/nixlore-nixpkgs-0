From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetcamp: move beets dependency to `nativeBuildInputs`
Date: Wed, 24 Dec 2025 20:14:17 +0000
Message-ID: <473678.rc2646222599@nixpkgs.nixlore.dev>
In-Reply-To: <473678.rc2644981916@nixpkgs.nixlore.dev>
References: <473678@nixpkgs.nixlore.dev> <473678.rc2644981916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473678#discussion_r2646222599
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -433,7 +434,14 @@ buildPythonPackage rec {
> [...]
> +      base = {
> +        beetcamp = {
> +          enable = false;
> +          propagatedBuildInputs = [ beetcamp ];
> +          testPaths = [ ];
> +        };
> +      }
> +      // lib.mapAttrs (_: a: { builtin = true; } // a) passthru.plugins.builtins;

Yeah, I'll leave this out. `beets` eval time is bad enough as-is, I don't want to (accidentally) force eval of a bunch of plugins here.
