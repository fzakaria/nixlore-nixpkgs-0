From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Mon, 17 Nov 2025 20:52:05 +0000
Message-ID: <444604.rc2535478929@nixpkgs.nixlore.dev>
In-Reply-To: <444604@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#discussion_r2535478929
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -513,3 +513,10 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
> [...]
>  - `services.opentelemetry-collector` has a new option `validateConfigFile` option that checks the configuration file during build. It is enabled by default if the configuration file is in the Nix store.
> +
> +- The `services.yggdrasil` module has been refactored with the following breaking changes:
> +  - The `services.yggdrasil.configFile` option has been removed. Configuration should now be specified directly via [](#opt-services.yggdrasil.settings).
> +  - The `services.yggdrasil.persistentKeys` option has been removed. To maintain persistent keys and IPv6 addresses across reboots, use [](#opt-services.yggdrasil.settings.PrivateKeyPath) to securely load your private key from a file via systemd credentials. The private key must be in PEM format (PKCS #8).
> +  - Storing `PrivateKey` directly in `settings` is now explicitly forbidden to prevent keys from being stored world-readable in the Nix store.
> +  - If you previously used `configFile`, migrate your configuration to the `settings` option and extract the private key to a separate file referenced by `PrivateKeyPath`.
> +  - If you previously used `persistentKeys`, convert your keys to PEM format and store them in a secure location accessible only to root, then reference them via `PrivateKeyPath`.

Creating keys on first startup, without having to manually create them might also be a very popular usecase.

It would be a shame if this won't work anymore at all, requiring key material to be created externally upfront. It also means a huge amount of work to manually migrate existing setups (larger deployments) to it, with the risk of disrupting traffic if something goes wrong.

Can we retain this functionality (and this NixOS option)? If enabled, it could be a second one-shot service creating key material in yggs' state directory, and then setting the LoadCredential if the main service to that path.

And we could potentially add some forward migration logic of old keys to the new format. Switching back to the old generation wouldn't be supported, but at least most installations could be migrated in an unattended fashion.
