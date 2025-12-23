From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make it easier to override builtin plugins
Date: Tue, 23 Dec 2025 09:24:36 +0000
Message-ID: <471166.rc2642546130@nixpkgs.nixlore.dev>
In-Reply-To: <471166.patch.fb900e526ede@nixpkgs.nixlore.dev>
References: <471166@nixpkgs.nixlore.dev> <471166.patch.fb900e526ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471166#discussion_r2642546130
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -476,6 +477,36 @@ buildPythonPackage rec {
> [...]
> +            # There's no way to configure this check without disabling it completely.
> +            #
> +            # It doesn't like that `beetcamp` is built against the previous
> +            # `beets` which doesn't include `beetcamp` lol.
> +            dontUsePythonCatchConflicts = true;
> +          };
> +
> +      beets-with-new-builtin-plugin =

This and the other derivation attributes should be under `passthru.tests`.
