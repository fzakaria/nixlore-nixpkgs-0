From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Mon, 27 Apr 2026 22:06:16 +0000
Message-ID: <488057.rc3150440277@nixpkgs.nixlore.dev>
In-Reply-To: <488057.rc3074654736@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.rc3074654736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r3150440277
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

> I'm fine with the change but it needs to be documented in the release notes

I added a mention in the backward incompatibility section. Let me know what you think.

> It might also make sense to add a new option to configure this

I'm not convinced we should add a new option just for this which would just be hiding `ReadWritePaths`. I stated in the backward compatibility note to use `systemd.services.immich-server.serviceConfig.ReadWritePaths` for such a use case. What do you think?
