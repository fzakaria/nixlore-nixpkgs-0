From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: drop
Date: Sat, 14 Mar 2026 13:36:40 +0000
Message-ID: <499611.rc2935301188@nixpkgs.nixlore.dev>
In-Reply-To: <499611.rc2934624793@nixpkgs.nixlore.dev>
References: <499611@nixpkgs.nixlore.dev> <499611.rc2934624793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499611#discussion_r2935301188
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -382,7 +382,7 @@
>  
>  - `linux_libre` & `linux_latest_libre` have been removed due to a lack of maintenance.
>  
> -- Immich now has support for [VectorChord](https://github.com/tensorchord/VectorChord) when using the PostgreSQL configuration provided by `services.immich.database.enable`, which replaces `pgvecto-rs`. VectorChord support can be toggled with the option `services.immich.database.enableVectorChord`. Additionally, `pgvecto-rs` support is now disabled from NixOS 25.11 onwards using the option `services.immich.database.enableVectors`. This option will be removed fully in the future once Immich drops support for `pgvecto-rs` fully. See [Immich migration instructions](#module-services-immich-vectorchord-migration).
> +- Immich now has support for [VectorChord](https://github.com/tensorchord/VectorChord) when using the PostgreSQL configuration provided by `services.immich.database.enable`, which replaces `pgvecto-rs`. VectorChord support can be toggled with the option `services.immich.database.enableVectorChord`. Additionally, `pgvecto-rs` support is now disabled from NixOS 25.11 onwards using the option `services.immich.database.enableVectors`. This option will be removed fully in the future once Immich drops support for `pgvecto-rs` fully. See [Immich migration instructions](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/web-apps/immich.md#migrating-from-pgvecto-rs-to-vectorchord-pre-2511-installations-module-services-immich-vectorchord-migration).

@dotlambda If I don't change the link, building the manual fails (`nix-build ci -A manual-nixos`):

```
error: Cannot build '/nix/store/lsaiaqzlzhqvfdk4z1w4vgc7p1s8z72a-nixos-manual-html.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/d6f6p9c05fbsjg7n7w7qga00x47vk470-nixos-manual-html
       Last 25 log lines:
       >     manual.run_cli(args)
       >     ~~~~~~~~~~~~~~^^^^^^
       >   File "/nix/store/ajzrrsgvwr7znqmv5mnfjkm1r4m9c8vv-nixos-render-docs-0.0/lib/python3.13/site-packages/nixos_render_docs/manual.py", line 789, in run_cli
       >     _run_cli_html(args)
       >     ~~~~~~~~~~~~~^^^^^^
       >   File "/nix/store/ajzrrsgvwr7znqmv5mnfjkm1r4m9c8vv-nixos-render-docs-0.0/lib/python3.13/site-packages/nixos_render_docs/manual.py", line 781, in _run_cli_html
       >     md.convert(args.infile, args.outfile)
       >     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ajzrrsgvwr7znqmv5mnfjkm1r4m9c8vv-nixos-render-docs-0.0/lib/python3.13/site-packages/nixos_render_docs/manual.py", line 583, in convert
       >     super().convert(infile, outfile)
       >     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ajzrrsgvwr7znqmv5mnfjkm1r4m9c8vv-nixos-render-docs-0.0/lib/python3.13/site-packages/nixos_render_docs/manual.py", line 43, in convert
       >     raise RuntimeError(f"failed to render manual {infile}") from e
       > RuntimeError: failed to render manual manual.md
       > error:
       >        failed to render manual manual.md
       >
       > caused by:
       >        rendering release-notes/release-notes.md
       >
       > caused by:
       >        rendering release-notes/rl-2511.section.md
       >
       > caused by:
       > bad local reference, id #module-services-immich-vectorchord-migration not known
       For full logs, run:
         nix log /nix/store/lsaiaqzlzhqvfdk4z1w4vgc7p1s8z72a-nixos-manual-html.drv
```
