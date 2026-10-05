From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hydra: 0-unstable-2026-03-16 -> 0-unstable-2026-09-09
Date: Mon, 05 Oct 2026 11:15:18 +0000
Message-ID: <563797.rc4183368841@nixpkgs.nixlore.dev>
In-Reply-To: <563797.rc4183122373@nixpkgs.nixlore.dev>
References: <563797@nixpkgs.nixlore.dev> <563797.rc4183122373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563797#discussion_r4183368841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -314,6 +316,15 @@
> [...]
> +  - `services.hydra.dbi` was replaced by [services.hydra.dbUrl](#opt-services.hydra.dbUrl), which takes a `postgres://` URL instead of a DBI string.
> +  - `services.hydra.buildMachinesFiles` was removed. The queue runner no longer connects to build machines over SSH. Instead each build machine (including the Hydra host itself, if it should build) must enable [services.hydra-builder](#opt-services.hydra-builder.enable) and point it at [services.hydra.queueRunner.grpc](#opt-services.hydra.queueRunner.grpc.port).
> +  - The queue runner, evaluator and the new `hydra-ws` log streaming service are configured via `services.hydra.queueRunner.settings`, [services.hydra.evaluatorSettings](#opt-services.hydra.evaluatorSettings) and `services.hydra.ws.settings` respectively, instead of `hydra.conf`.
> +
> +- NetBox was updated to `>= 4.6.8`. Have a look at the breaking changes
> +  of the [4.6 release](https://github.com/netbox-community/netbox/releases/tag/v4.6.0),
> +  make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_6;` in your configuration.
> +

Good catch! Unfortunate `git rebase`...
Fixed in https://github.com/NixOS/nixpkgs/pull/570467.
