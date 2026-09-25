From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Fri, 25 Sep 2026 09:45:06 +0000
Message-ID: <488057.rc4103246550@nixpkgs.nixlore.dev>
In-Reply-To: <488057.r5316120935@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.r5316120935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r4103246550
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -238,6 +238,12 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
> [...]
>    If you have not completed the migration yet, ensure you completely remove the extension from your database before upgrading by following the [migration guide](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/web-apps/immich.md#migrating-from-pgvecto-rs-to-vectorchord-pre-2511-installations-module-services-immich-vectorchord-migration).
>  
> +- `services.immich` is now started with additional systemd sandboxing options. By default, write access to `services.immich.mediaLocation` is allowed. To allow writing to external libraries, use `systemd.services.immich-server.serviceConfig.ReadWritePaths`
> +
> +  ```nix
> +  { systemd.services.immich-server.serviceConfig.ReadWritePaths = [ "/mnt/external-library-rw" ]; }
> +  ```
> +

I think we should introduce an option. Let's say we call it `writableExternalLibraries` as @diogotcorreia suggested before. For NixOS < 26.11 this should default to null, otherwise it should default to `[]`.

Then we can raise a warning if that is set to null, explaining the breaking change.

Something along the lines of:
```
services.immich: Since NixOS 26.11, the Immich services are hardenend. This means that the service can only write data in ${cfg.mediaLocation}, potentially breaking external libraries.

To remediate this, add all external library paths to `services.immich.writableExternalLibraries` or set the option to `[]` to dismiss this warning.
```
