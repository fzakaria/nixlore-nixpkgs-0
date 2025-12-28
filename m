From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Modular services: no `pkgs`
Date: Sun, 28 Dec 2025 23:11:19 +0000
Message-ID: <435092.rc2649983525@nixpkgs.nixlore.dev>
In-Reply-To: <435092.rc2649873529@nixpkgs.nixlore.dev>
References: <435092@nixpkgs.nixlore.dev> <435092.rc2649873529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435092#discussion_r2649983525
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/modular-service-etc/test.nix b/nixos/tests/modular-service-etc/test.nix
> @@ -12,18 +12,44 @@
>    nodes = {
>      server =
>        { pkgs, ... }:
> +      let
> +        # Normally the package services.default attribute combines this, but we
> +        # don't have that, because this is not a production service. Should it be?

> because you can always do that by overriding a package from some calling context that has that alternative Nixpkgs around.

Not _always_!
We'd have to accept conditional on version in some modules, but that's not how any of the codebases are typically set up, whether that's Nixpkgs, or third party repos/flakes. Almost all of those assume that they only have to deal with the `package` version that's in tree or pinned in tree.

> as a user, I don't want to set `package` explicitly every time I construct a modular service.

What is the friction?
For the user (configuration), they have to identify the service somehow, and `pkgs.foo.services.default` looks fine to me. We could even make that `pkgs.foo.service` if we don't care about "schema" uniformity as much.

Is it friction for the module author? We could reduce indirections and define modules with `finalPackage` and omit the `package` option.
Since we can't guarantee version interoperability for all services, perhaps we should just get rid of this `package` indirection?
