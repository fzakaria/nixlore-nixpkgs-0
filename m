From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetcamp: move beets dependency to `nativeBuildInputs`
Date: Wed, 24 Dec 2025 07:10:23 +0000
Message-ID: <473678.rc2644981916@nixpkgs.nixlore.dev>
In-Reply-To: <473678.r3610113013@nixpkgs.nixlore.dev>
References: <473678@nixpkgs.nixlore.dev> <473678.r3610113013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473678#discussion_r2644981916
X-GitHub-Login: doronbehar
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

I'd not touch `beets` at all in this PR... Also, I don't understand this change - are you simply adding `beetcamp` to the plugins list?
