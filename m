From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Sun, 26 Apr 2026 18:38:29 +0000
Message-ID: <488057.rc3143948504@nixpkgs.nixlore.dev>
In-Reply-To: <488057.rc3074654736@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.rc3074654736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r3143948504
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -436,6 +445,11 @@ in
>          SupplementaryGroups = mkIf (cfg.redis.enable && isRedisUnixSocket) [
>            config.services.redis.servers.immich.group
>          ];
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";
> +        ReadWritePaths = [
> +          "${cfg.mediaLocation}"

I just tested this locally, this does not seem to prevent Immich from having read access to external libraries, which imo would be unacceptable.
I checked the [docs](https://docs.immich.app/guides/external-library) and Immich only needs write access to external libraries for certain features:
> If you want Immich to be able to delete the images in the external library or add metadata ([XMP sidecars](https://docs.immich.app/features/xmp-sidecars)), remove :ro from the end of the mount point.

While I agree with highlighting this change in the release notes, perhaps we don't need to disable it for old `stateVersion`s?
It might also make sense to add a new option to configure this, like `services.immich.writableExternalLibraries = [ "/mnt/photos-ext" ];`.
