From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Sun, 10 Aug 2025 21:45:00 +0000
Message-ID: <428568.rc2265456340@nixpkgs.nixlore.dev>
In-Reply-To: <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev> <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2265456340
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -178,6 +178,8 @@
>  
>  - `services.ntpd-rs` now performs configuration validation.
>  
> +- Immich now has support for [VectorChord](https://github.com/tensorchord/VectorChord) when using the PostgreSQL configuration provided by `services.immich.database.enable`, which replaces `pgvecto-rs`. VectorChord support can be toggled with the option `services.immich.database.enableVectorChord`. Additionally, `pgvecto-rs` support is now disabled from NixOS 25.11 onwards using the option `services.immich.database.enableVectors`. This option will be removed fully in the future once Immich drops support for `pgvecto-rs` fully. See [Immich migration instructions](#module-services-immich-vectorchord-migration)

How are we planning to handle the removal of pgvecto-rs support?
Immich is probably removing it later this year, since they plan to do it before the stable release (in 2025, [see roadmap](https://immich.app/roadmap)) according to this comment: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2894889579

If it's before May 2026 (NixOS 26.05), does that mean we'll have to stop backporting Immich upgrades? Or can we remove the option (or make it do nothing) mid-cycle?

And what happens if it's before the NixOS 25.11 release in November?

Also, I'm assuming this is going to be backported to 25.05 (once https://github.com/NixOS/nixpkgs/pull/429374 is merged)

cc @mertalev perhaps we could coordinate on this
