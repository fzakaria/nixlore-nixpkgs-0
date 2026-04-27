From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Mon, 27 Apr 2026 22:46:19 +0000
Message-ID: <488057.rc3150573022@nixpkgs.nixlore.dev>
In-Reply-To: <488057.rc3074654736@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.rc3074654736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r3150573022
X-GitHub-Login: ronnychevalier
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

> maybe even hidden behind a stateVersion comparison

Is this what you had in mind?

```
ReadWritePaths = mkIf (lib.versionAtLeast config.system.stateVersion "26.05") [
```

If so, I can add this, but I should also move the release note outside the backward compatibility section since it would be no longer relevant there (it would be backward compatible now).
