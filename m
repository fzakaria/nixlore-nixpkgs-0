From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Modular services: no `pkgs`
Date: Sun, 28 Dec 2025 19:03:28 +0000
Message-ID: <435092.rc2649873529@nixpkgs.nixlore.dev>
In-Reply-To: <435092.patch.d88b9464b060@nixpkgs.nixlore.dev>
References: <435092@nixpkgs.nixlore.dev> <435092.patch.d88b9464b060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435092#discussion_r2649873529
X-GitHub-Login: fricklerhandwerk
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

I have strong doubts that gluing services to packages is a good idea. For context and additional detail see [my argument](https://discourse.nixos.org/t/nix-ngi-report-for-2025q1-2025-01-13-2025-04-15/63859) on establishing a notion of "application" that would *have* a "package as defined by Nix (i.e. files with metadata)" and a service module, and whatever else. From that point of view, it's hard to go along with this change, as it complicates invocation for what I consider to be the default scenario -- as a user, I don't want to set `package` explicitly every time I construct a modular service. The argument that one can mix Nixpkgs instances is of questionable value, because you can always do that by overriding a `package` from some calling context that has that alternative Nixpkgs around.
