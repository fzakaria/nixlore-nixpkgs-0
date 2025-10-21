From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 22:46:30 +0000
Message-ID: <437073.rc2449902628@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2446991958@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2446991958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2449902628
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,165 +4,493 @@
> [...]
> -        Path to traefik's dynamic configuration to use.
> -        (Using that option has precedence over `dynamicConfigOptions`)
> +        Extra dynamic configuration files to write. These are symlinked in `services.traefik.dynamic.dir` upon activation,
> +        allowing configuration to be upated without restarting the primary daemon.
> +
> +        ::: {.note}
> +        Due to [a limitation in Traefik](https://github.com/traefik/traefik/issues/10890); any syntax error in a dynamic configuration will cause the _**entire file provider**_ to be ignored.
> +        This may cause interuption in service, which may include access to the traefik dashboard, if enabled and configured to use [traefik-ception](https://doc.traefik.io/traefik/operations/dashboard/#secure-mode).

It doesn't look like anything official has happened yet, but schemastore.org seems to have a schema for the static and dynamic file provider: https://www.schemastore.org/traefik-v3.json https://www.schemastore.org/traefik-v3-file-provider.json

I don't know that I would rely on that since it's out of tree (and thus not possible to change based on `cfg.package`), but since at the very least a base is there it might be worth trying to get traefik to adopt the schema and keep it updated as options change.
